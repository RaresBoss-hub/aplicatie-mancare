import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:masamea/core/database/tables.dart';

part 'app_database.g.dart';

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
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(userPreferencesTable).insertOnConflictUpdate(
            const UserPreferencesTableCompanion(id: Value(1)),
          );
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

  Stream<List<Recipe>> watchAllRecipes() {
    return (select(recipes)..orderBy([(r) => OrderingTerm.asc(r.title)]))
        .watch();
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
  int get totalMinutes => prepMinutes + cookMinutes;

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
