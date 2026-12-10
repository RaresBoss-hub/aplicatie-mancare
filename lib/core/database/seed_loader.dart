import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:masamea/core/constants/lidl_reference_prices.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';

class SeedLoader {
  static const String seedAssetPath = 'assets/data/recipes_ro.json';

  /// Populează baza de date din asset-ul local la prima pornire și actualizează
  /// non-distructiv rețetele și prețurile orientative când `version` din JSON crește
  /// (păstrând rețetele proprii, favoritele, rating-urile, blocările și prețurile
  /// confirmate de utilizator).
  static Future<int> seedIfNeeded(
    AppDatabase db, {
    AssetBundle? bundle,
  }) async {
    final existingCount = await db.countRecipes();
    final currentMaxSeed = await db.maxSeedVersion();

    final rawJson = await (bundle ?? rootBundle).loadString(seedAssetPath);
    final data = jsonDecode(rawJson) as Map<String, dynamic>;
    final jsonVersion = (data['version'] as num?)?.toInt() ?? 1;

    if (existingCount > 0 && currentMaxSeed >= jsonVersion) {
      await ensureReferencePricesSeeded(db);
      return existingCount;
    }

    return seedFromDecodedMap(db, data);
  }

  /// Metodă testabilă direct în unit tests fără AssetBundle.
  static Future<int> seedFromJsonString(AppDatabase db, String rawJson) async {
    final data = jsonDecode(rawJson) as Map<String, dynamic>;
    return seedFromDecodedMap(db, data);
  }

  /// Completează prețurile orientative (neconfirmate) pentru ingredientele existente
  /// care nu au încă un preț confirmat de utilizator (`isUserPrice == false`).
  static Future<void> ensureReferencePricesSeeded(AppDatabase db) async {
    final allIngs = await db.getAllIngredients();
    final updates = <IngredientsCompanion>[];
    for (final ing in allIngs) {
      if (ing.isUserPrice) continue;
      if (ing.estimatedPrice != null && ing.estimatedPrice! > 0) continue;
      final ref = LidlReferencePrices.lookup(ing.canonicalName);
      if (ref == null) continue;
      updates.add(
        IngredientsCompanion(
          id: Value(ing.id),
          estimatedPrice: Value(ref.priceRon),
          priceReferenceQty: Value(ref.refQty),
          priceReferenceUnit: Value(ref.refUnit),
          isUserPrice: const Value(false),
        ),
      );
    }
    if (updates.isEmpty) return;
    await db.transaction(() async {
      for (final u in updates) {
        await (db.update(db.ingredients)
              ..where((i) => i.id.equals(u.id.value)))
            .write(u);
      }
    });
  }

