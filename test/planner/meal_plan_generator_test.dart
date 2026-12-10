import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/seed_loader.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/domain/meal_plan_generator.dart';

void main() {
  late AppDatabase db;
  late PlannerRepository repo;
  late List<Recipe> allRecipes;
  late Map<String, List<RecipeIngredientWithDetails>> ingsByRecipe;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = PlannerRepository(db);
    final rawJson = await File('assets/data/recipes_ro.json').readAsString();
    await SeedLoader.seedFromJsonString(db, rawJson);
    allRecipes = await db.getAllRecipes();
    ingsByRecipe =
        await db.getIngredientsForRecipes(allRecipes.map((r) => r.id));
  });

  tearDown(() async => db.close());

  test('generates 7-day plan with zero repeated recipes', () async {
    final prefs = await db.getPreferences();
    final monday = DateTime(2026, 12, 7);

    final slots = MealPlanGenerator.generateWeek(
      weekStart: monday,
      allRecipes: allRecipes,
      ingredientsByRecipe: ingsByRecipe,
      prefs: prefs,
      options: const PlanGenerationOptions(seed: 42),
    );

    // 7 zile × 3 mese implicite = 21 sloturi
    expect(slots.length, 21);
    final ids = slots.map((s) => s.recipe.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test('strictly respects diets, allergens, excluded ingredients, and blocks',
      () async {
    await db.savePreferences(
      UserPreferencesTableCompanion(
        dietsJson: drift.Value(jsonEncode(['post_ortodox', 'fara_gluten'])),
        excludedAllergensJson: drift.Value(jsonEncode(['nuci', 'susan'])),
        excludedIngredientsJson: drift.Value(jsonEncode(['ciuperci'])),
        enabledMealTypesJson: drift.Value(jsonEncode(['pranz', 'cina'])),
      ),
    );
    final prefs = await db.getPreferences();

    // Blochează o rețetă vegană/post eligibilă
    final blockedId = allRecipes
        .firstWhere(
          (r) =>
              r.dietTags.contains('post_ortodox') &&
              r.dietTags.contains('fara_gluten'),
        )
        .id;
    await (db.update(db.recipes)..where((r) => r.id.equals(blockedId)))
        .write(const RecipesCompanion(isBlocked: drift.Value(true)));
    final freshRecipes = await db.getAllRecipes();

    final slots = MealPlanGenerator.generateWeek(
      weekStart: DateTime(2026, 12, 7),
      allRecipes: freshRecipes,
      ingredientsByRecipe: ingsByRecipe,
      prefs: prefs,
      options: const PlanGenerationOptions(seed: 7),
    );

    expect(slots, isNotEmpty);
    for (final slot in slots) {
      expect(slot.recipe.id, isNot(blockedId));
      expect(slot.recipe.dietTags, contains('post_ortodox'));
      expect(slot.recipe.dietTags, contains('fara_gluten'));
      final ings = ingsByRecipe[slot.recipe.id] ?? const [];
      for (final ing in ings) {
        expect(ing.ingredient.allergenTags, isNot(contains('nuci')));
        expect(ing.ingredient.allergenTags, isNot(contains('susan')));
        expect(ing.ingredient.normalizedName.contains('ciuperci'), isFalse);
      }
    }
  });

  test('preserves locked meals on regeneration and avoids duplicating them',
      () async {
    final monday = DateTime(2026, 12, 7);
    final firstRecipe = allRecipes.first;

    await repo.addManualRecipe(
      date: monday,
      mealType: 'pranz',
      recipeId: firstRecipe.id,
      servings: 4,
    );
    final initialMeals = await repo.getMealsForWeek(monday);
    final lockedId = initialMeals.single.meal.id;
    await repo.toggleLock(lockedId, false);

    await repo.generateAndSaveWeek(
      weekStart: monday,
      options: const PlanGenerationOptions(seed: 12),
    );

    final after = await repo.getMealsForWeek(monday);
    final stillLocked = after.firstWhere((m) => m.meal.id == lockedId);
    expect(stillLocked.meal.isLocked, isTrue);
    expect(stillLocked.meal.recipeId, firstRecipe.id);
    expect(stillLocked.meal.servings, 4);

    // Rețeta blocată nu apare de 2 ori în săptămână
    final occurrences =
        after.where((m) => m.meal.recipeId == firstRecipe.id).length;
    expect(occurrences, 1);
  });

  test('meal prep mode scales source servings and creates linked leftover slots',
      () async {
    await db.savePreferences(
      const UserPreferencesTableCompanion(householdSize: drift.Value(3)),
    );
    final prefs = await db.getPreferences();
    final monday = DateTime(2026, 12, 7);

    final slots = MealPlanGenerator.generateWeek(
      weekStart: monday,
      allRecipes: allRecipes,
      ingredientsByRecipe: ingsByRecipe,
      prefs: prefs,
      options: const PlanGenerationOptions(
        enableMealPrep: true,
        mealPrepExtraDays: 1,
        seed: 99,
      ),
    );

    final leftovers = slots.where((s) => s.isLeftover).toList();
    expect(leftovers.length, greaterThanOrEqualTo(2));
    for (final lo in leftovers) {
      expect(lo.sourceSlotIndex, isNotNull);
      final src = slots[lo.sourceSlotIndex!];
      expect(src.recipe.id, lo.recipe.id);
      expect(src.servings, greaterThan(prefs.householdSize));
    }
  });

  test('moves/swaps meals and copies plan between weeks', () async {
    final monday = DateTime(2026, 12, 7);
    final tuesday = monday.add(const Duration(days: 1));
    final nextMonday = monday.add(const Duration(days: 7));

    await repo.addManualRecipe(
      date: monday,
      mealType: 'pranz',
      recipeId: allRecipes[0].id,
    );
    await repo.addManualRecipe(
      date: tuesday,
      mealType: 'cina',
      recipeId: allRecipes[1].id,
    );

    final before = await repo.getMealsForWeek(monday);
    final mondayMeal =
        before.firstWhere((m) => isSameDay(m.meal.date, monday)).meal;

    // Drag & drop swap între luni prânz și marți cină
    await repo.moveOrSwapMeal(
      draggedMealId: mondayMeal.id,
      targetDate: tuesday,
      targetMealType: 'cina',
    );

    final afterSwap = await repo.getMealsForWeek(monday);
    final nowOnMonday =
        afterSwap.firstWhere((m) => isSameDay(m.meal.date, monday));
    final nowOnTuesday =
        afterSwap.firstWhere((m) => isSameDay(m.meal.date, tuesday));
    expect(nowOnMonday.meal.recipeId, allRecipes[1].id);
    expect(nowOnTuesday.meal.recipeId, allRecipes[0].id);

    // Copiere săptămână în săptămâna următoare
    final copied = await repo.copyWeekPlan(
      fromWeekStart: monday,
      toWeekStart: nextMonday,
    );
    expect(copied, 2);
    final nextWeekMeals = await repo.getMealsForWeek(nextMonday);
    expect(nextWeekMeals.length, 2);
  });
}
