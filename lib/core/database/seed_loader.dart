import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';

class SeedLoader {
  static const String seedAssetPath = 'assets/data/recipes_ro.json';

  /// Populează baza de date din asset-ul local la prima pornire și adaugă
  /// non-distructiv rețetele noi când `version` din JSON crește (păstrând
  /// rețetele proprii, favoritele, rating-urile și blocările utilizatorului).
  static Future<int> seedIfNeeded(
    AppDatabase db, {
    AssetBundle? bundle,
  }) async {
    final existingCount = await db.countRecipes();
    final currentMaxSeed = await db.maxSeedVersion();

    // Citire rapidă doar dacă e prima pornire sau verificăm versiunea seed-ului
    final rawJson =
        await (bundle ?? rootBundle).loadString(seedAssetPath);
    final data = jsonDecode(rawJson) as Map<String, dynamic>;
    final jsonVersion = (data['version'] as num?)?.toInt() ?? 1;

    if (existingCount > 0 && currentMaxSeed >= jsonVersion) {
      return existingCount;
    }

    return seedFromDecodedMap(db, data);
  }

  /// Metodă testabilă direct în unit tests fără AssetBundle.
  static Future<int> seedFromJsonString(AppDatabase db, String rawJson) async {
    final data = jsonDecode(rawJson) as Map<String, dynamic>;
    return seedFromDecodedMap(db, data);
  }

  static Future<int> seedFromDecodedMap(
    AppDatabase db,
    Map<String, dynamic> data,
  ) async {
    final seedVersion = (data['version'] as num?)?.toInt() ?? 1;
    final rawRecipes = data['recipes'] as List<dynamic>;

    // Reține ID-urile deja existente ca să nu suprascriem favorite/rating/isBlocked
    final existingRows = await (db.selectOnly(db.recipes)
          ..addColumns([db.recipes.id]))
        .get();
    final existingIds =
        existingRows.map((r) => r.read(db.recipes.id)!).toSet();

    final ingredientCompanions = <String, IngredientsCompanion>{};
    final newRecipes = <RecipesCompanion>[];
    final newLinks = <RecipeIngredientsCompanion>[];
    final updateMetadata = <(String, String, String, int)>[];

    for (final entry in rawRecipes) {
      final map = entry as Map<String, dynamic>;
      final recipeId = map['id'] as String;
      final fitnessTags = jsonEncode(map['fitnessTags'] ?? const []);
      final foodGroups = jsonEncode(map['foodGroups'] ?? const []);

      if (existingIds.contains(recipeId)) {
        updateMetadata.add((recipeId, fitnessTags, foodGroups, seedVersion));
        continue;
      }

      newRecipes.add(
        RecipesCompanion.insert(
          id: recipeId,
          title: map['title'] as String,
          description: Value((map['description'] ?? '').toString()),
          imageCategory: Value((map['imageCategory'] ?? 'pan').toString()),
          prepMinutes: Value((map['prepMinutes'] as num?)?.toInt() ?? 10),
          cookMinutes: Value((map['cookMinutes'] as num?)?.toInt() ?? 20),
          defaultServings:
              Value((map['defaultServings'] as num?)?.toInt() ?? 2),
          difficulty: Value((map['difficulty'] ?? 'usor').toString()),
          cuisine: Value((map['cuisine'] ?? 'Românească').toString()),
          mealTypesJson: Value(jsonEncode(map['mealTypes'] ?? ['pranz'])),
          dietTagsJson: Value(jsonEncode(map['dietTags'] ?? ['omnivor'])),
          proteinSource: Value((map['proteinSource'] ?? 'vegetal').toString()),
          kcalPerServing:
              Value((map['kcalPerServing'] as num?)?.toInt() ?? 350),
          proteinPerServing:
              Value((map['proteinPerServing'] as num?)?.toDouble() ?? 15.0),
          carbsPerServing:
              Value((map['carbsPerServing'] as num?)?.toDouble() ?? 35.0),
          fatPerServing:
              Value((map['fatPerServing'] as num?)?.toDouble() ?? 12.0),
          stepsJson: Value(jsonEncode(map['steps'] ?? const [])),
          isCustom: const Value(false),
          fitnessTagsJson: Value(fitnessTags),
          foodGroupsJson: Value(foodGroups),
          seedVersion: Value(seedVersion),
        ),
      );

      final rawIngs = (map['ingredients'] as List<dynamic>?) ?? const [];
      for (final rawIng in rawIngs) {
        final ingMap = rawIng as Map<String, dynamic>;
        final displayName = (ingMap['name'] as String).trim();
        final normName = normalizeRo(displayName);
        final ingId = canonicalIngredientId(displayName);
        final unitKey =
            UnitsCatalog.normalizeUnitKey((ingMap['unit'] ?? 'g').toString());
        final aisle = (ingMap['aisle'] ?? 'altele').toString();
        final allergens = (ingMap['allergens'] as List<dynamic>?) ?? const [];

        ingredientCompanions.putIfAbsent(
          ingId,
          () => IngredientsCompanion.insert(
            id: ingId,
            canonicalName: displayName,
            normalizedName: normName,
            defaultLidlAisle: Value(aisle),
            defaultUnit: Value(unitKey),
            allergenTagsJson: Value(jsonEncode(allergens)),
          ),
        );

        newLinks.add(
          RecipeIngredientsCompanion.insert(
            recipeId: recipeId,
            ingredientId: ingId,
            displayName: displayName,
            quantity: (ingMap['quantity'] as num).toDouble(),
            unit: unitKey,
          ),
        );
      }
    }

    // Inserare pe loturi mici cu yield pe event loop pentru a nu bloca UI-ul pe Safari/Web
    if (ingredientCompanions.isNotEmpty) {
      await db.batch((batch) {
        batch.insertAllOnConflictUpdate(
          db.ingredients,
          ingredientCompanions.values.toList(),
        );
      });
      await Future<void>.delayed(Duration.zero);
    }

    const chunkSize = 40;
    for (var i = 0; i < newRecipes.length; i += chunkSize) {
      final end =
          (i + chunkSize < newRecipes.length) ? i + chunkSize : newRecipes.length;
      final chunk = newRecipes.sublist(i, end);
      await db.batch((batch) {
        batch.insertAllOnConflictUpdate(db.recipes, chunk);
      });
      await Future<void>.delayed(Duration.zero);
    }

    for (var i = 0; i < newLinks.length; i += 200) {
      final end = (i + 200 < newLinks.length) ? i + 200 : newLinks.length;
      final chunk = newLinks.sublist(i, end);
      await db.batch((batch) {
        batch.insertAll(db.recipeIngredients, chunk);
      });
      await Future<void>.delayed(Duration.zero);
    }

    if (updateMetadata.isNotEmpty) {
      await db.transaction(() async {
        for (final meta in updateMetadata) {
          await (db.update(db.recipes)..where((r) => r.id.equals(meta.$1)))
              .write(
            RecipesCompanion(
              fitnessTagsJson: Value(meta.$2),
              foodGroupsJson: Value(meta.$3),
              seedVersion: Value(meta.$4),
            ),
          );
        }
      });
    }

    return db.countRecipes();
  }
}