  static Future<int> seedFromDecodedMap(
    AppDatabase db,
    Map<String, dynamic> data,
  ) async {
    final seedVersion = (data['version'] as num?)?.toInt() ?? 1;
    final rawRecipes = data['recipes'] as List<dynamic>;

    // Reține rețetele deja existente (inclusiv isCustom și seedVersion)
    final existingRecipes = await db.getAllRecipes();
    final existingById = {for (final r in existingRecipes) r.id: r};

    // Reține ingredientele existente cu preț confirmat de utilizator pentru a nu le suprascrie
    final existingIngs = await db.getAllIngredients();
    final userPricedIngById = {
      for (final i in existingIngs)
        if (i.isUserPrice) i.id: i,
    };

    final ingredientCompanions = <String, IngredientsCompanion>{};
    final newRecipes = <RecipesCompanion>[];
    final newLinks = <RecipeIngredientsCompanion>[];
    final refreshedRecipeIds = <String>[];
    final updatedRecipes = <(String, RecipesCompanion)>[];

    for (final entry in rawRecipes) {
      final map = entry as Map<String, dynamic>;
      final recipeId = map['id'] as String;
      final fitnessTags = jsonEncode(map['fitnessTags'] ?? const []);
      final foodGroups = jsonEncode(map['foodGroups'] ?? const []);
      final title = map['title'] as String;
      final description = (map['description'] ?? '').toString();
      final stepsJson = jsonEncode(map['steps'] ?? const []);

      final existing = existingById[recipeId];
      final rawIngs = (map['ingredients'] as List<dynamic>?) ?? const [];

      // Colectează ingredientele din rețetă (atât pentru rețete noi cât și pentru upgrade seed)
      final recipeLinks = <RecipeIngredientsCompanion>[];
      for (final rawIng in rawIngs) {
        final ingMap = rawIng as Map<String, dynamic>;
        final displayName = (ingMap['name'] as String).trim();
        final normName = normalizeRo(displayName);
        final ingId = canonicalIngredientId(displayName);
        final unitKey =
            UnitsCatalog.normalizeUnitKey((ingMap['unit'] ?? 'g').toString());
        final aisle = (ingMap['aisle'] ?? 'altele').toString();
        final allergens = (ingMap['allergens'] as List<dynamic>?) ?? const [];

        ingredientCompanions.putIfAbsent(ingId, () {
          final userIng = userPricedIngById[ingId];
          final ref = LidlReferencePrices.lookup(displayName);
          return IngredientsCompanion.insert(
            id: ingId,
            canonicalName: displayName,
            normalizedName: normName,
            defaultLidlAisle: Value(aisle),
            defaultUnit: Value(unitKey),
            allergenTagsJson: Value(jsonEncode(allergens)),
            estimatedPrice: Value(
              userIng != null ? userIng.estimatedPrice : ref?.priceRon,
            ),
            priceReferenceQty: Value(
              userIng != null ? userIng.priceReferenceQty : ref?.refQty,
            ),
            priceReferenceUnit: Value(
              userIng != null ? userIng.priceReferenceUnit : ref?.refUnit,
            ),
            isUserPrice: Value(userIng != null),
          );
        });

        recipeLinks.add(
          RecipeIngredientsCompanion.insert(
            recipeId: recipeId,
            ingredientId: ingId,
            displayName: displayName,
            quantity: (ingMap['quantity'] as num).toDouble(),
            unit: unitKey,
          ),
        );
      }

      if (existing != null) {
        // Rețetă existentă: actualizează titlu/descriere/pași/tag-uri/ingrediente DOAR
        // dacă nu e rețetă custom și seedVersion a crescut (păstrând favorite, rating, isBlocked).
        if (!existing.isCustom && existing.seedVersion < seedVersion) {
          updatedRecipes.add((
            recipeId,
            RecipesCompanion(
              title: Value(title),
              description: Value(description),
              stepsJson: Value(stepsJson),
              fitnessTagsJson: Value(fitnessTags),
              foodGroupsJson: Value(foodGroups),
              seedVersion: Value(seedVersion),
            ),
          ));
          refreshedRecipeIds.add(recipeId);
          newLinks.addAll(recipeLinks);
        }
        continue;
      }

      newRecipes.add(
        RecipesCompanion.insert(
          id: recipeId,
          title: title,
          description: Value(description),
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
          stepsJson: Value(stepsJson),
          isCustom: const Value(false),
          fitnessTagsJson: Value(fitnessTags),
          foodGroupsJson: Value(foodGroups),
          seedVersion: Value(seedVersion),
        ),
      );
      newLinks.addAll(recipeLinks);
    }

    // Inserare/actualizare ingrediente pe loturi mici (păstrând prețurile confirmate)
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

    if (updatedRecipes.isNotEmpty) {
      await db.transaction(() async {
        for (final entry in updatedRecipes) {
          await (db.update(db.recipes)..where((r) => r.id.equals(entry.$1)))
              .write(entry.$2);
        }
        // Înlocuiește legăturile de ingrediente doar pentru rețetele de bază actualizate
        for (var i = 0; i < refreshedRecipeIds.length; i += 60) {
          final end = (i + 60 < refreshedRecipeIds.length)
              ? i + 60
              : refreshedRecipeIds.length;
          final batchIds = refreshedRecipeIds.sublist(i, end);
          await (db.delete(db.recipeIngredients)
                ..where((ri) => ri.recipeId.isIn(batchIds)))
              .go();
        }
      });
    }

    for (var i = 0; i < newLinks.length; i += 200) {
      final end = (i + 200 < newLinks.length) ? i + 200 : newLinks.length;
      final chunk = newLinks.sublist(i, end);
      await db.batch((batch) {
        batch.insertAll(db.recipeIngredients, chunk);
      });
      await Future<void>.delayed(Duration.zero);
    }

    await ensureReferencePricesSeeded(db);
    return db.countRecipes();
  }
}
