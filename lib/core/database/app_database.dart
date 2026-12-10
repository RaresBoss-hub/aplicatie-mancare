import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:masamea/core/database/tables.dart';

part 'app_database.g.dart';

/// Proiecție ușoară pentru listarea rapidă a rețetelor (fără `stepsJson` sau ingrediente).
class RecipeSummary {
  const RecipeSummary({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.imageCategory,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.defaultServings,
    required this.difficulty,
    required this.cuisine,
    required this.mealTypesJson,
    required this.dietTagsJson,
    required this.proteinSource,
    required this.kcalPerServing,
    required this.proteinPerServing,
    required this.carbsPerServing,
    required this.fatPerServing,
    required this.isCustom,
    required this.isFavorite,
    required this.rating,
    required this.isBlocked,
    required this.timesCooked,
    required this.fitnessTagsJson,
    required this.foodGroupsJson,
  });

  final String id;
  final String title;
  final String description;
  final String? imagePath;
  final String imageCategory;
  final int prepMinutes;
  final int cookMinutes;
  final int defaultServings;
  final String difficulty;
  final String cuisine;
  final String mealTypesJson;
  final String dietTagsJson;
  final String proteinSource;
  final int kcalPerServing;
  final double proteinPerServing;
  final double carbsPerServing;
  final double fatPerServing;
  final bool isCustom;
  final bool isFavorite;
  final int rating;
  final bool isBlocked;
  final int timesCooked;
  final String fitnessTagsJson;
  final String foodGroupsJson;

  int get totalMinutes => prepMinutes + cookMinutes;
  List<String> get mealTypes => _decodeStringList(mealTypesJson);
  List<String> get dietTags => _decodeStringList(dietTagsJson);
  List<String> get fitnessTags => _decodeStringList(fitnessTagsJson);
  List<String> get foodGroups => _decodeStringList(foodGroupsJson);

  /// Densitate proteică: g proteine per 100 kcal.
  double get proteinPer100Kcal =>
      kcalPerServing > 0 ? (proteinPerServing * 100.0) / kcalPerServing : 0.0;
}

