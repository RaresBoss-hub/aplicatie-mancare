import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/domain/meal_plan_generator.dart';
import 'package:uuid/uuid.dart';

class PlannedMealWithRecipe {
  const PlannedMealWithRecipe({
    required this.meal,
    this.recipe,
  });

  final PlannedMeal meal;
  final Recipe? recipe;

  String get displayTitle =>
      recipe?.title ?? meal.customTitle ?? 'Masă fără gătit';

  bool get isDiningOut => recipe == null && meal.customTitle != null;

  /// Macro-uri efective per persoană ținând cont de `meal.servingsScale`.
  int get effectiveKcal =>
      recipe == null ? 0 : (recipe!.kcalPerServing * meal.servingsScale).round();
  double get effectiveProtein =>
      recipe == null ? 0 : recipe!.proteinPerServing * meal.servingsScale;
  double get effectiveCarbs =>
      recipe == null ? 0 : recipe!.carbsPerServing * meal.servingsScale;
  double get effectiveFat =>
      recipe == null ? 0 : recipe!.fatPerServing * meal.servingsScale;
}

class PlannerRepository {
  PlannerRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Future<MealPlan> getOrCreatePlanForWeek(DateTime anyDateInWeek) async {
    final monday = startOfWeek(anyDateInWeek);
    final existing = await (_db.select(_db.mealPlans)
          ..where((p) => p.weekStartDate.equals(monday)))
        .getSingleOrNull();
    if (existing != null) return existing;

    final id = 'plan_${monday.year}_${monday.month}_${monday.day}';
    await _db.into(_db.mealPlans).insertOnConflictUpdate(
          MealPlansCompanion.insert(
            id: id,
            weekStartDate: monday,
          ),
        );
    return (_db.select(_db.mealPlans)
          ..where((p) => p.weekStartDate.equals(monday)))
        .getSingle();
  }

  Stream<List<PlannedMealWithRecipe>> watchMealsForWeek(DateTime weekStart) {
    final monday = startOfWeek(weekStart);
    final nextMonday = monday.add(const Duration(days: 7));

    final query = _db.select(_db.plannedMeals).join([
      leftOuterJoin(
        _db.recipes,
        _db.recipes.id.equalsExp(_db.plannedMeals.recipeId),
      ),
    ])
      ..where(
        _db.plannedMeals.date.isBiggerOrEqualValue(monday) &
            _db.plannedMeals.date.isSmallerThanValue(nextMonday),
      )
      ..orderBy([
        OrderingTerm.asc(_db.plannedMeals.date),
        OrderingTerm.asc(_db.plannedMeals.sortOrder),
      ]);

    return query.watch().map(
          (rows) => rows
              .map(
                (row) => PlannedMealWithRecipe(
                  meal: row.readTable(_db.plannedMeals),
                  recipe: row.readTableOrNull(_db.recipes),
                ),
              )
              .toList(),
        );
  }

  Future<List<PlannedMealWithRecipe>> getMealsForWeek(DateTime weekStart) async {
    final monday = startOfWeek(weekStart);
    final nextMonday = monday.add(const Duration(days: 7));

    final query = _db.select(_db.plannedMeals).join([
      leftOuterJoin(
        _db.recipes,
        _db.recipes.id.equalsExp(_db.plannedMeals.recipeId),
      ),
    ])
      ..where(
        _db.plannedMeals.date.isBiggerOrEqualValue(monday) &
            _db.plannedMeals.date.isSmallerThanValue(nextMonday),
      );

    final rows = await query.get();
    return rows
        .map(
          (row) => PlannedMealWithRecipe(
            meal: row.readTable(_db.plannedMeals),
            recipe: row.readTableOrNull(_db.recipes),
          ),
        )
        .toList();
  }

  /// Generează și salvează planul săptămânal păstrând mesele blocate (`isLocked`)
  /// și întorcând numărul de mese generate (compatibilitate cu apelurile existente).
  Future<int> generateAndSaveWeek({
    required DateTime weekStart,
    PlanGenerationOptions options = const PlanGenerationOptions(),
  }) async {
    final report = await generateAndSaveWeekWithReport(
      weekStart: weekStart,
      options: options,
    );
    return report.slots.length;
  }

