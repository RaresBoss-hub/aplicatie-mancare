import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/features/pantry/data/pantry_repository.dart';
import 'package:masamea/features/pantry/domain/pantry_matcher.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/presentation/nutrition_screen.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';

void main() {
  late AppDatabase db;
  late RecipeRepository recipeRepo;
  late PantryRepository pantryRepo;
  late PlannerRepository plannerRepo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    recipeRepo = RecipeRepository(db);
    pantryRepo = PantryRepository(db);
    plannerRepo = PlannerRepository(db);
  });

  tearDown(() async => db.close());

  test('PantryMatcher ranks 100% cookable & expiring-soon recipes highest',
      () async {
    final fullMatchId = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Omletă cu spanac',
        ingredients: [
          EditableIngredientInput(
            name: 'Ouă',
            quantity: 3,
            unit: 'buc',
            aisle: 'lactate_oua',
          ),
          EditableIngredientInput(
            name: 'Spanac proaspăt',
            quantity: 100,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
        ],
      ),
    );
    await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Paste cu somon',
        ingredients: [
          EditableIngredientInput(
            name: 'Spaghete',
            quantity: 200,
            unit: 'g',
            aisle: 'paste_orez_cereale',
          ),
          EditableIngredientInput(
            name: 'File de somon',
            quantity: 300,
            unit: 'g',
            aisle: 'peste',
          ),
          EditableIngredientInput(
            name: 'Ouă',
            quantity: 1,
            unit: 'buc',
            aisle: 'lactate_oua',
          ),
        ],
      ),
    );

    final tomorrow = DateTime.now().add(const Duration(days: 1));
    await pantryRepo.upsertItem(
      name: 'Ouă',
      quantity: 6,
      unit: 'buc',
    );
    await pantryRepo.upsertItem(
      name: 'Spanac proaspăt',
      quantity: 200,
      unit: 'g',
      expiryDate: tomorrow,
    );

    final recipes = await db.getAllRecipes();
    final ings = await db.getIngredientsForRecipes(recipes.map((r) => r.id));
    final pantry = await db.select(db.pantryItems).get();

    final matches = PantryMatcher.findCookableRecipes(
      recipes: recipes,
      ingredientsByRecipe: ings,
      pantryItems: pantry,
    );

    expect(matches.length, 2);
    expect(matches.first.recipe.id, fullMatchId);
    expect(matches.first.matchPercent, 100);
    expect(matches.first.usesExpiringSoonCount, 1);
    expect(matches.first.missingIngredients, isEmpty);
    expect(matches[1].missingIngredients.length, 2);
  });

  test('PantryRepository merges quantities and clears expired items', () async {
    await pantryRepo.upsertItem(name: 'Ceapă', quantity: 200, unit: 'g');
    await pantryRepo.upsertItem(name: 'Ceapă', quantity: 300, unit: 'g');

    final yesterday = DateTime.now().subtract(const Duration(days: 2));
    await pantryRepo.upsertItem(
      name: 'Iaurt natural',
      quantity: 200,
      unit: 'g',
      expiryDate: yesterday,
    );

    final before = await db.select(db.pantryItems).get();
    expect(before.length, 2);
    expect(before.firstWhere((p) => p.name == 'Ceapă').quantity, 500);

    final cleared = await pantryRepo.clearExpired();
    expect(cleared, 1);
    final after = await db.select(db.pantryItems).get();
    expect(after.length, 1);
    expect(after.single.name, 'Ceapă');
  });

  test('computeWeeklyNutrition summarizes daily and weekly macros accurately',
      () async {
    final rId = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Test macro',
        kcalPerServing: 500,
        proteinPerServing: 30,
        carbsPerServing: 45,
        fatPerServing: 20,
      ),
    );
    final monday = DateTime(2026, 12, 7);
    await plannerRepo.addManualRecipe(
      date: monday,
      mealType: 'pranz',
      recipeId: rId,
    );
    await plannerRepo.addManualRecipe(
      date: monday,
      mealType: 'cina',
      recipeId: rId,
    );

    final meals = await plannerRepo.getMealsForWeek(monday);
    final summary = computeWeeklyNutrition(monday, meals);
    expect(summary.length, 7);
    expect(summary.first.kcal, 1000);
    expect(summary.first.protein, 60);
    expect(summary.first.mealCount, 2);
    expect(summary[1].kcal, 0);
  });
}
