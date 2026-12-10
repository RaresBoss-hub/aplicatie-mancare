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
  // Reîncarcă atunci când lista de rețete se modifică (ex. rețetă nouă/editată).
  ref.watch(allRecipesStreamProvider);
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

final filteredRecipesProvider = Provider<AsyncValue<List<Recipe>>>((ref) {
  final recipesAsync = ref.watch(allRecipesStreamProvider);
  final ingMapAsync = ref.watch(normalizedRecipeIngredientsProvider);
  final filter = ref.watch(recipeFilterProvider);

  return recipesAsync.whenData((recipes) {
    final ingMap = ingMapAsync.asData?.value ?? const <String, List<String>>{};
    return applyRecipeFilters(
      recipes: recipes,
      filter: filter,
      normalizedIngredientsByRecipe: ingMap,
    );
  });
});