  /// Generează și salvează planul săptămânal și întoarce raportul complet de buget & cost.
  Future<PlanGenerationResult> generateAndSaveWeekWithReport({
    required DateTime weekStart,
    PlanGenerationOptions options = const PlanGenerationOptions(),
  }) async {
    final plan = await getOrCreatePlanForWeek(weekStart);
    final prefs = await _db.getPreferences();
    final allRecipes = await _db.getAllRecipes();
    final ingsByRecipe =
        await _db.getIngredientsForRecipes(allRecipes.map((r) => r.id));
    final pantry = await _db.select(_db.pantryItems).get();

    final existingMeals = await (_db.select(_db.plannedMeals)
          ..where((m) => m.mealPlanId.equals(plan.id)))
        .get();
    final lockedMeals = existingMeals.where((m) => m.isLocked).toList();

    final report = MealPlanGenerator.generateWeekWithReport(
      weekStart: plan.weekStartDate,
      allRecipes: allRecipes,
      ingredientsByRecipe: ingsByRecipe,
      prefs: prefs,
      lockedMeals: lockedMeals,
      pantryItems: pantry,
      options: options,
    );
    final generated = report.slots;

    final idsByIndex = <int, String>{};
    for (var i = 0; i < generated.length; i++) {
      idsByIndex[i] = 'pm_${_uuid.v4().substring(0, 10)}';
    }

    await _db.transaction(() async {
      await (_db.delete(_db.plannedMeals)
            ..where(
              (m) => m.mealPlanId.equals(plan.id) & m.isLocked.equals(false),
            ))
          .go();

      await _db.batch((batch) {
        for (var i = 0; i < generated.length; i++) {
          final slot = generated[i];
          batch.insert(
            _db.plannedMeals,
            PlannedMealsCompanion.insert(
              id: idsByIndex[i]!,
              mealPlanId: plan.id,
              date: dateOnly(slot.date),
              mealType: slot.mealType,
              recipeId: Value(slot.recipe.id),
              servings: Value(slot.servings),
              servingsScale: Value(slot.servingsScale),
              isLocked: const Value(false),
              isLeftover: Value(slot.isLeftover),
              sourcePlannedMealId: Value(
                slot.sourceSlotIndex != null
                    ? idsByIndex[slot.sourceSlotIndex!]
                    : null,
              ),
              sortOrder: Value(MealType.fromKey(slot.mealType).sortOrder),
            ),
          );
        }
      });
    });

    return report;
  }

  /// Feedback „Mai multe ca aceasta”: crește scorul acestei categorii/surse proteice la generările viitoare.
  Future<void> feedbackMoreLikeThis(Recipe recipe) async {
    final prefs = await _db.getPreferences();
    final boosted = <String>{
      ...prefs.boostedTags,
      'protein:${recipe.proteinSource}',
      'cat:${recipe.imageCategory}',
    };
    final penalized = <String>{...prefs.penalizedTags}
      ..remove('protein:${recipe.proteinSource}')
      ..remove('cat:${recipe.imageCategory}');

    await _db.savePreferences(
      UserPreferencesTableCompanion(
        boostedTagsJson: Value(jsonEncode(boosted.toList())),
        penalizedTagsJson: Value(jsonEncode(penalized.toList())),
      ),
    );
  }

  /// Feedback „Nu mai vreau rețete ca aceasta”: blochează rețeta și opțional penalizează/exclude tag-ul.
  Future<void> feedbackLessLikeThis({
    required Recipe recipe,
    bool blockRecipe = true,
    String? penalizeTag,
    String? addDislikedCategory,
  }) async {
    if (blockRecipe) {
      await (_db.update(_db.recipes)..where((r) => r.id.equals(recipe.id)))
          .write(const RecipesCompanion(isBlocked: Value(true)));
    }

    final prefs = await _db.getPreferences();
    final penalized = <String>{...prefs.penalizedTags};
    final boosted = <String>{...prefs.boostedTags};
    final disliked = <String>{...prefs.dislikedCategories};

    if (penalizeTag != null && penalizeTag.isNotEmpty) {
      penalized.add(penalizeTag);
      boosted.remove(penalizeTag);
    }
    if (addDislikedCategory != null && addDislikedCategory.isNotEmpty) {
      disliked.add(addDislikedCategory);
    }

    await _db.savePreferences(
      UserPreferencesTableCompanion(
        penalizedTagsJson: Value(jsonEncode(penalized.toList())),
        boostedTagsJson: Value(jsonEncode(boosted.toList())),
        dislikedCategoriesJson: Value(jsonEncode(disliked.toList())),
      ),
    );
  }

  Future<void> toggleLock(String plannedMealId, bool currentValue) async {
    await (_db.update(_db.plannedMeals)
          ..where((m) => m.id.equals(plannedMealId)))
        .write(PlannedMealsCompanion(isLocked: Value(!currentValue)));
  }

