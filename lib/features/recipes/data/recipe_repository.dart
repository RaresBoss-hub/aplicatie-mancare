import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:uuid/uuid.dart';

class EditableIngredientInput {
  const EditableIngredientInput({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.aisle,
    this.notes,
    this.isOptional = false,
  });

  final String name;
  final double quantity;
  final String unit;
  final String aisle;
  final String? notes;
  final bool isOptional;
}

class RecipeDraft {
  const RecipeDraft({
    this.id,
    required this.title,
    this.description = '',
    this.imagePath,
    this.imageCategory = 'pan',
    this.prepMinutes = 10,
    this.cookMinutes = 20,
    this.defaultServings = 2,
    this.difficulty = 'usor',
    this.cuisine = 'Românească',
    this.mealTypes = const ['pranz'],
    this.dietTags = const ['omnivor'],
    this.proteinSource = 'vegetal',
    this.kcalPerServing = 350,
    this.proteinPerServing = 15,
    this.carbsPerServing = 35,
    this.fatPerServing = 12,
    this.ingredients = const [],
    this.steps = const [],
    this.sourceUrl,
  });

  final String? id;
  final String title;
  final String description;
  final String? imagePath;
  final String imageCategory;
  final int prepMinutes;
  final int cookMinutes;
  final int defaultServings;
  final String difficulty;
  final String cuisine;
  final List<String> mealTypes;
  final List<String> dietTags;
  final String proteinSource;
  final int kcalPerServing;
  final double proteinPerServing;
  final double carbsPerServing;
  final double fatPerServing;
  final List<EditableIngredientInput> ingredients;
  final List<RecipeStepModel> steps;
  final String? sourceUrl;
}

class RecipeRepository {
  RecipeRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<Recipe>> watchAllRecipes() => _db.watchAllRecipes();

  Stream<Recipe?> watchRecipe(String id) {
    return (_db.select(_db.recipes)..where((r) => r.id.equals(id)))
        .watchSingleOrNull();
  }

  Stream<List<RecipeIngredientWithDetails>> watchIngredientsForRecipe(
    String recipeId,
  ) {
    final query = _db.select(_db.recipeIngredients).join([
      innerJoin(
        _db.ingredients,
        _db.ingredients.id.equalsExp(_db.recipeIngredients.ingredientId),
      ),
    ])
      ..where(_db.recipeIngredients.recipeId.equals(recipeId));

    return query.watch().map(
          (rows) => rows
              .map(
                (row) => RecipeIngredientWithDetails(
                  recipeIngredient: row.readTable(_db.recipeIngredients),
                  ingredient: row.readTable(_db.ingredients),
                ),
              )
              .toList(),
        );
  }

  /// Returnează map recipeId -> listă de nume normalizate de ingrediente (pentru filtrarea după ingredient).
  Future<Map<String, List<String>>> getAllRecipeIngredientNamesNormalized() async {
    final rows = await _db.select(_db.recipeIngredients).get();
    final map = <String, List<String>>{};
    for (final row in rows) {
      map.putIfAbsent(row.recipeId, () => []).add(normalizeRo(row.displayName));
    }
    return map;
  }

  Future<void> toggleFavorite(String recipeId, bool currentValue) async {
    await (_db.update(_db.recipes)..where((r) => r.id.equals(recipeId))).write(
      RecipesCompanion(isFavorite: Value(!currentValue)),
    );
  }

  Future<void> setRating(String recipeId, int rating) async {
    final clamped = rating.clamp(0, 5);
    await (_db.update(_db.recipes)..where((r) => r.id.equals(recipeId))).write(
      RecipesCompanion(rating: Value(clamped)),
    );
  }

  Future<void> setBlocked(String recipeId, bool blocked) async {
    await (_db.update(_db.recipes)..where((r) => r.id.equals(recipeId))).write(
      RecipesCompanion(isBlocked: Value(blocked)),
    );
  }

