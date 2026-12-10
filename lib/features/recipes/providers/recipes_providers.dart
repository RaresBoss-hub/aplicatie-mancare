import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';
import 'package:masamea/features/recipes/domain/recipe_filter.dart';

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

  // Încarcă indexul de ingrediente doar când utilizatorul caută efectiv text sau ingredient.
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
    ),
  );
});