  Future<void> swapRecipe(String plannedMealId, String newRecipeId) async {
    await (_db.update(_db.plannedMeals)
          ..where((m) => m.id.equals(plannedMealId)))
        .write(
      PlannedMealsCompanion(
        recipeId: Value(newRecipeId),
        customTitle: const Value(null),
        isLeftover: const Value(false),
        sourcePlannedMealId: const Value(null),
        servingsScale: const Value(1.0),
      ),
    );
  }

  Future<void> updateServings(String plannedMealId, int servings) async {
    await (_db.update(_db.plannedMeals)
          ..where((m) => m.id.equals(plannedMealId)))
        .write(PlannedMealsCompanion(servings: Value(servings.clamp(1, 20))));
  }

  Future<void> deletePlannedMeal(String plannedMealId) async {
    await (_db.delete(_db.plannedMeals)
          ..where((m) => m.id.equals(plannedMealId)))
        .go();
  }

  Future<void> addManualRecipe({
    required DateTime date,
    required String mealType,
    required String recipeId,
    int? servings,
    double servingsScale = 1.0,
    bool isLeftover = false,
    String? sourcePlannedMealId,
  }) async {
    final plan = await getOrCreatePlanForWeek(date);
    final prefs = await _db.getPreferences();
    final targetDate = dateOnly(date);

    await _db.transaction(() async {
      await (_db.delete(_db.plannedMeals)
            ..where(
              (m) =>
                  m.mealPlanId.equals(plan.id) &
                  m.date.equals(targetDate) &
                  m.mealType.equals(mealType),
            ))
          .go();

      await _db.into(_db.plannedMeals).insert(
            PlannedMealsCompanion.insert(
              id: 'pm_${_uuid.v4().substring(0, 10)}',
              mealPlanId: plan.id,
              date: targetDate,
              mealType: mealType,
              recipeId: Value(recipeId),
              servings: Value(servings ?? prefs.householdSize),
              servingsScale: Value(servingsScale),
              isLeftover: Value(isLeftover),
              sourcePlannedMealId: Value(sourcePlannedMealId),
              sortOrder: Value(MealType.fromKey(mealType).sortOrder),
            ),
          );
    });
  }

  Future<void> addDiningOut({
    required DateTime date,
    required String mealType,
    String label = 'Masă în oraș / fără gătit',
  }) async {
    final plan = await getOrCreatePlanForWeek(date);
    final targetDate = dateOnly(date);

    await _db.transaction(() async {
      await (_db.delete(_db.plannedMeals)
            ..where(
              (m) =>
                  m.mealPlanId.equals(plan.id) &
                  m.date.equals(targetDate) &
                  m.mealType.equals(mealType),
            ))
          .go();

      await _db.into(_db.plannedMeals).insert(
            PlannedMealsCompanion.insert(
              id: 'pm_${_uuid.v4().substring(0, 10)}',
              mealPlanId: plan.id,
              date: targetDate,
              mealType: mealType,
              recipeId: const Value(null),
              customTitle: Value(
                label.trim().isEmpty
                    ? 'Masă în oraș / fără gătit'
                    : label.trim(),
              ),
              servings: const Value(1),
              isLocked: const Value(true),
              sortOrder: Value(MealType.fromKey(mealType).sortOrder),
            ),
          );
    });
  }

  Future<void> moveOrSwapMeal({
    required String draggedMealId,
    required DateTime targetDate,
    required String targetMealType,
  }) async {
    final dragged = await (_db.select(_db.plannedMeals)
          ..where((m) => m.id.equals(draggedMealId)))
        .getSingleOrNull();
    if (dragged == null) return;

    final destDate = dateOnly(targetDate);
    if (isSameDay(dragged.date, destDate) &&
        dragged.mealType == targetMealType) {
      return;
    }

    final destPlan = await getOrCreatePlanForWeek(destDate);
    final existingAtDest = await (_db.select(_db.plannedMeals)
          ..where(
            (m) =>
                m.mealPlanId.equals(destPlan.id) &
                m.date.equals(destDate) &
                m.mealType.equals(targetMealType),
          ))
        .getSingleOrNull();

    await _db.transaction(() async {
      await (_db.update(_db.plannedMeals)
            ..where((m) => m.id.equals(dragged.id)))
          .write(
        PlannedMealsCompanion(
          mealPlanId: Value(destPlan.id),
          date: Value(destDate),
          mealType: Value(targetMealType),
          sortOrder: Value(MealType.fromKey(targetMealType).sortOrder),
        ),
      );

      if (existingAtDest != null && existingAtDest.id != dragged.id) {
        await (_db.update(_db.plannedMeals)
              ..where((m) => m.id.equals(existingAtDest.id)))
            .write(
          PlannedMealsCompanion(
            mealPlanId: Value(dragged.mealPlanId),
            date: Value(dragged.date),
            mealType: Value(dragged.mealType),
            sortOrder: Value(MealType.fromKey(dragged.mealType).sortOrder),
          ),
        );
      }
    });
  }