  Future<void> recordCooked(String recipeId, {required int servings}) async {
    final recipe = await _db.getRecipeById(recipeId);
    if (recipe == null) return;
    final now = DateTime.now();
    await _db.transaction(() async {
      await (_db.update(_db.recipes)..where((r) => r.id.equals(recipeId)))
          .write(
        RecipesCompanion(
          timesCooked: Value(recipe.timesCooked + 1),
          lastCookedAt: Value(now),
        ),
      );
      await _db.into(_db.cookingHistoryEntries).insert(
            CookingHistoryEntriesCompanion.insert(
              recipeId: recipeId,
              cookedAt: Value(now),
              servings: Value(servings),
            ),
          );
    });
  }

  /// Creează sau actualizează o rețetă (cu toate ingredientele ei).
  Future<String> saveRecipe(RecipeDraft draft) async {
    final recipeId = draft.id ?? 'custom_${_uuid.v4().substring(0, 8)}';
    final isExisting =
        draft.id != null && (await _db.getRecipeById(draft.id!)) != null;

    await _db.transaction(() async {
      final companion = RecipesCompanion(
        id: Value(recipeId),
        title: Value(draft.title.trim()),
        description: Value(draft.description.trim()),
        imagePath: Value(draft.imagePath),
        imageCategory: Value(draft.imageCategory),
        prepMinutes: Value(draft.prepMinutes.clamp(0, 600)),
        cookMinutes: Value(draft.cookMinutes.clamp(0, 600)),
        defaultServings: Value(draft.defaultServings.clamp(1, 20)),
        difficulty: Value(draft.difficulty),
        cuisine: Value(draft.cuisine),
        mealTypesJson: Value(
          jsonEncode(draft.mealTypes.isEmpty ? ['pranz'] : draft.mealTypes),
        ),
        dietTagsJson: Value(
          jsonEncode(draft.dietTags.isEmpty ? ['omnivor'] : draft.dietTags),
        ),
        proteinSource: Value(draft.proteinSource),
        kcalPerServing: Value(draft.kcalPerServing.clamp(0, 5000)),
        proteinPerServing: Value(draft.proteinPerServing.clamp(0, 500)),
        carbsPerServing: Value(draft.carbsPerServing.clamp(0, 500)),
        fatPerServing: Value(draft.fatPerServing.clamp(0, 500)),
        stepsJson: Value(jsonEncode(draft.steps.map((s) => s.toJson()).toList())),
        sourceUrl: Value(draft.sourceUrl),
        isCustom: isExisting ? const Value.absent() : const Value(true),
      );

      if (isExisting) {
        await (_db.update(_db.recipes)..where((r) => r.id.equals(recipeId)))
            .write(companion);
        await (_db.delete(_db.recipeIngredients)
              ..where((ri) => ri.recipeId.equals(recipeId)))
            .go();
      } else {
        await _db.into(_db.recipes).insert(companion);
      }

      for (final ing in draft.ingredients) {
        final name = ing.name.trim();
        if (name.isEmpty) continue;
        final ingId = canonicalIngredientId(name);
        final norm = normalizeRo(name);
        final unitKey = UnitsCatalog.normalizeUnitKey(ing.unit);
        final aisle = ing.aisle.isEmpty
            ? LidlAisle.guessFromName(name).key
            : ing.aisle;

        final existingIng = await (_db.select(_db.ingredients)
              ..where((i) => i.normalizedName.equals(norm)))
            .getSingleOrNull();

        final resolvedIngId = existingIng?.id ?? ingId;
        if (existingIng == null) {
          await _db.into(_db.ingredients).insertOnConflictUpdate(
                IngredientsCompanion.insert(
                  id: resolvedIngId,
                  canonicalName: name,
                  normalizedName: norm,
                  defaultLidlAisle: Value(aisle),
                  defaultUnit: Value(unitKey),
                ),
              );
        }

        await _db.into(_db.recipeIngredients).insert(
              RecipeIngredientsCompanion.insert(
                recipeId: recipeId,
                ingredientId: resolvedIngId,
                displayName: name,
                quantity: ing.quantity > 0 ? ing.quantity : 1,
                unit: unitKey,
                notes: Value(ing.notes),
                isOptional: Value(ing.isOptional),
              ),
            );
      }
    });

    return recipeId;
  }

  Future<void> deleteRecipe(String recipeId) async {
    await (_db.delete(_db.recipes)..where((r) => r.id.equals(recipeId))).go();
  }
}