@DriftDatabase(
  tables: [
    Recipes,
    Ingredients,
    RecipeIngredients,
    MealPlans,
    PlannedMeals,
    ShoppingItems,
    PantryItems,
    UserPreferencesTable,
    CookingHistoryEntries,
    WeightLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(userPreferencesTable).insertOnConflictUpdate(
            const UserPreferencesTableCompanion(id: Value(1)),
          );
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // 1. Coloane noi pe Recipes
            await m.addColumn(recipes, recipes.fitnessTagsJson);
            await m.addColumn(recipes, recipes.foodGroupsJson);
            await m.addColumn(recipes, recipes.seedVersion);

            // 2. Coloană nouă pe PlannedMeals (scalare fină porții)
            await m.addColumn(plannedMeals, plannedMeals.servingsScale);

            // 3. Coloane noi pe UserPreferencesTable (profil corporal + macro + preferințe sală)
            await m.addColumn(userPreferencesTable, userPreferencesTable.sex);
            await m.addColumn(userPreferencesTable, userPreferencesTable.age);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.heightCm);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.weightKg);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.bodyFatPercent);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.useKatchMcArdle);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.activityLevel);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.gymWorkoutsPerWeek);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.fitnessGoal);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.weeklyRateKg);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.profileConfigured);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.targetDailyCarbs);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.targetDailyFat);
            await m.addColumn(userPreferencesTable,
                userPreferencesTable.macroOverrideEnabled);
            await m.addColumn(userPreferencesTable,
                userPreferencesTable.mealDistributionJson);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.postWorkoutMealType);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.eatingStyle);
            await m.addColumn(userPreferencesTable,
                userPreferencesTable.preferredFoodGroupsJson);
            await m.addColumn(userPreferencesTable,
                userPreferencesTable.dislikedCategoriesJson);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.boostedTagsJson);
            await m.addColumn(
                userPreferencesTable, userPreferencesTable.penalizedTagsJson);

            // 4. Tabelă nouă pentru jurnalul de greutate
            await m.createTable(weightLogs);

            // 5. Indexuri SQLite pentru performanță
            await m.createIndex(idxRecipesBlockedFav);
            await m.createIndex(idxRecipesCuisine);
            await m.createIndex(idxRecipesCategory);
            await m.createIndex(idxRecipesNutrition);
            await m.createIndex(idxRecipeIngsRecipe);
            await m.createIndex(idxRecipeIngsIngredient);
            await m.createIndex(idxPlannedMealsPlan);
            await m.createIndex(idxPlannedMealsDate);
            await m.createIndex(idxShoppingItemsPlan);
            await m.createIndex(idxWeightLogsDate);
          }
          if (from < 3) {
            // v3: preț confirmat de utilizator vs. orientativ + rotunjire la pachet & bază de cămară
            await m.addColumn(ingredients, ingredients.isUserPrice);
            await customStatement(
              'UPDATE ingredients SET is_user_price = 1 WHERE estimated_price IS NOT NULL',
            );
            await m.addColumn(shoppingItems, shoppingItems.neededQuantity);
            await m.addColumn(shoppingItems, shoppingItems.neededUnit);
            await m.addColumn(shoppingItems, shoppingItems.packDescription);
            await m.addColumn(shoppingItems, shoppingItems.isPantryStaple);
            await m.addColumn(shoppingItems, shoppingItems.haveAtHome);
            await m.addColumn(shoppingItems, shoppingItems.isPriceConfirmed);
            await customStatement(
              'UPDATE shopping_items SET is_price_confirmed = 1 WHERE estimated_price IS NOT NULL',
            );
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'masamea_local_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }

  // -------------------- Preferințe utilizator --------------------

  Future<UserPreferencesTableData> getPreferences() async {
    final row = await (select(userPreferencesTable)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (row != null) return row;
    await into(userPreferencesTable).insertOnConflictUpdate(
      const UserPreferencesTableCompanion(id: Value(1)),
    );
    return (select(userPreferencesTable)..where((t) => t.id.equals(1)))
        .getSingle();
  }

  Stream<UserPreferencesTableData> watchPreferences() {
    return (select(userPreferencesTable)..where((t) => t.id.equals(1)))
        .watchSingle();
  }

  Future<void> savePreferences(UserPreferencesTableCompanion companion) async {
    await into(userPreferencesTable).insertOnConflictUpdate(
      companion.copyWith(id: const Value(1)),
    );
  }

  // -------------------- Rețete --------------------

  Future<int> countRecipes() async {
    final countExp = recipes.id.count();
    final query = selectOnly(recipes)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Future<int> maxSeedVersion() async {
    final maxExp = recipes.seedVersion.max();
    final query = selectOnly(recipes)
      ..addColumns([maxExp])
      ..where(recipes.isCustom.equals(false));
    final row = await query.getSingleOrNull();
    return row?.read(maxExp) ?? 0;
  }

  Stream<List<Recipe>> watchAllRecipes() {
    return (select(recipes)..orderBy([(r) => OrderingTerm.asc(r.title)]))
        .watch();
  }

  /// Interogare rapidă doar cu coloanele necesare listei (omite `stepsJson` și `sourceUrl`).
  Stream<List<RecipeSummary>> watchRecipeSummaries() {
    final q = selectOnly(recipes)
      ..addColumns([
        recipes.id,
        recipes.title,
        recipes.description,
        recipes.imagePath,
        recipes.imageCategory,
        recipes.prepMinutes,
        recipes.cookMinutes,
        recipes.defaultServings,
        recipes.difficulty,
        recipes.cuisine,
        recipes.mealTypesJson,
        recipes.dietTagsJson,
        recipes.proteinSource,
        recipes.kcalPerServing,
        recipes.proteinPerServing,
        recipes.carbsPerServing,
        recipes.fatPerServing,
        recipes.isCustom,
        recipes.isFavorite,
        recipes.rating,
        recipes.isBlocked,
        recipes.timesCooked,
        recipes.fitnessTagsJson,
        recipes.foodGroupsJson,
      ])
      ..orderBy([OrderingTerm.asc(recipes.title)]);

    return q.watch().map(
          (rows) => rows
              .map(
                (r) => RecipeSummary(
                  id: r.read(recipes.id)!,
                  title: r.read(recipes.title)!,
                  description: r.read(recipes.description) ?? '',
                  imagePath: r.read(recipes.imagePath),
                  imageCategory: r.read(recipes.imageCategory) ?? 'pan',
                  prepMinutes: r.read(recipes.prepMinutes) ?? 10,
                  cookMinutes: r.read(recipes.cookMinutes) ?? 20,
                  defaultServings: r.read(recipes.defaultServings) ?? 2,
                  difficulty: r.read(recipes.difficulty) ?? 'usor',
                  cuisine: r.read(recipes.cuisine) ?? 'Românească',
                  mealTypesJson: r.read(recipes.mealTypesJson) ?? '["pranz"]',
                  dietTagsJson: r.read(recipes.dietTagsJson) ?? '["omnivor"]',
                  proteinSource: r.read(recipes.proteinSource) ?? 'vegetal',
                  kcalPerServing: r.read(recipes.kcalPerServing) ?? 350,
                  proteinPerServing: r.read(recipes.proteinPerServing) ?? 15.0,
                  carbsPerServing: r.read(recipes.carbsPerServing) ?? 35.0,
                  fatPerServing: r.read(recipes.fatPerServing) ?? 12.0,
                  isCustom: r.read(recipes.isCustom) ?? false,
                  isFavorite: r.read(recipes.isFavorite) ?? false,
                  rating: r.read(recipes.rating) ?? 0,
                  isBlocked: r.read(recipes.isBlocked) ?? false,
                  timesCooked: r.read(recipes.timesCooked) ?? 0,
                  fitnessTagsJson: r.read(recipes.fitnessTagsJson) ?? '[]',
                  foodGroupsJson: r.read(recipes.foodGroupsJson) ?? '[]',
                ),
              )
              .toList(),
        );
  }

  Future<List<Recipe>> getAllRecipes() {
    return (select(recipes)..orderBy([(r) => OrderingTerm.asc(r.title)]))
        .get();
  }

  Future<Recipe?> getRecipeById(String id) {
    return (select(recipes)..where((r) => r.id.equals(id))).getSingleOrNull();
  }

  Future<List<RecipeIngredientWithDetails>> getIngredientsForRecipe(
    String recipeId,
  ) async {
    final query = select(recipeIngredients).join([
      innerJoin(
        ingredients,
        ingredients.id.equalsExp(recipeIngredients.ingredientId),
      ),
    ])
      ..where(recipeIngredients.recipeId.equals(recipeId));
    final rows = await query.get();
    return rows
        .map(
          (row) => RecipeIngredientWithDetails(
            recipeIngredient: row.readTable(recipeIngredients),
            ingredient: row.readTable(ingredients),
          ),
        )
        .toList();
  }

  /// Returnează toate ingredientele pentru un set de rețete (eficient pentru generator și listă).
  Future<Map<String, List<RecipeIngredientWithDetails>>>
      getIngredientsForRecipes(Iterable<String> recipeIds) async {
    final ids = recipeIds.toSet().toList();
    if (ids.isEmpty) return {};
    final query = select(recipeIngredients).join([
      innerJoin(
        ingredients,
        ingredients.id.equalsExp(recipeIngredients.ingredientId),
      ),
    ])
      ..where(recipeIngredients.recipeId.isIn(ids));
    final rows = await query.get();
    final map = <String, List<RecipeIngredientWithDetails>>{};
    for (final row in rows) {
      final ri = row.readTable(recipeIngredients);
      final ing = row.readTable(ingredients);
      map
          .putIfAbsent(ri.recipeId, () => [])
          .add(RecipeIngredientWithDetails(recipeIngredient: ri, ingredient: ing));
    }
    return map;
  }

  // -------------------- Ingrediente & Prețuri de referință --------------------

  Stream<List<Ingredient>> watchAllIngredients() {
    return (select(ingredients)
          ..orderBy([(i) => OrderingTerm.asc(i.canonicalName)]))
        .watch();
  }

  Future<List<Ingredient>> getAllIngredients() {
    return (select(ingredients)
          ..orderBy([(i) => OrderingTerm.asc(i.canonicalName)]))
        .get();
  }

  /// Returnează toate ingredientele pentru toate rețetele (util pentru calcul cost rețete).
  Future<Map<String, List<RecipeIngredientWithDetails>>>
      getAllRecipeIngredientsGrouped() async {
    final query = select(recipeIngredients).join([
      innerJoin(
        ingredients,
        ingredients.id.equalsExp(recipeIngredients.ingredientId),
      ),
    ]);
    final rows = await query.get();
    final map = <String, List<RecipeIngredientWithDetails>>{};
    for (final row in rows) {
      final ri = row.readTable(recipeIngredients);
      final ing = row.readTable(ingredients);
      map
          .putIfAbsent(ri.recipeId, () => [])
          .add(RecipeIngredientWithDetails(recipeIngredient: ri, ingredient: ing));
    }
    return map;
  }

  Future<void> updateIngredientPrice({
    required String ingredientId,
    required double? priceRon,
    required double? refQty,
    required String? refUnit,
    required bool isUserPrice,
  }) async {
    await (update(ingredients)..where((i) => i.id.equals(ingredientId))).write(
      IngredientsCompanion(
        estimatedPrice: Value(priceRon),
        priceReferenceQty: Value(refQty),
        priceReferenceUnit: Value(refUnit),
        isUserPrice: Value(isUserPrice),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}

class RecipeIngredientWithDetails {
  const RecipeIngredientWithDetails({
    required this.recipeIngredient,
    required this.ingredient,
  });

  final RecipeIngredient recipeIngredient;
  final Ingredient ingredient;
}

/// Extensii utile pentru parsarea câmpurilor JSON din entități.
extension RecipeJsonHelpers on Recipe {
  List<String> get mealTypes => _decodeStringList(mealTypesJson);
  List<String> get dietTags => _decodeStringList(dietTagsJson);
  List<String> get fitnessTags => _decodeStringList(fitnessTagsJson);
  List<String> get foodGroups => _decodeStringList(foodGroupsJson);
  int get totalMinutes => prepMinutes + cookMinutes;
  double get proteinPer100Kcal =>
      kcalPerServing > 0 ? (proteinPerServing * 100.0) / kcalPerServing : 0.0;

  List<RecipeStepModel> get steps {
    try {
      final raw = jsonDecode(stepsJson) as List<dynamic>;
      return raw
          .map((e) => RecipeStepModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }
}

extension IngredientJsonHelpers on Ingredient {
  List<String> get allergenTags => _decodeStringList(allergenTagsJson);
}

extension UserPreferencesJsonHelpers on UserPreferencesTableData {
  List<String> get diets => _decodeStringList(dietsJson);
  List<String> get excludedAllergens => _decodeStringList(excludedAllergensJson);
  List<String> get excludedIngredients =>
      _decodeStringList(excludedIngredientsJson);
  List<String> get enabledMealTypes => _decodeStringList(enabledMealTypesJson);
  List<String> get favoriteCuisines => _decodeStringList(favoriteCuisinesJson);
  List<String> get dislikedCuisines => _decodeStringList(dislikedCuisinesJson);
  List<String> get favoriteIngredients =>
      _decodeStringList(favoriteIngredientsJson);
  List<String> get dislikedIngredients =>
      _decodeStringList(dislikedIngredientsJson);
  List<String> get preferredFoodGroups =>
      _decodeStringList(preferredFoodGroupsJson);
  List<String> get dislikedCategories =>
      _decodeStringList(dislikedCategoriesJson);
  List<String> get boostedTags => _decodeStringList(boostedTagsJson);
  List<String> get penalizedTags => _decodeStringList(penalizedTagsJson);

  Map<String, int> get mealDistribution {
    try {
      final decoded = jsonDecode(mealDistributionJson) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, (v as num).round()));
    } catch (_) {
      return const {'mic_dejun': 25, 'pranz': 35, 'cina': 30, 'gustare': 10};
    }
  }
}

List<String> _decodeStringList(String jsonStr) {
  try {
    final decoded = jsonDecode(jsonStr) as List<dynamic>;
    return decoded.map((e) => e.toString()).toList();
  } catch (_) {
    return const [];
  }
}

class RecipeStepModel {
  const RecipeStepModel({required this.text, this.timerSeconds});

  final String text;
  final int? timerSeconds;

  factory RecipeStepModel.fromJson(Map<String, dynamic> json) {
    return RecipeStepModel(
      text: (json['text'] ?? '').toString(),
      timerSeconds: json['timerSeconds'] is int
          ? json['timerSeconds'] as int
          : int.tryParse('${json['timerSeconds']}'),
    );
  }

  Map<String, dynamic> toJson() => {
        'text': text,
        'timerSeconds': timerSeconds,
      };
}
