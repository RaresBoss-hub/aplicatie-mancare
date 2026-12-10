import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/services/backup_service.dart';
import 'package:masamea/features/pantry/data/pantry_repository.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';

void main() {
  test('BackupService exports and restores full database round-trip', () async {
    final sourceDb = AppDatabase.forTesting(NativeDatabase.memory());
    final targetDb = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async {
      await sourceDb.close();
      await targetDb.close();
    });

    await sourceDb.savePreferences(
      const UserPreferencesTableCompanion(
        householdSize: drift.Value(4),
        weeklyBudgetRon: drift.Value(420.0),
        onboardingCompleted: drift.Value(true),
      ),
    );

    final recipeRepo = RecipeRepository(sourceDb);
    final plannerRepo = PlannerRepository(sourceDb);
    final pantryRepo = PantryRepository(sourceDb);

    final rId = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Supa mea specială',
        ingredients: [
          EditableIngredientInput(
            name: 'Morcovi',
            quantity: 300,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
        ],
        steps: [RecipeStepModel(text: 'Fierbe 20 minute.', timerSeconds: 1200)],
      ),
    );
    await recipeRepo.toggleFavorite(rId, false);
    await recipeRepo.setRating(rId, 5);

    await plannerRepo.addManualRecipe(
      date: DateTime(2026, 12, 7),
      mealType: 'pranz',
      recipeId: rId,
      servings: 4,
    );
    await pantryRepo.upsertItem(name: 'Morcovi', quantity: 500, unit: 'g');

    final jsonStr = await BackupService.exportToJsonString(sourceDb);
    final summary = await BackupService.importFromJsonString(targetDb, jsonStr);

    expect(summary.recipesRestored, 1);
    expect(summary.plansRestored, 1);
    expect(summary.pantryRestored, 1);

    final restoredPrefs = await targetDb.getPreferences();
    expect(restoredPrefs.householdSize, 4);
    expect(restoredPrefs.weeklyBudgetRon, 420.0);
    expect(restoredPrefs.onboardingCompleted, isTrue);

    final restoredRecipe = await targetDb.getRecipeById(rId);
    expect(restoredRecipe, isNotNull);
    expect(restoredRecipe!.isFavorite, isTrue);
    expect(restoredRecipe.rating, 5);

    final restoredPantry = await targetDb.select(targetDb.pantryItems).get();
    expect(restoredPantry.single.name, 'Morcovi');
    expect(restoredPantry.single.quantity, 500);
  });
}
