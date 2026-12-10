import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';
import 'package:masamea/features/recipes/domain/recipe_filter.dart';
import 'package:masamea/features/shopping/domain/cost_calculator.dart';

final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  return RecipeRepository(ref.watch(appDatabaseProvider));
});

final allRecipesStreamProvider = StreamProvider<List<Recipe>>((ref) {
  return ref.watch(recipeRepositoryProvider).watchAllRecipes();
});

/// Proiecție ușoară pentru lista de rețete (fără `stepsJson`), mult mai rapidă pe Web/Safari.
final recipeSummariesStreamProvider =
    StreamProvider<List<RecipeSummary>>((ref) {
  return ref.watch(appDatabaseProvider).watchRecipeSummaries();
});

final allIngredientsStreamProvider = StreamProvider<List<Ingredient>>((ref) {
  return ref.watch(appDatabaseProvider).watchAllIngredients();
});

final recipeByIdStreamProvider =
    StreamProvider.family<Recipe?, String>((ref, id) {
  return ref.watch(recipeRepositoryProvider).watchRecipe(id);
});

final recipeIngredientsStreamProvider =
    StreamProvider.family<List<RecipeIngredientWithDetails>, String>((ref, id) {
  return ref.watch(recipeRepositoryProvider).watchIngredientsForRecipe(id);
});

final normalizedRecipeIngredientsProvider =
    FutureProvider<Map<String, List<String>>>((ref) async {
  return ref
      .watch(recipeRepositoryProvider)
      .getAllRecipeIngredientNamesNormalized();
});

/// Cost calculat per rețetă (pe porție & per 100g proteine) — reactiv la editările de preț!
final recipeCostsMapProvider =
    FutureProvider<Map<String, RecipeCostBreakdown>>((ref) async {
  // Reactiv la modificări pe ingrediente (prețuri editate de utilizator) și rețete
  final summaries = ref.watch(recipeSummariesStreamProvider).asData?.value ??
      const <RecipeSummary>[];
  ref.watch(allIngredientsStreamProvider);
  if (summaries.isEmpty) return const {};

  final db = ref.watch(appDatabaseProvider);
  final grouped = await db.getAllRecipeIngredientsGrouped();
  final map = <String, RecipeCostBreakdown>{};
  for (final r in summaries) {
    final ings = grouped[r.id] ?? const [];
    map[r.id] = CostCalculator.estimateRecipeCost(
      defaultServings: r.defaultServings,
      proteinPerServing: r.proteinPerServing,
      ingredients: ings,
    );
  }
  return map;
});

class RecipeFilterNotifier extends Notifier<RecipeFilterState> {
  @override
  RecipeFilterState build() => const RecipeFilterState();

  void update(RecipeFilterState Function(RecipeFilterState) updater) {
    state = updater(state);
  }

  void reset() {
    state = const RecipeFilterState();
  }
}

final recipeFilterProvider =
    NotifierProvider<RecipeFilterNotifier, RecipeFilterState>(
  RecipeFilterNotifier.new,
);

final filteredRecipeSummariesProvider =
    Provider<AsyncValue<List<RecipeSummary>>>((ref) {
  final summariesAsync = ref.watch(recipeSummariesStreamProvider);
  final filter = ref.watch(recipeFilterProvider);
  final costsMap = ref.watch(recipeCostsMapProvider).asData?.value ??
      const <String, RecipeCostBreakdown>{};

  final needsIngredientIndex =
      filter.query.trim().isNotEmpty || filter.ingredientQuery.trim().isNotEmpty;
  final ingMap = needsIngredientIndex
      ? (ref.watch(normalizedRecipeIngredientsProvider).asData?.value ??
          const <String, List<String>>{})
      : const <String, List<String>>{};

  return summariesAsync.whenData(
    (list) => applyRecipeSummaryFilters(
      recipes: list,
      filter: filter,
      normalizedIngredientsByRecipe: ingMap,
      costsByRecipe: costsMap,
    ),
  );
});
