import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';

class SeedLoader {
  static const String seedAssetPath = 'assets/data/recipes_ro.json';

  /// Populează baza de date din asset-ul local la prima pornire (idempotent).
  static Future<int> seedIfNeeded(
    AppDatabase db, {
    AssetBundle? bundle,
  }) async {
    final existingCount = await db.countRecipes();
    if (existingCount > 0) return existingCount;

    final rawJson =
        await (bundle ?? rootBundle).loadString(seedAssetPath);
    return seedFromJsonString(db, rawJson);
  }

  /// Metodă testabilă direct în unit tests fără AssetBundle.
  static Future<int> seedFromJsonString(AppDatabase db, String rawJson) async {
    final data = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawRecipes = data['recipes'] as List<dynamic>;

    final ingredientCompanions = <String, IngredientsCompanion>{};
    final recipeCompanions = <RecipesCompanion>[];
    final linkCompanions = <RecipeIngredientsCompanion>[];

    for (final entry in rawRecipes) {
      final map = entry as Map<String, dynamic>;
      final recipeId = map['id'] as String;

      recipeCompanions.add(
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

        linkCompanions.add(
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

    await db.transaction(() async {
      await db.batch((batch) {
        batch.insertAllOnConflictUpdate(
          db.ingredients,
          ingredientCompanions.values.toList(),
        );
        batch.insertAllOnConflictUpdate(db.recipes, recipeCompanions);
        batch.insertAll(db.recipeIngredients, linkCompanions);
      });
    });

    return recipeCompanions.length;
  }
}
