import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/pantry/data/pantry_repository.dart';
import 'package:masamea/features/pantry/domain/pantry_matcher.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';

final pantryRepositoryProvider = Provider<PantryRepository>((ref) {
  return PantryRepository(ref.watch(appDatabaseProvider));
});

final pantryItemsStreamProvider = StreamProvider<List<PantryItem>>((ref) {
  return ref.watch(pantryRepositoryProvider).watchAllItems();
});

final pantryCookableRecipesProvider =
    FutureProvider<List<PantryRecipeMatch>>((ref) async {
  final pantry = await ref.watch(pantryItemsStreamProvider.future);
  if (pantry.isEmpty) return const [];
  final recipes = await ref.watch(allRecipesStreamProvider.future);
  final db = ref.watch(appDatabaseProvider);
  final prefs = ref.watch(userPreferencesProvider).asData?.value;
  final ingsByRecipe =
      await db.getIngredientsForRecipes(recipes.map((r) => r.id));

  return PantryMatcher.findCookableRecipes(
    recipes: recipes,
    ingredientsByRecipe: ingsByRecipe,
    pantryItems: pantry,
    expirySoonDays: prefs?.notifExpiryDaysBefore ?? 3,
  );
});
