import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/services/backup_service.dart';
import 'package:masamea/features/pantry/data/pantry_repository.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/profile/data/weight_repository.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';

void main() {
  test('BackupService exports and restores full database including body profile & weight logs',
      () async {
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
        sex: drift.Value('male'),
        age: drift.Value(29),
        heightCm: drift.Value(182.0),
        weightKg: drift.Value(84.5),
        fitnessGoal: drift.Value('lean_bulk'),
        weeklyRateKg: drift.Value(0.25),
        eatingStyle: drift.Value('omnivor_gym'),
      ),
    );

    final recipeRepo = RecipeRepository(sourceDb);
    final plannerRepo = PlannerRepository(sourceDb);
    final pantryRepo = PantryRepository(sourceDb);
    final weightRepo = WeightRepository(sourceDb);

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
    await weightRepo.addEntry(
      date: DateTime(2026, 12, 1),
      weightKg: 84.5,
      bodyFatPercent: 15.0,
      notes: 'dimineața',
    );
    await weightRepo.addEntry(
      date: DateTime(2026, 12, 8),
      weightKg: 82.0,
    );

    final jsonStr = await BackupService.exportToJsonString(sourceDb);
    final summary = await BackupService.importFromJsonString(targetDb, jsonStr);

    expect(summary.recipesRestored, 1);
    expect(summary.plansRestored, 1);
    expect(summary.pantryRestored, 1);
    expect(summary.weightLogsRestored, 2);

    final restoredPrefs = await targetDb.getPreferences();
    expect(restoredPrefs.householdSize, 4);
    expect(restoredPrefs.weeklyBudgetRon, 420.0);
    expect(restoredPrefs.weightKg, 84.5);
    expect(restoredPrefs.fitnessGoal, 'lean_bulk');
    expect(restoredPrefs.eatingStyle, 'omnivor_gym');

    final restoredWeights = await targetDb.select(targetDb.weightLogs).get();
    expect(restoredWeights.length, 2);
    expect(restoredWeights.first.weightKg, 84.5);

    // Verifică recalcularea țintelor după scăderea > 2 kg
    final targetWeightRepo = WeightRepository(targetDb);
    final newTargets = await targetWeightRepo.applyNewWeightAndRecalculate(81.0);
    final afterRecalc = await targetDb.getPreferences();
    expect(afterRecalc.weightKg, 81.0);
    expect(afterRecalc.targetDailyKcal, newTargets.targetKcal);
    expect(afterRecalc.targetDailyProtein, newTargets.proteinGrams);
  });
}