  Future<void> addLeftoverForNextDay(PlannedMeal source) async {
    if (source.recipeId == null) return;
    final nextDay = source.date.add(const Duration(days: 1));
    final prefs = await _db.getPreferences();
    await updateServings(source.id, source.servings + prefs.householdSize);
    await addManualRecipe(
      date: nextDay,
      mealType: source.mealType,
      recipeId: source.recipeId!,
      servings: prefs.householdSize,
      servingsScale: source.servingsScale,
      isLeftover: true,
      sourcePlannedMealId: source.id,
    );
  }

  Future<void> markCooked(PlannedMeal meal) async {
    final nextVal = !meal.isCooked;
    await (_db.update(_db.plannedMeals)..where((m) => m.id.equals(meal.id)))
        .write(PlannedMealsCompanion(isCooked: Value(nextVal)));

    if (nextVal && meal.recipeId != null) {
      final recipe = await _db.getRecipeById(meal.recipeId!);
      if (recipe != null) {
        final now = DateTime.now();
        await (_db.update(_db.recipes)..where((r) => r.id.equals(recipe.id)))
            .write(
          RecipesCompanion(
            timesCooked: Value(recipe.timesCooked + 1),
            lastCookedAt: Value(now),
          ),
        );
        await _db.into(_db.cookingHistoryEntries).insert(
              CookingHistoryEntriesCompanion.insert(
                recipeId: recipe.id,
                cookedAt: Value(now),
                servings: Value(meal.servings),
              ),
            );
      }
    }
  }

  Future<int> copyWeekPlan({
    required DateTime fromWeekStart,
    required DateTime toWeekStart,
  }) async {
    final fromMon = startOfWeek(fromWeekStart);
    final toMon = startOfWeek(toWeekStart);
    if (isSameDay(fromMon, toMon)) return 0;

    final sourceMeals = await getMealsForWeek(fromMon);
    if (sourceMeals.isEmpty) return 0;

    final targetPlan = await getOrCreatePlanForWeek(toMon);
    final idMap = <String, String>{};
    for (final item in sourceMeals) {
      idMap[item.meal.id] = 'pm_${_uuid.v4().substring(0, 10)}';
    }

    await _db.transaction(() async {
      await (_db.delete(_db.plannedMeals)
            ..where((m) => m.mealPlanId.equals(targetPlan.id)))
          .go();

      await _db.batch((batch) {
        for (final item in sourceMeals) {
          final m = item.meal;
          final dayOffset = dateOnly(m.date).difference(fromMon).inDays;
          final newDate = toMon.add(Duration(days: dayOffset));
          batch.insert(
            _db.plannedMeals,
            PlannedMealsCompanion.insert(
              id: idMap[m.id]!,
              mealPlanId: targetPlan.id,
              date: newDate,
              mealType: m.mealType,
              recipeId: Value(m.recipeId),
              customTitle: Value(m.customTitle),
              servings: Value(m.servings),
              servingsScale: Value(m.servingsScale),
              isLocked: Value(m.isLocked),
              isCooked: const Value(false),
              isLeftover: Value(m.isLeftover),
              sourcePlannedMealId: Value(
                m.sourcePlannedMealId != null
                    ? idMap[m.sourcePlannedMealId!]
                    : null,
              ),
              sortOrder: Value(m.sortOrder),
            ),
          );
        }
      });
    });

    return sourceMeals.length;
  }

  Future<List<Recipe>> getSwapSuggestions({
    required DateTime weekStart,
    required String mealType,
    required String? currentRecipeId,
  }) async {
    final prefs = await _db.getPreferences();
    final allRecipes = await _db.getAllRecipes();
    final ingsByRecipe =
        await _db.getIngredientsForRecipes(allRecipes.map((r) => r.id));
    final weekMeals = await getMealsForWeek(weekStart);
    final usedIds = weekMeals
        .map((e) => e.meal.recipeId)
        .whereType<String>()
        .toSet();

    return MealPlanGenerator.suggestSwapAlternatives(
      mealType: mealType,
      currentRecipeId: currentRecipeId,
      usedWeekRecipeIds: usedIds,
      allRecipes: allRecipes,
      ingredientsByRecipe: ingsByRecipe,
      prefs: prefs,
    );
  }
}
