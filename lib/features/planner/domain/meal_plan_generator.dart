import 'dart:math';

import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/constants/fitness_constants.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';
import 'package:masamea/features/shopping/domain/cost_calculator.dart';
import 'package:masamea/features/shopping/domain/package_rounder.dart';
import 'package:masamea/features/shopping/domain/shopping_list_generator.dart';

const _stapleNormalizedIngredients = <String>{
  'sare',
  'piper negru',
  'ulei de masline',
  'ulei de floarea-soarelui',
  'ulei de susan',
  'zahar',
  'apa',
  'boia dulce',
  'boia afumata',
  'chimion macinat',
  'oregano uscat',
  'cimbru uscat',
  'rozmarin',
  'tarhon',
  'foi de dafin',
  'scortisoara',
  'turmeric',
  'pudra de curry',
  'fulgi de chili',
  'esenta de vanilie',
  'otet balsamic',
  'sos de soia',
  'mustar',
  'praf de copt',
  'miere',
  'cacao pudra',
  'pasta de tomate',
};

const _gymProteinSources = <String>{
  'pui',
  'curcan',
  'vita',
  'porc',
  'peste',
  'oua',
  'lactate',
};

const _budgetFriendlyProteins = <String>{
  'pui',
  'curcan',
  'oua',
  'lactate',
  'vegetal',
  'leguminoase',
};

const _expensiveIngredientKeywords = <String>{
  'file de somon',
  'somon',
  'creveti',
  'file de cod',
  'pulpa de vita',
  'carne tocata de vita',
  'halloumi',
  'pudra proteica',
  'avocado',
  'afine',
  'zmeura',
  'capsuni',
  'migdale',
  'nuci',
  'parmezan',
  'muschiulet de porc',
  'pastrav',
  'fructe de padure congelate',
};

const _cheapCarbFatKeywords = <String>{
  'orez',
  'cartof',
  'ovaz',
  'paste',
  'spaghete',
  'banane',
  'paine',
  'malai',
  'unt de arahide',
  'gris',
  'mere',
};

class GeneratedSlot {
  const GeneratedSlot({
    required this.date,
    required this.mealType,
    required this.recipe,
    required this.servings,
    this.servingsScale = 1.0,
    this.isLeftover = false,
    this.sourceSlotIndex,
  });

  final DateTime date;
  final String mealType;
  final Recipe recipe;
  final int servings;

  /// Scalare inteligentă per persoană (ex. 1.25×) pentru încadrare în ±5% kcal și [90%, 110%] proteine.
  final double servingsScale;
  final bool isLeftover;
  final int? sourceSlotIndex;

  GeneratedSlot copyWith({
    Recipe? recipe,
    int? servings,
    double? servingsScale,
    bool? isLeftover,
    int? Function()? sourceSlotIndex,
  }) {
    return GeneratedSlot(
      date: date,
      mealType: mealType,
      recipe: recipe ?? this.recipe,
      servings: servings ?? this.servings,
      servingsScale: servingsScale ?? this.servingsScale,
      isLeftover: isLeftover ?? this.isLeftover,
      sourceSlotIndex: sourceSlotIndex != null
          ? sourceSlotIndex()
          : this.sourceSlotIndex,
    );
  }
}

class PlanGenerationOptions {
  const PlanGenerationOptions({
    this.enableMealPrep = false,
    this.mealPrepExtraDays = 1,
    this.optimizeForBudget = false,
    this.onlyGymRecipes = false,
    this.seed,
  });

  final bool enableMealPrep;
  final int mealPrepExtraDays;

  /// Activează agresiv meal prep, refolosirea ingredientelor și înlocuirea rețetelor scumpe.
  final bool optimizeForBudget;

  /// Folosește exclusiv rețete dedicate de sală (high-protein / gym_budget / meal_prep / bulk / cut).
  final bool onlyGymRecipes;
  final int? seed;
}

/// Raport detaliat întors de generatorul de plan (sloturi + cost pe pachete + status buget).
class PlanGenerationResult {
  const PlanGenerationResult({
    required this.slots,
    required this.estimatedListCost,
    required this.dailyEstimatedCost,
    required this.budgetRon,
    required this.budgetExceeded,
    required this.uniqueNonStapleIngredients,
    required this.shoppingEntries,
    this.minimumEstimatedCost,
  });

  final List<GeneratedSlot> slots;
  final double estimatedListCost;
  final double dailyEstimatedCost;
  final double? budgetRon;
  final bool budgetExceeded;
  final double? minimumEstimatedCost;
  final int uniqueNonStapleIngredients;
  final List<AggregatedShoppingEntry> shoppingEntries;
}

class RecipeClassification {
  const RecipeClassification({
    required this.dislikedTags,
    required this.foodGroups,
    required this.isSalad,
    required this.hasExpensiveIngredient,
    required this.hasCheapCarbOrFat,
    required this.nonStapleIngredients,
    required this.stapleIngredients,
    required this.costPerServing,
  });

  final Set<String> dislikedTags;
  final Set<String> foodGroups;
  final bool isSalad;
  final bool hasExpensiveIngredient;
  final bool hasCheapCarbOrFat;
  final Set<String> nonStapleIngredients;
  final Set<String> stapleIngredients;
  final double costPerServing;
}

/// Clasifică o rețetă în categorii („salate”, „humus”, „tofu”, „quinoa”, etc.),
/// grupe preferate de sală și cost estimat pe porție.
class RecipeGymClassifier {
  static RecipeClassification classify(
    Recipe r,
    List<RecipeIngredientWithDetails> ings,
  ) {
    final normTitle = normalizeRo(r.title);
    final ingNames = ings.map((i) => i.ingredient.normalizedName).toSet();
    final explicitGroups = r.foodGroups.toSet();

    final disliked = <String>{};
    final groups = <String>{...explicitGroups};

    // Detectare categorii din „Nu vreau”
    final isSalad = r.imageCategory == 'salad' ||
        explicitGroups.contains('salate') ||
        normTitle.startsWith('salata ') ||
        (normTitle.contains('salata') &&
            !normTitle.contains('cu salata') &&
            !normTitle.contains('salata de vinete'));
    if (isSalad) disliked.add('salate');

    if (normTitle.contains('hummus') ||
        normTitle.contains('humus') ||
        ingNames.any((n) => n.contains('hummus') || n.contains('humus')) ||
        explicitGroups.contains('humus')) {
      disliked.add('humus');
    }
    if (r.proteinSource == 'tofu' ||
        normTitle.contains('tofu') ||
        ingNames.any((n) => n.contains('tofu'))) {
      disliked.add('tofu');
    }
    if (normTitle.contains('quinoa') ||
        ingNames.any((n) => n.contains('quinoa'))) {
      disliked.add('quinoa');
    }
    if (r.proteinSource == 'leguminoase' ||
        normTitle.contains('linte') ||
        normTitle.contains('naut') ||
        normTitle.contains('falafel') ||
        normTitle.contains('fasole') ||
        ingNames.any(
          (n) => n.contains('linte') || n.contains('naut'),
        )) {
      disliked.add('linte_naut');
    }
    if (r.dietTags.contains('vegan') &&
        !_gymProteinSources.contains(r.proteinSource)) {
      disliked.add('vegan');
    }
    if (normTitle.contains('supa crema') ||
        normTitle.contains('supa-crema') ||
        explicitGroups.contains('supe_crema')) {
      disliked.add('supe_crema');
    }
    if (normTitle.contains('ciuperci') ||
        ingNames.any((n) => n.contains('ciuperci'))) {
      disliked.add('ciuperci');
    }
    if (normTitle.contains('creveti') ||
        ingNames.any((n) => n.contains('creveti'))) {
      disliked.add('fructe_mare');
    }
    if (normTitle.contains('ficatei') ||
        ingNames.any((n) => n.contains('ficatei'))) {
      disliked.add('organe');
    }

    // Detectare grupe preferate pentru sală
    if (r.proteinSource == 'pui' || r.proteinSource == 'curcan') {
      groups.add('pui_curcan');
    } else if (r.proteinSource == 'vita') {
      groups.add('vita');
    } else if (r.proteinSource == 'porc') {
      groups.add('porc_slab');
    } else if (r.proteinSource == 'peste') {
      groups.add('peste_fructe_mare');
    } else if (r.proteinSource == 'oua') {
      groups.add('oua');
    } else if (r.proteinSource == 'lactate') {
      groups.add('lactate_proteice');
    }

    final hasCheapCarbOrFat = ingNames.any(
      (n) => _cheapCarbFatKeywords.any((kw) => n.contains(kw)),
    );
    if (hasCheapCarbOrFat) {
      groups.add('carbo_complecsi');
    }
    if (const {'stew', 'baked', 'rice', 'pasta', 'pan', 'bowl'}
        .contains(r.imageCategory)) {
      groups.add('gatite_consistente');
    }

    final nonStaples = <String>{};
    final staples = <String>{};
    var hasExpensive = false;
    for (final item in ings) {
      final norm = item.ingredient.normalizedName;
      if (PackageRounder.isPantryStaple(
        item.ingredient.canonicalName,
        item.ingredient.defaultLidlAisle,
      )) {
        staples.add(norm);
      } else {
        nonStaples.add(norm);
      }
      if (_expensiveIngredientKeywords.any((kw) => norm.contains(kw))) {
        hasExpensive = true;
      }
    }

    final costBreakdown = CostCalculator.estimateRecipeCost(
      defaultServings: r.defaultServings,
      proteinPerServing: r.proteinPerServing,
      ingredients: ings,
    );

    return RecipeClassification(
      dislikedTags: disliked,
      foodGroups: groups,
      isSalad: isSalad,
      hasExpensiveIngredient: hasExpensive,
      hasCheapCarbOrFat: hasCheapCarbOrFat,
      nonStapleIngredients: nonStaples,
      stapleIngredients: staples,
      costPerServing: costBreakdown.costPerServing,
    );
  }
}

class MealPlanGenerator {
  static const double maxProteinOverRatio = 1.10;
  static const double minProteinRatio = 0.90;

  /// Metodă simplă care întoarce direct lista de sloturi (compatibilă cu apelurile existente).
  static List<GeneratedSlot> generateWeek({
    required DateTime weekStart,
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
    List<PlannedMeal> lockedMeals = const [],
    List<PantryItem> pantryItems = const [],
    PlanGenerationOptions options = const PlanGenerationOptions(),
  }) {
    return generateWeekWithReport(
      weekStart: weekStart,
      allRecipes: allRecipes,
      ingredientsByRecipe: ingredientsByRecipe,
      prefs: prefs,
      lockedMeals: lockedMeals,
      pantryItems: pantryItems,
      options: options,
    ).slots;
  }

  /// Generează planul săptămânal cu:
  /// - încadrare strictă în ±5% kcal și [90%, 110%] proteine (fără depășire > +10%!)
  /// - constrângere dură de buget pe pachete întregi (minus cămară), cu optimizare
  ///   automată prin înlocuire rețete scumpe, refolosire ingrediente (≤~25 unice) și meal prep
  /// - raport sincer dacă bugetul nu poate fi atins fără a încălca țintele.
  static PlanGenerationResult generateWeekWithReport({
    required DateTime weekStart,
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
    List<PlannedMeal> lockedMeals = const [],
    List<PantryItem> pantryItems = const [],
    PlanGenerationOptions options = const PlanGenerationOptions(),
  }) {
    final classifications = <String, RecipeClassification>{
      for (final r in allRecipes)
        r.id: RecipeGymClassifier.classify(
          r,
          ingredientsByRecipe[r.id] ?? const [],
        ),
    };

    final baseEligible = filterEligibleRecipes(
      allRecipes: allRecipes,
      ingredientsByRecipe: ingredientsByRecipe,
      prefs: prefs,
      classifications: classifications,
    );
    var eligible = baseEligible;
    if (options.onlyGymRecipes) {
      final gymOnly = baseEligible.where(_isGymRecipe).toList();
      if (gymOnly.length >= 10) {
        eligible = gymOnly;
      }
    }
    if (eligible.isEmpty) {
      return PlanGenerationResult(
        slots: const [],
        estimatedListCost: 0,
        dailyEstimatedCost: 0,
        budgetRon: prefs.weeklyBudgetRon,
        budgetExceeded: false,
        uniqueNonStapleIngredients: 0,
        shoppingEntries: const [],
      );
    }

    final budget = prefs.weeklyBudgetRon;
    final hasBudgetConstraint = budget != null && budget > 0;
    final baseSeed = options.seed ?? DateTime.now().microsecondsSinceEpoch;
    final recipeById = {for (final r in allRecipes) r.id: r};
    final dailyTargets = NutritionCalculator.resolveEffectiveTargets(prefs);

    // 1. Generare inițială (dacă e activat optimizeForBudget, pornim direct în mod budget-friendly)
    var bestSlots = _generateSingleCandidate(
      weekStart: weekStart,
      eligible: eligible,
      recipeById: recipeById,
      ingredientsByRecipe: ingredientsByRecipe,
      classifications: classifications,
      prefs: prefs,
      dailyTargets: dailyTargets,
      lockedMeals: lockedMeals,
      enableMealPrep: options.enableMealPrep || options.optimizeForBudget,
      mealPrepExtraDays: options.optimizeForBudget ? 2 : options.mealPrepExtraDays,
      budgetMode: options.optimizeForBudget || hasBudgetConstraint,
      aggressiveBudgetMealPrep: options.optimizeForBudget,
      seed: baseSeed,
    );

    var bestEval = _evaluatePlanCost(
      weekStart: weekStart,
      slots: bestSlots,
      lockedMeals: lockedMeals,
      recipeById: recipeById,
      ingredientsByRecipe: ingredientsByRecipe,
      pantryItems: pantryItems,
    );

    // 2. Dacă depășim bugetul (sau am cerut explicit „Optimizează costul”), rulăm optimizări dedicate!
    final needsOptimization = options.optimizeForBudget ||
        (hasBudgetConstraint && bestEval.cost > budget);

    if (needsOptimization && bestSlots.isNotEmpty) {
      // A) Încercăm 3 variante agresive (meal prep extins + fără vită/somon/creveți/whey + ingrediente comune)
      for (var attempt = 0; attempt < 4; attempt++) {
        final cand = _generateSingleCandidate(
          weekStart: weekStart,
          eligible: eligible,
          recipeById: recipeById,
          ingredientsByRecipe: ingredientsByRecipe,
          classifications: classifications,
          prefs: prefs,
          dailyTargets: dailyTargets,
          lockedMeals: lockedMeals,
          enableMealPrep: true,
          mealPrepExtraDays: 2,
          budgetMode: true,
          aggressiveBudgetMealPrep: true,
          strictBudgetFilter: attempt >= 1,
          seed: baseSeed + 1009 * (attempt + 1),
        );
        final optimized = _iterativeCostReduction(
          weekStart: weekStart,
          initialSlots: cand,
          lockedMeals: lockedMeals,
          recipeById: recipeById,
          eligible: eligible,
          ingredientsByRecipe: ingredientsByRecipe,
          classifications: classifications,
          pantryItems: pantryItems,
          prefs: prefs,
          dailyTargets: dailyTargets,
          budget: budget,
        );
        final eval = _evaluatePlanCost(
          weekStart: weekStart,
          slots: optimized,
          lockedMeals: lockedMeals,
          recipeById: recipeById,
          ingredientsByRecipe: ingredientsByRecipe,
          pantryItems: pantryItems,
        );
        if (eval.cost < bestEval.cost) {
          bestSlots = optimized;
          bestEval = eval;
        }
        if (hasBudgetConstraint &&
            bestEval.cost <= budget &&
            bestEval.uniqueNonStaple <= 25 &&
            !options.optimizeForBudget) {
          break;
        }
      }

      // B) Optimizare iterativă finală și pe cel mai bun candidat
      final polished = _iterativeCostReduction(
        weekStart: weekStart,
        initialSlots: bestSlots,
        lockedMeals: lockedMeals,
        recipeById: recipeById,
        eligible: eligible,
        ingredientsByRecipe: ingredientsByRecipe,
        classifications: classifications,
        pantryItems: pantryItems,
        prefs: prefs,
        dailyTargets: dailyTargets,
        budget: budget,
      );
      final polishedEval = _evaluatePlanCost(
        weekStart: weekStart,
        slots: polished,
        lockedMeals: lockedMeals,
        recipeById: recipeById,
        ingredientsByRecipe: ingredientsByRecipe,
        pantryItems: pantryItems,
      );
      if (polishedEval.cost < bestEval.cost) {
        bestSlots = polished;
        bestEval = polishedEval;
      }
    }

    final exceeded = hasBudgetConstraint && bestEval.cost > budget + 0.01;
    return PlanGenerationResult(
      slots: bestSlots,
      estimatedListCost: bestEval.cost,
      dailyEstimatedCost: _round2(bestEval.cost / 7.0),
      budgetRon: budget,
      budgetExceeded: exceeded,
      minimumEstimatedCost: exceeded ? bestEval.cost : null,
      uniqueNonStapleIngredients: bestEval.uniqueNonStaple,
      shoppingEntries: bestEval.entries,
    );
  }

  static List<GeneratedSlot> _generateSingleCandidate({
    required DateTime weekStart,
    required List<Recipe> eligible,
    required Map<String, Recipe> recipeById,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required Map<String, RecipeClassification> classifications,
    required UserPreferencesTableData prefs,
    required NutritionTargets dailyTargets,
    required List<PlannedMeal> lockedMeals,
    required bool enableMealPrep,
    required int mealPrepExtraDays,
    required bool budgetMode,
    required bool aggressiveBudgetMealPrep,
    bool strictBudgetFilter = false,
    required int seed,
  }) {
    final rng = Random(seed);
    final days = daysOfWeek(weekStart);

    final enabledMeals = prefs.enabledMealTypes.isEmpty
        ? ['mic_dejun', 'pranz', 'cina']
        : (prefs.enabledMealTypes.toList()
          ..sort(
            (a, b) => MealType.fromKey(a)
                .sortOrder
                .compareTo(MealType.fromKey(b).sortOrder),
          ));

    // În mod buget strict, eliminăm vita, somonul, creveții, pudra proteică scumpă etc. (dacă rămân destule rețete)
    var workingPool = eligible;
    if (strictBudgetFilter) {
      final cheapPool = eligible.where((r) {
        final cls = classifications[r.id];
        if (cls == null) return true;
        if (r.proteinSource == 'vita') return false;
        if (cls.hasExpensiveIngredient) return false;
        return cls.costPerServing <= 14.0;
      }).toList();
      if (cheapPool.length >= 18) {
        workingPool = cheapPool;
      }
    }

    final mealTargetsList = NutritionCalculator.computeMealTargets(
      daily: dailyTargets,
      enabledMealTypes: enabledMeals,
      distribution: prefs.mealDistribution,
      postWorkoutMealType: prefs.postWorkoutMealType,
    );
    final mealTargetByType = {
      for (final mt in mealTargetsList) mt.mealType: mt,
    };

    final lockedKeys = <String>{};
    final usedRecipeIds = <String>{};
    final weekNonStapleCounts = <String, int>{};
    final weekStapleCounts = <String, int>{};

    var saladsUsedThisWeek = 0;
    for (final locked in lockedMeals) {
      lockedKeys.add(_slotKey(locked.date, locked.mealType));
      if (locked.recipeId != null) {
        usedRecipeIds.add(locked.recipeId!);
        final cls = classifications[locked.recipeId!];
        if (cls?.isSalad == true) saladsUsedThisWeek++;
        if (cls != null) {
          _trackRecipeIngredients(cls, weekNonStapleCounts, weekStapleCounts);
        }
      }
    }

    final results = <GeneratedSlot>[];
    final proteinUsage = <String, int>{};
    final cuisineUsage = <String, int>{};
    final recentDayMainProteins = <String>[];
    String? lastMainCuisine;

    // Setup Meal Prep / Resturi (în mod buget agresiv facem batch-cooking pe prânz, cină și opțional mic dejun/gustare)
    final mealPrepSourceIndices = <String, int>{};
    final leftoverTargets = <String, String>{};
    if (enableMealPrep) {
      if (enabledMeals.contains('pranz')) {
        _wireMealPrepChain(
          days: days,
          mealType: 'pranz',
          sourceDayIdx: 0,
          targetDayIndices: mealPrepExtraDays >= 2 ? [1, 2] : [1],
          lockedKeys: lockedKeys,
          leftoverTargets: leftoverTargets,
        );
        _wireMealPrepChain(
          days: days,
          mealType: 'pranz',
          sourceDayIdx: 3,
          targetDayIndices: aggressiveBudgetMealPrep ? [4, 5] : [4],
          lockedKeys: lockedKeys,
          leftoverTargets: leftoverTargets,
        );
      }
      if (aggressiveBudgetMealPrep) {
        if (enabledMeals.contains('cina')) {
          _wireMealPrepChain(
            days: days,
            mealType: 'cina',
            sourceDayIdx: 0,
            targetDayIndices: [1, 2],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
          _wireMealPrepChain(
            days: days,
            mealType: 'cina',
            sourceDayIdx: 3,
            targetDayIndices: [4, 5, 6],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
          _wireMealPrepChain(
            days: days,
            mealType: 'pranz',
            sourceDayIdx: 3,
            targetDayIndices: [6],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
        }
        if (enabledMeals.contains('mic_dejun')) {
          // Aliniat pe aceleași 2 blocuri (L-Ma-Mi și J-V-S-D) ca macro-urile zilnice să rămână exact în țintă
          _wireMealPrepChain(
            days: days,
            mealType: 'mic_dejun',
            sourceDayIdx: 0,
            targetDayIndices: [1, 2],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
          _wireMealPrepChain(
            days: days,
            mealType: 'mic_dejun',
            sourceDayIdx: 3,
            targetDayIndices: [4, 5, 6],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
        }
        if (enabledMeals.contains('gustare')) {
          _wireMealPrepChain(
            days: days,
            mealType: 'gustare',
            sourceDayIdx: 0,
            targetDayIndices: [1, 2],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
          _wireMealPrepChain(
            days: days,
            mealType: 'gustare',
            sourceDayIdx: 3,
            targetDayIndices: [4, 5, 6],
            lockedKeys: lockedKeys,
            leftoverTargets: leftoverTargets,
          );
        }
      }
    }

    final leftoverCountBySource = <String, int>{};
    for (final srcKey in leftoverTargets.values) {
      leftoverCountBySource[srcKey] = (leftoverCountBySource[srcKey] ?? 0) + 1;
    }

    final maxDayMinutes =
        prefs.maxCookMinutesPerDay >= 120 ? 999 : prefs.maxCookMinutesPerDay;
    final dislikesSalads = prefs.dislikedCategories.contains('salate');
    final targetDensity = dailyTargets.targetKcal > 0
        ? (dailyTargets.proteinGrams * 100.0) / dailyTargets.targetKcal
        : 6.0;

    for (var dayIdx = 0; dayIdx < days.length; dayIdx++) {
      final day = days[dayIdx];
      var dayCookMinutesUsed = 0;
      final daySlotIndices = <int>[];
      final lockedOnDay = <PlannedMeal>[];

      var dayKcalSoFar = 0.0;
      var dayProtSoFar = 0.0;

      for (final locked in lockedMeals) {
        if (isSameDay(locked.date, day)) {
          lockedOnDay.add(locked);
          if (locked.recipeId != null) {
            final lr = recipeById[locked.recipeId];
            if (lr != null) {
              dayKcalSoFar += lr.kcalPerServing * locked.servingsScale;
              dayProtSoFar += lr.proteinPerServing * locked.servingsScale;
              if (!locked.isLeftover) {
                dayCookMinutesUsed += lr.totalMinutes;
              }
            }
          }
        }
      }

      String? blockedStreakProtein;
      if (recentDayMainProteins.length >= 3) {
        final last3 =
            recentDayMainProteins.sublist(recentDayMainProteins.length - 3);
        if (last3[0] == last3[1] && last3[1] == last3[2]) {
          blockedStreakProtein = last3[2];
        }
      }

      String? dayPrimaryProtein;

      for (var mealIdx = 0; mealIdx < enabledMeals.length; mealIdx++) {
        final mealType = enabledMeals[mealIdx];
        final key = _slotKey(day, mealType);
        if (lockedKeys.contains(key)) continue;

        final sourceKey = leftoverTargets[key];
        if (sourceKey != null && mealPrepSourceIndices.containsKey(sourceKey)) {
          final srcIdx = mealPrepSourceIndices[sourceKey]!;
          final srcSlot = results[srcIdx];
          final newIdx = results.length;
          results.add(
            GeneratedSlot(
              date: day,
              mealType: mealType,
              recipe: srcSlot.recipe,
              servings: prefs.householdSize,
              servingsScale: srcSlot.servingsScale,
              isLeftover: true,
              sourceSlotIndex: srcIdx,
            ),
          );
          daySlotIndices.add(newIdx);
          dayKcalSoFar += srcSlot.recipe.kcalPerServing * srcSlot.servingsScale;
          dayProtSoFar +=
              srcSlot.recipe.proteinPerServing * srcSlot.servingsScale;
          continue;
        }

        final isMealPrepSource = leftoverCountBySource.containsKey(key);
        final remainingDayMinutes =
            (maxDayMinutes - dayCookMinutesUsed).clamp(15, 999);
        final allowSaladHere = !dislikesSalads && saladsUsedThisWeek < 1;

        // Calculează densitatea proteică dorită pentru restul zilei
        // (ca să nu trecem peste +10% proteine, completând cu carbo/grăsimi ieftine!)
        final remKcal =
            (dailyTargets.targetKcal - dayKcalSoFar).clamp(250.0, 4000.0);
        final remProt =
            (dailyTargets.proteinGrams - dayProtSoFar).clamp(0.0, 260.0);
        final desiredDensity =
            ((remProt * 100.0) / remKcal).clamp(1.5, targetDensity * 1.35);

        final picked = _pickBestRecipe(
          mealType: mealType,
          mealTarget: mealTargetByType[mealType],
          desiredProteinDensity: desiredDensity,
          dailyTargetProtein: dailyTargets.proteinGrams.toDouble(),
          dayProtSoFar: dayProtSoFar,
          eligible: workingPool,
          usedRecipeIds: usedRecipeIds,
          ingredientsByRecipe: ingredientsByRecipe,
          classifications: classifications,
          weekNonStapleCounts: weekNonStapleCounts,
          weekStapleCounts: weekStapleCounts,
          proteinUsage: proteinUsage,
          cuisineUsage: cuisineUsage,
          lastMainProtein: recentDayMainProteins.isNotEmpty
              ? recentDayMainProteins.last
              : null,
          blockedStreakProtein: blockedStreakProtein,
          lastMainCuisine: lastMainCuisine,
          remainingDayMinutes: remainingDayMinutes,
          prefs: prefs,
          allowSalad: allowSaladHere,
          preferBatchFriendly: isMealPrepSource,
          budgetMode: budgetMode,
          rng: rng,
        );

        if (picked == null) continue;

        final leftoverCopies = leftoverCountBySource[key] ?? 0;
        final slotServings = prefs.householdSize * (1 + leftoverCopies);
        final newIndex = results.length;

        results.add(
          GeneratedSlot(
            date: day,
            mealType: mealType,
            recipe: picked,
            servings: slotServings,
            servingsScale: 1.0,
            isLeftover: false,
          ),
        );
        daySlotIndices.add(newIndex);
        dayKcalSoFar += picked.kcalPerServing;
        dayProtSoFar += picked.proteinPerServing;

        if (isMealPrepSource) {
          mealPrepSourceIndices[key] = newIndex;
        }

        usedRecipeIds.add(picked.id);
        final cls = classifications[picked.id];
        if (cls != null) {
          if (cls.isSalad) saladsUsedThisWeek++;
          _trackRecipeIngredients(cls, weekNonStapleCounts, weekStapleCounts);
        }
        dayCookMinutesUsed += picked.totalMinutes;

        if (mealType == 'pranz' || mealType == 'cina') {
          dayPrimaryProtein ??= picked.proteinSource;
          proteinUsage[picked.proteinSource] =
              (proteinUsage[picked.proteinSource] ?? 0) + 1;
          cuisineUsage[picked.cuisine] =
              (cuisineUsage[picked.cuisine] ?? 0) + 1;
          lastMainCuisine = picked.cuisine;
        }
      }

      if (dayPrimaryProtein != null) {
        recentDayMainProteins.add(dayPrimaryProtein);
      }

      // 2. Optimizator zilnic: calorii în ±5% ȘI proteine în [90%, 110%]!
      if (daySlotIndices.isNotEmpty) {
        _optimizeDayToTargets(
          results: results,
          daySlotIndices: daySlotIndices,
          lockedOnDay: lockedOnDay,
          recipeById: recipeById,
          eligible: workingPool,
          usedRecipeIds: usedRecipeIds,
          classifications: classifications,
          weekNonStapleCounts: weekNonStapleCounts,
          dailyTargets: dailyTargets,
          allowMoreSalads: !dislikesSalads && saladsUsedThisWeek < 1,
          blockedStreakProtein: blockedStreakProtein,
          budgetMode: budgetMode,
        );
      }
    }

    // Sincronizează final `servingsScale` pentru toate resturile (inclusiv cele generate ulterior)
    for (var i = 0; i < results.length; i++) {
      final srcIdx = results[i].sourceSlotIndex;
      if (srcIdx != null && srcIdx >= 0 && srcIdx < results.length) {
        results[i] = results[i].copyWith(
          recipe: results[srcIdx].recipe,
          servingsScale: results[srcIdx].servingsScale,
        );
      }
    }

    // Re-verifică zilele care au avut resturi actualizate
    for (var dayIdx = 0; dayIdx < days.length; dayIdx++) {
      final day = days[dayIdx];
      final dayIndices = <int>[];
      for (var i = 0; i < results.length; i++) {
        if (isSameDay(results[i].date, day)) dayIndices.add(i);
      }
      final lockedOnDay =
          lockedMeals.where((l) => isSameDay(l.date, day)).toList();
      if (dayIndices.isEmpty) continue;
      final anyAdjustable = dayIndices.any((idx) => !results[idx].isLeftover);
      if (anyAdjustable) {
        _optimizeDayToTargets(
          results: results,
          daySlotIndices: dayIndices,
          lockedOnDay: lockedOnDay,
          recipeById: recipeById,
          eligible: workingPool,
          usedRecipeIds: usedRecipeIds,
          classifications: classifications,
          weekNonStapleCounts: weekNonStapleCounts,
          dailyTargets: dailyTargets,
          allowMoreSalads: !dislikesSalads && saladsUsedThisWeek < 1,
          blockedStreakProtein: null,
          budgetMode: budgetMode,
        );
      }
    }

    return results;
  }

  static void _wireMealPrepChain({
    required List<DateTime> days,
    required String mealType,
    required int sourceDayIdx,
    required List<int> targetDayIndices,
    required Set<String> lockedKeys,
    required Map<String, String> leftoverTargets,
  }) {
    final srcKey = _slotKey(days[sourceDayIdx], mealType);
    if (lockedKeys.contains(srcKey)) return;
    for (final dIdx in targetDayIndices) {
      if (dIdx < 0 || dIdx >= days.length) continue;
      final tKey = _slotKey(days[dIdx], mealType);
      if (!lockedKeys.contains(tKey) && !leftoverTargets.containsKey(tKey)) {
        leftoverTargets[tKey] = srcKey;
      }
    }
  }

  /// Ajustează sloturile unei zile astfel încât:
  /// - Kcal zilnice să fie în ±5% (`[0.95, 1.05] * targetKcal`)
  /// - Proteinele zilnice să fie în `[90%, 110%]` din țintă (NU depășesc +10%!).
  static void _optimizeDayToTargets({
    required List<GeneratedSlot> results,
    required List<int> daySlotIndices,
    required List<PlannedMeal> lockedOnDay,
    required Map<String, Recipe> recipeById,
    required List<Recipe> eligible,
    required Set<String> usedRecipeIds,
    required Map<String, RecipeClassification> classifications,
    required Map<String, int> weekNonStapleCounts,
    required NutritionTargets dailyTargets,
    required bool allowMoreSalads,
    required String? blockedStreakProtein,
    required bool budgetMode,
  }) {
    var lockedKcal = 0.0;
    var lockedProt = 0.0;
    for (final l in lockedOnDay) {
      if (l.recipeId == null) continue;
      final r = recipeById[l.recipeId];
      if (r == null) continue;
      lockedKcal += r.kcalPerServing * l.servingsScale;
      lockedProt += r.proteinPerServing * l.servingsScale;
    }

    double dayKcal() {
      var sum = lockedKcal;
      for (final idx in daySlotIndices) {
        sum += results[idx].recipe.kcalPerServing * results[idx].servingsScale;
      }
      return sum;
    }

    double dayProt() {
      var sum = lockedProt;
      for (final idx in daySlotIndices) {
        sum +=
            results[idx].recipe.proteinPerServing * results[idx].servingsScale;
      }
      return sum;
    }

    final targetKcal = dailyTargets.targetKcal.toDouble();
    final minProtein = dailyTargets.proteinGrams * minProteinRatio;
    final maxProtein = dailyTargets.proteinGrams * maxProteinOverRatio;

    bool isSwappable(int idx) {
      if (results[idx].isLeftover) return false;
      final isSource = results.any((o) => o.sourceSlotIndex == idx);
      return !isSource;
    }

    // A1) Dacă densitatea proteică proiectată la targetKcal e prea MICĂ (< 90% proteine),
    // înlocuim până la 2 sloturi cu rețete mai bogate în proteine (fără să sară peste +10%!).
    for (var attempt = 0; attempt < 2; attempt++) {
      final curKcal = dayKcal();
      final curProt = dayProt();
      final projectedProt =
          curKcal > 0 ? curProt * (targetKcal / curKcal) : curProt;
      if (projectedProt >= minProtein) break;

      int? weakestIdx;
      var weakestDensity = double.infinity;
      for (final idx in daySlotIndices) {
        if (!isSwappable(idx)) continue;
        final d = results[idx].recipe.proteinPer100Kcal;
        if (d < weakestDensity) {
          weakestDensity = d;
          weakestIdx = idx;
        }
      }
      if (weakestIdx == null) break;

      final weakSlot = results[weakestIdx];
      final betterCandidates = eligible.where((r) {
        if (usedRecipeIds.contains(r.id)) return false;
        if (!r.mealTypes.contains(weakSlot.mealType)) return false;
        if (!allowMoreSalads && classifications[r.id]?.isSalad == true) {
          return false;
        }
        if (blockedStreakProtein != null &&
            (weakSlot.mealType == 'pranz' || weakSlot.mealType == 'cina') &&
            r.proteinSource == blockedStreakProtein) {
          return false;
        }
        if (budgetMode && r.proteinSource == 'vita') return false;
        return r.proteinPer100Kcal > weakestDensity + 1.0;
      }).toList()
        ..sort((a, b) {
          // Preferă rețeta care ne aduce aproape de țintă fără să depășească +10% și care e ieftină
          final projA = _projectedProtAfterSwap(
            curKcal,
            curProt,
            weakSlot.recipe,
            a,
            targetKcal,
          );
          final projB = _projectedProtAfterSwap(
            curKcal,
            curProt,
            weakSlot.recipe,
            b,
            targetKcal,
          );
          final aInBand = projA >= minProtein && projA <= maxProtein;
          final bInBand = projB >= minProtein && projB <= maxProtein;
          if (aInBand != bInBand) return aInBand ? -1 : 1;
          final distA = (projA - dailyTargets.proteinGrams).abs();
          final distB = (projB - dailyTargets.proteinGrams).abs();
          if (budgetMode) {
            final costA = classifications[a.id]?.costPerServing ?? 10.0;
            final costB = classifications[b.id]?.costPerServing ?? 10.0;
            return (distA + costA * 2.5).compareTo(distB + costB * 2.5);
          }
          return distA.compareTo(distB);
        });

      if (betterCandidates.isEmpty) break;
      final replacement = betterCandidates.first;
      usedRecipeIds.remove(weakSlot.recipe.id);
      usedRecipeIds.add(replacement.id);
      results[weakestIdx] = weakSlot.copyWith(recipe: replacement);
    }

    // A2) Dacă densitatea proteică proiectată la targetKcal e prea MARE (> 110% proteine),
    // înlocuim cel mai proteic slot ajustabil cu o variantă bogată în carbohidrați/grăsimi ieftine!
    for (var attempt = 0; attempt < 3; attempt++) {
      final curKcal = dayKcal();
      final curProt = dayProt();
      final projectedProt =
          curKcal > 0 ? curProt * (targetKcal / curKcal) : curProt;
      if (projectedProt <= maxProtein) break;

      int? heaviestIdx;
      var heaviestDensity = -1.0;
      for (final idx in daySlotIndices) {
        if (!isSwappable(idx)) continue;
        final d = results[idx].recipe.proteinPer100Kcal;
        if (d > heaviestDensity) {
          heaviestDensity = d;
          heaviestIdx = idx;
        }
      }
      if (heaviestIdx == null) break;

      final heavySlot = results[heaviestIdx];
      final lighterCandidates = eligible.where((r) {
        if (usedRecipeIds.contains(r.id)) return false;
        if (!r.mealTypes.contains(heavySlot.mealType)) return false;
        if (!allowMoreSalads && classifications[r.id]?.isSalad == true) {
          return false;
        }
        return r.proteinPer100Kcal < heaviestDensity - 0.8;
      }).toList()
        ..sort((a, b) {
          final projA = _projectedProtAfterSwap(
            curKcal,
            curProt,
            heavySlot.recipe,
            a,
            targetKcal,
          );
          final projB = _projectedProtAfterSwap(
            curKcal,
            curProt,
            heavySlot.recipe,
            b,
            targetKcal,
          );
          final aInBand = projA >= minProtein && projA <= maxProtein;
          final bInBand = projB >= minProtein && projB <= maxProtein;
          if (aInBand != bInBand) return aInBand ? -1 : 1;
          final aUnderMax = projA <= maxProtein;
          final bUnderMax = projB <= maxProtein;
          if (aUnderMax != bUnderMax) return aUnderMax ? -1 : 1;

          final clsA = classifications[a.id];
          final clsB = classifications[b.id];
          final scoreA = (projA - dailyTargets.proteinGrams).abs() +
              (budgetMode ? (clsA?.costPerServing ?? 8.0) * 2.0 : 0.0) -
              ((clsA?.hasCheapCarbOrFat ?? false) ? 5.0 : 0.0) -
              _sharedNonStapleCount(clsA, weekNonStapleCounts) * 2.0;
          final scoreB = (projB - dailyTargets.proteinGrams).abs() +
              (budgetMode ? (clsB?.costPerServing ?? 8.0) * 2.0 : 0.0) -
              ((clsB?.hasCheapCarbOrFat ?? false) ? 5.0 : 0.0) -
              _sharedNonStapleCount(clsB, weekNonStapleCounts) * 2.0;
          return scoreA.compareTo(scoreB);
        });

      if (lighterCandidates.isEmpty) break;
      final replacement = lighterCandidates.first;
      usedRecipeIds.remove(heavySlot.recipe.id);
      usedRecipeIds.add(replacement.id);
      results[heaviestIdx] = heavySlot.copyWith(recipe: replacement);
    }

    // B) Scalare fină a porțiilor per persoană (`servingsScale`)
    final adjustable =
        daySlotIndices.where((idx) => !results[idx].isLeftover).toList();
    if (adjustable.isEmpty) return;

    var curAdjKcal = 0.0;
    for (final idx in adjustable) {
      curAdjKcal += results[idx].recipe.kcalPerServing;
    }
    var fixedDayKcal = lockedKcal;
    for (final idx in daySlotIndices) {
      if (results[idx].isLeftover) {
        fixedDayKcal +=
            results[idx].recipe.kcalPerServing * results[idx].servingsScale;
      }
    }

    final neededAdjKcal = (targetKcal - fixedDayKcal).clamp(250.0, 5000.0);
    if (curAdjKcal <= 0) return;

    // 1) Scală uniformă inițială pentru targetKcal
    final baseRatio = (neededAdjKcal / curAdjKcal).clamp(0.50, 2.50);
    for (final idx in adjustable) {
      results[idx] = results[idx].copyWith(servingsScale: _roundScale(baseRatio));
    }

    // 2) Echilibrare proteică (păstrând caloriile constante):
    //    - dacă dayProt() < minProtein: urcăm cel mai proteic, coborâm cel mai carb/grăsimi
    //    - dacă dayProt() > maxProtein: coborâm cel mai proteic, urcăm cel mai carb/grăsimi!
    if (adjustable.length >= 2) {
      final byDensity = adjustable.toList()
        ..sort(
          (a, b) => results[b]
              .recipe
              .proteinPer100Kcal
              .compareTo(results[a].recipe.proteinPer100Kcal),
        );
      final hiIdx = byDensity.first;
      final loIdx = byDensity.last;

      if (dayProt() < minProtein) {
        for (var step = 0; step < 16 && dayProt() < minProtein; step++) {
          final hi = results[hiIdx];
          final lo = results[loIdx];
          if (hi.servingsScale >= 2.45 || lo.servingsScale <= 0.50) break;

          final nextHiScale =
              _roundScale((hi.servingsScale + 0.10).clamp(0.50, 2.50));
          final addedKcal =
              (nextHiScale - hi.servingsScale) * hi.recipe.kcalPerServing;
          final loDelta = lo.recipe.kcalPerServing > 0
              ? addedKcal / lo.recipe.kcalPerServing
              : 0.0;
          final nextLoScale =
              _roundScale((lo.servingsScale - loDelta).clamp(0.50, 2.50));

          final prevHi = hi.servingsScale;
          final prevLo = lo.servingsScale;
          results[hiIdx] = hi.copyWith(servingsScale: nextHiScale);
          results[loIdx] = lo.copyWith(servingsScale: nextLoScale);
          if (dayProt() > maxProtein) {
            // Nu depășim plafonul de +10%!
            results[hiIdx] = hi.copyWith(servingsScale: prevHi);
            results[loIdx] = lo.copyWith(servingsScale: prevLo);
            break;
          }
        }
      } else if (dayProt() > maxProtein) {
        // Coborâm slotul cu cea mai mare densitate proteică și urcăm slotul carb/grăsimi!
        for (var step = 0; step < 20 && dayProt() > maxProtein; step++) {
          // Încercăm perechi (high -> low) de la cel mai proteic la cel mai puțin proteic
          var moved = false;
          for (final hIdx in byDensity) {
            for (final lIdx in byDensity.reversed) {
              if (hIdx == lIdx) continue;
              final hi = results[hIdx];
              final lo = results[lIdx];
              if (hi.recipe.proteinPer100Kcal <=
                  lo.recipe.proteinPer100Kcal + 0.5) {
                continue;
              }
              if (hi.servingsScale <= 0.55 || lo.servingsScale >= 2.45) {
                continue;
              }
              final nextHiScale =
                  _roundScale((hi.servingsScale - 0.10).clamp(0.50, 2.50));
              final freedKcal =
                  (hi.servingsScale - nextHiScale) * hi.recipe.kcalPerServing;
              final loDelta = lo.recipe.kcalPerServing > 0
                  ? freedKcal / lo.recipe.kcalPerServing
                  : 0.0;
              final nextLoScale =
                  _roundScale((lo.servingsScale + loDelta).clamp(0.50, 2.50));

              results[hIdx] = hi.copyWith(servingsScale: nextHiScale);
              results[lIdx] = lo.copyWith(servingsScale: nextLoScale);
              moved = true;
              break;
            }
            if (moved) break;
          }
          if (!moved) break;
        }
      }
    }

    // 3) Corecție finală pe calorii în ±5% fără să depășim maxProtein!
    final lowBound = targetKcal * 0.95;
    final highBound = targetKcal * 1.05;
    final curK = dayKcal();
    if (curK < lowBound || curK > highBound) {
      final needMoreKcal = curK < lowBound;
      final sorted = adjustable.toList()
        ..sort((a, b) {
          // Dacă avem nevoie de calorii și suntem aproape de maxProtein, adăugăm la cel mai puțini proteic!
          final preferLowProt =
              (needMoreKcal && dayProt() >= dailyTargets.proteinGrams * 0.98) ||
                  (!needMoreKcal && dayProt() <= minProtein * 1.03);
          return preferLowProt
              ? results[a]
                  .recipe
                  .proteinPer100Kcal
                  .compareTo(results[b].recipe.proteinPer100Kcal)
              : results[b]
                  .recipe
                  .proteinPer100Kcal
                  .compareTo(results[a].recipe.proteinPer100Kcal);
        });
      for (final idx in sorted) {
        final s = results[idx];
        if (s.recipe.kcalPerServing <= 0) continue;
        final diffKcal = targetKcal - dayKcal();
        final deltaScale = diffKcal / s.recipe.kcalPerServing;
        var nextScale =
            _roundScale((s.servingsScale + deltaScale).clamp(0.50, 2.50));
        // Nu lăsa corecția de calorii să împingă proteinele peste +10%
        if (deltaScale > 0 && s.recipe.proteinPerServing > 0) {
          final allowedExtraProt = (maxProtein - dayProt()).clamp(0.0, 999.0);
          final maxDeltaForProt = allowedExtraProt / s.recipe.proteinPerServing;
          if (nextScale - s.servingsScale > maxDeltaForProt) {
            nextScale = _roundScale(
              (s.servingsScale + maxDeltaForProt).clamp(0.50, 2.50),
            );
          }
        }
        results[idx] = s.copyWith(servingsScale: nextScale);
        final check = dayKcal();
        if (check >= lowBound && check <= highBound) break;
      }
    }

    // 4) Dacă proteinele tot depășesc +10% (ex. zi cu resturi foarte proteice), micșorăm ușor cel mai proteic slot
    if (dayProt() > maxProtein) {
      final sortedByProt = adjustable.toList()
        ..sort(
          (a, b) => results[b]
              .recipe
              .proteinPerServing
              .compareTo(results[a].recipe.proteinPerServing),
        );
      for (final idx in sortedByProt) {
        final s = results[idx];
        if (s.recipe.proteinPerServing <= 0) continue;
        final excessProt = dayProt() - maxProtein;
        if (excessProt <= 0) break;
        final reduceScale = (excessProt / s.recipe.proteinPerServing) + 0.05;
        final nextScale =
            _roundScale((s.servingsScale - reduceScale).clamp(0.50, 2.50));
        results[idx] = s.copyWith(servingsScale: nextScale);
      }
    }

    // 5) Sincronizează `servingsScale` pentru eventualele resturi care au sursa în această zi
    for (var i = 0; i < results.length; i++) {
      final srcIdx = results[i].sourceSlotIndex;
      if (srcIdx != null && daySlotIndices.contains(srcIdx)) {
        results[i] =
            results[i].copyWith(servingsScale: results[srcIdx].servingsScale);
      }
    }
  }

  /// Înlocuiește iterativ cele mai scumpe rețete (neblocate) cu alternative mai ieftine
  /// cu macro similare și suprapunere mare de ingrediente, verificând costul pe pachete întregi!
  static List<GeneratedSlot> _iterativeCostReduction({
    required DateTime weekStart,
    required List<GeneratedSlot> initialSlots,
    required List<PlannedMeal> lockedMeals,
    required Map<String, Recipe> recipeById,
    required List<Recipe> eligible,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required Map<String, RecipeClassification> classifications,
    required List<PantryItem> pantryItems,
    required UserPreferencesTableData prefs,
    required NutritionTargets dailyTargets,
    required double? budget,
  }) {
    final slots = List<GeneratedSlot>.from(initialSlots);
    var currentEval = _evaluatePlanCost(
      weekStart: weekStart,
      slots: slots,
      lockedMeals: lockedMeals,
      recipeById: recipeById,
      ingredientsByRecipe: ingredientsByRecipe,
      pantryItems: pantryItems,
    );

    final dislikesSalads = prefs.dislikedCategories.contains('salate');
    final days = daysOfWeek(weekStart);

    for (var iter = 0; iter < 14; iter++) {
      if (budget != null &&
          currentEval.cost <= budget &&
          currentEval.uniqueNonStaple <= 25) {
        break;
      }

      // Găsește sloturile sursă (ne-resturi) sortate descrescător după cost/porție & ingrediente unice
      final nonStapleFreq = <String, int>{};
      for (final s in slots) {
        if (s.isLeftover) continue;
        final cls = classifications[s.recipe.id];
        if (cls == null) continue;
        for (final ing in cls.nonStapleIngredients) {
          nonStapleFreq[ing] = (nonStapleFreq[ing] ?? 0) + 1;
        }
      }

      final sourceIndices = <int>[];
      for (var i = 0; i < slots.length; i++) {
        if (!slots[i].isLeftover) sourceIndices.add(i);
      }

      sourceIndices.sort((a, b) {
        final clsA = classifications[slots[a].recipe.id];
        final clsB = classifications[slots[b].recipe.id];
        final uniqueA = (clsA?.nonStapleIngredients ?? const <String>{})
            .where((ing) => (nonStapleFreq[ing] ?? 0) == 1)
            .length;
        final uniqueB = (clsB?.nonStapleIngredients ?? const <String>{})
            .where((ing) => (nonStapleFreq[ing] ?? 0) == 1)
            .length;
        final scoreA = (clsA?.costPerServing ?? 0) * slots[a].servings +
            uniqueA * 6.0 +
            ((clsA?.hasExpensiveIngredient ?? false) ? 25.0 : 0.0);
        final scoreB = (clsB?.costPerServing ?? 0) * slots[b].servings +
            uniqueB * 6.0 +
            ((clsB?.hasExpensiveIngredient ?? false) ? 25.0 : 0.0);
        return scoreB.compareTo(scoreA);
      });

      var improved = false;
      final usedIds = slots.map((s) => s.recipe.id).toSet();

      for (final targetIdx in sourceIndices.take(6)) {
        final targetSlot = slots[targetIdx];
        final targetCls = classifications[targetSlot.recipe.id];
        final curCost = targetCls?.costPerServing ?? 10.0;

        // Caută top 6 alternative mai ieftine cu același mealType și suprapunere mare de ingrediente
        // (fără să repete o rețetă deja folosită în alt slot sursă din săptămână!)
        final alternatives = eligible.where((r) {
          if (r.id == targetSlot.recipe.id) return false;
          if (usedIds.contains(r.id)) return false;
          if (!r.mealTypes.contains(targetSlot.mealType)) return false;
          if (dislikesSalads && classifications[r.id]?.isSalad == true) {
            return false;
          }
          if (r.proteinSource == 'vita') return false;
          final c = classifications[r.id];
          if (c == null) return false;
          if (c.hasExpensiveIngredient) return false;
          return c.costPerServing <= curCost + 1.5;
        }).toList()
          ..sort((a, b) {
            final ca = classifications[a.id]!;
            final cb = classifications[b.id]!;
            final newIngA = ca.nonStapleIngredients
                .where((n) => (nonStapleFreq[n] ?? 0) == 0)
                .length;
            final newIngB = cb.nonStapleIngredients
                .where((n) => (nonStapleFreq[n] ?? 0) == 0)
                .length;
            final protDiffA =
                (a.proteinPerServing - targetSlot.recipe.proteinPerServing)
                    .abs();
            final protDiffB =
                (b.proteinPerServing - targetSlot.recipe.proteinPerServing)
                    .abs();
            // Favorizăm puternic cost mic + zero ingrediente noi + macro apropiate
            final sA = ca.costPerServing * 4.0 + newIngA * 5.0 + protDiffA * 0.25;
            final sB = cb.costPerServing * 4.0 + newIngB * 5.0 + protDiffB * 0.25;
            return sA.compareTo(sB);
          });

        for (final alt in alternatives.take(5)) {
          final trial = List<GeneratedSlot>.from(slots);
          trial[targetIdx] = targetSlot.copyWith(recipe: alt);
          // Actualizează și resturile care depind de acest slot sursă
          for (var i = 0; i < trial.length; i++) {
            if (trial[i].sourceSlotIndex == targetIdx) {
              trial[i] = trial[i].copyWith(recipe: alt);
            }
          }

          // Re-optimizează zilele afectate (păstrând ±5% kcal și ≤ +10% proteine!)
          final affectedDays = <DateTime>{dateOnly(targetSlot.date)};
          for (final s in trial) {
            if (s.sourceSlotIndex == targetIdx) {
              affectedDays.add(dateOnly(s.date));
            }
          }
          final trialUsed = Set<String>.from(usedIds)..add(alt.id);
          for (final day in days) {
            if (!affectedDays.any((d) => isSameDay(d, day))) continue;
            final dayIndices = <int>[];
            for (var i = 0; i < trial.length; i++) {
              if (isSameDay(trial[i].date, day)) dayIndices.add(i);
            }
            if (dayIndices.isEmpty) continue;
            final lockedOnDay =
                lockedMeals.where((l) => isSameDay(l.date, day)).toList();
            _optimizeDayToTargets(
              results: trial,
              daySlotIndices: dayIndices,
              lockedOnDay: lockedOnDay,
              recipeById: recipeById,
              eligible: eligible,
              usedRecipeIds: trialUsed,
              classifications: classifications,
              weekNonStapleCounts: nonStapleFreq,
              dailyTargets: dailyTargets,
              allowMoreSalads: !dislikesSalads,
              blockedStreakProtein: null,
              budgetMode: true,
            );
          }

          // Verifică să nu fi stricat țintele zilnice de proteine/calorii
          if (!_daysRespectTargets(
            trial,
            days,
            lockedMeals,
            recipeById,
            dailyTargets,
          )) {
            continue;
          }

          final trialEval = _evaluatePlanCost(
            weekStart: weekStart,
            slots: trial,
            lockedMeals: lockedMeals,
            recipeById: recipeById,
            ingredientsByRecipe: ingredientsByRecipe,
            pantryItems: pantryItems,
          );

          if (trialEval.cost < currentEval.cost - 0.5 ||
              (trialEval.cost <= currentEval.cost + 0.2 &&
                  trialEval.uniqueNonStaple < currentEval.uniqueNonStaple)) {
            slots
              ..clear()
              ..addAll(trial);
            currentEval = trialEval;
            improved = true;
            break;
          }
        }
        if (improved) break;
      }

      if (!improved) break;
    }

    return slots;
  }

  static bool _daysRespectTargets(
    List<GeneratedSlot> slots,
    List<DateTime> days,
    List<PlannedMeal> lockedMeals,
    Map<String, Recipe> recipeById,
    NutritionTargets targets,
  ) {
    final minKcal = targets.targetKcal * 0.93;
    final maxKcal = targets.targetKcal * 1.07;
    final minProt = targets.proteinGrams * 0.88;
    final maxProt = targets.proteinGrams * maxProteinOverRatio;

    for (final day in days) {
      var kcal = 0.0;
      var prot = 0.0;
      var count = 0;
      for (final s in slots) {
        if (!isSameDay(s.date, day)) continue;
        kcal += s.recipe.kcalPerServing * s.servingsScale;
        prot += s.recipe.proteinPerServing * s.servingsScale;
        count++;
      }
      for (final l in lockedMeals) {
        if (!isSameDay(l.date, day) || l.recipeId == null) continue;
        final r = recipeById[l.recipeId];
        if (r == null) continue;
        kcal += r.kcalPerServing * l.servingsScale;
        prot += r.proteinPerServing * l.servingsScale;
        count++;
      }
      if (count == 0) continue;
      if (kcal < minKcal || kcal > maxKcal) return false;
      if (prot < minProt || prot > maxProt) return false;
    }
    return true;
  }

  static ({
    double cost,
    int uniqueNonStaple,
    List<AggregatedShoppingEntry> entries,
  }) _evaluatePlanCost({
    required DateTime weekStart,
    required List<GeneratedSlot> slots,
    required List<PlannedMeal> lockedMeals,
    required Map<String, Recipe> recipeById,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required List<PantryItem> pantryItems,
  }) {
    final fakeMeals = <PlannedMealWithRecipe>[];
    var seq = 0;
    for (final s in slots) {
      fakeMeals.add(
        PlannedMealWithRecipe(
          meal: PlannedMeal(
            id: 'sim_${seq++}',
            mealPlanId: 'sim',
            date: s.date,
            mealType: s.mealType,
            recipeId: s.recipe.id,
            customTitle: null,
            servings: s.servings,
            isLocked: false,
            isCooked: false,
            isLeftover: s.isLeftover,
            sourcePlannedMealId: null,
            sortOrder: 0,
            servingsScale: s.servingsScale,
          ),
          recipe: s.recipe,
        ),
      );
    }
    for (final l in lockedMeals) {
      fakeMeals.add(
        PlannedMealWithRecipe(
          meal: l,
          recipe: l.recipeId != null ? recipeById[l.recipeId] : null,
        ),
      );
    }

    final entries = ShoppingListGenerator.generate(
      meals: fakeMeals,
      ingredientsByRecipe: ingredientsByRecipe,
      pantryItems: pantryItems,
    );
    final cost = ShoppingListGenerator.computeMainListCost(entries);
    final uniqueNonStaple = entries.where((e) => !e.isPantryStaple).length;
    return (cost: cost, uniqueNonStaple: uniqueNonStaple, entries: entries);
  }

  static List<Recipe> suggestSwapAlternatives({
    required String mealType,
    required String? currentRecipeId,
    required Set<String> usedWeekRecipeIds,
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
    int limit = 14,
  }) {
    final classifications = <String, RecipeClassification>{
      for (final r in allRecipes)
        r.id: RecipeGymClassifier.classify(
          r,
          ingredientsByRecipe[r.id] ?? const [],
        ),
    };
    final eligible = filterEligibleRecipes(
      allRecipes: allRecipes,
      ingredientsByRecipe: ingredientsByRecipe,
      prefs: prefs,
      classifications: classifications,
    );

    final weekIngredients = <String, int>{};
    for (final rid in usedWeekRecipeIds) {
      if (rid == currentRecipeId) continue;
      final cls = classifications[rid];
      if (cls == null) continue;
      for (final ing in cls.nonStapleIngredients) {
        weekIngredients[ing] = (weekIngredients[ing] ?? 0) + 1;
      }
    }

    final matchingMeal = eligible
        .where(
          (r) =>
              r.id != currentRecipeId &&
              !usedWeekRecipeIds.contains(r.id) &&
              r.mealTypes.contains(mealType),
        )
        .toList();

    final pool = matchingMeal.isNotEmpty
        ? matchingMeal
        : eligible
            .where((r) =>
                r.id != currentRecipeId && !usedWeekRecipeIds.contains(r.id))
            .toList();

    pool.sort((a, b) {
      final sa = _scoreSwapCandidate(
        a,
        weekIngredients,
        classifications[a.id],
        prefs,
      );
      final sb = _scoreSwapCandidate(
        b,
        weekIngredients,
        classifications[b.id],
        prefs,
      );
      return sb.compareTo(sa);
    });

    return pool.take(limit).toList();
  }

  /// Filtrează rețetele eligibile respectând dietele, stilul alimentar, alergenii,
  /// ingredientele excluse, rețetele blocate și lista „Nu vreau” (salate, humus etc.).
  static List<Recipe> filterEligibleRecipes({
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
    Map<String, RecipeClassification>? classifications,
  }) {
    final requiredDiets =
        prefs.diets.where((d) => d != DietType.omnivor.key).toSet();
    final eatingStyle = EatingStyle.fromKey(prefs.eatingStyle);
    if (eatingStyle == EatingStyle.vegetarian) {
      requiredDiets.add(DietType.vegetarian.key);
    } else if (eatingStyle == EatingStyle.vegan) {
      requiredDiets.add(DietType.vegan.key);
    } else if (eatingStyle == EatingStyle.pescatarian) {
      requiredDiets.add(DietType.pescatarian.key);
    }

    final excludedAllergens = prefs.excludedAllergens.toSet();
    final excludedIngs = prefs.excludedIngredients
        .map(normalizeRo)
        .where((s) => s.isNotEmpty)
        .toSet();
    final dislikedCats = prefs.dislikedCategories.toSet();

    bool passesBase(Recipe r) {
      if (r.isBlocked) return false;
      for (final d in requiredDiets) {
        if (!r.dietTags.contains(d)) return false;
      }
      final ings = ingredientsByRecipe[r.id] ?? const [];
      for (final item in ings) {
        for (final allergen in item.ingredient.allergenTags) {
          if (excludedAllergens.contains(allergen)) return false;
        }
        final normName = item.ingredient.normalizedName;
        final normDisp = normalizeRo(item.recipeIngredient.displayName);
        for (final excl in excludedIngs) {
          if (normName.contains(excl) || normDisp.contains(excl)) return false;
        }
      }
      return true;
    }

    final basePool = allRecipes.where(passesBase).toList();
    if (dislikedCats.isEmpty) return basePool;

    final strictPool = basePool.where((r) {
      final cls = classifications?[r.id] ??
          RecipeGymClassifier.classify(r, ingredientsByRecipe[r.id] ?? const []);
      for (final d in dislikedCats) {
        if (cls.dislikedTags.contains(d)) return false;
        if (normalizeRo(r.title).contains(normalizeRo(d))) return false;
      }
      return true;
    }).toList();

    return strictPool.length >= 7 ? strictPool : basePool;
  }

  static Recipe? _pickBestRecipe({
    required String mealType,
    required MealSlotMacroTarget? mealTarget,
    required double desiredProteinDensity,
    required double dailyTargetProtein,
    required double dayProtSoFar,
    required List<Recipe> eligible,
    required Set<String> usedRecipeIds,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required Map<String, RecipeClassification> classifications,
    required Map<String, int> weekNonStapleCounts,
    required Map<String, int> weekStapleCounts,
    required Map<String, int> proteinUsage,
    required Map<String, int> cuisineUsage,
    required String? lastMainProtein,
    required String? blockedStreakProtein,
    required String? lastMainCuisine,
    required int remainingDayMinutes,
    required UserPreferencesTableData prefs,
    required bool allowSalad,
    required bool preferBatchFriendly,
    required bool budgetMode,
    required Random rng,
  }) {
    var candidates = eligible.where((r) {
      if (usedRecipeIds.contains(r.id)) return false;
      if (!r.mealTypes.contains(mealType)) return false;
      if (!allowSalad && classifications[r.id]?.isSalad == true) return false;
      return true;
    }).toList();

    if (candidates.isEmpty) {
      candidates = eligible
          .where(
            (r) =>
                !usedRecipeIds.contains(r.id) &&
                (allowSalad || classifications[r.id]?.isSalad != true),
          )
          .toList();
    }
    if (candidates.isEmpty) return null;

    final isMainMeal = mealType == 'pranz' || mealType == 'cina';
    if (isMainMeal && blockedStreakProtein != null) {
      final nonStreak = candidates
          .where((r) => r.proteinSource != blockedStreakProtein)
          .toList();
      if (nonStreak.isNotEmpty) {
        candidates = nonStreak;
      }
    }

    final withinTime =
        candidates.where((r) => r.totalMinutes <= remainingDayMinutes).toList();
    if (withinTime.isNotEmpty) {
      candidates = withinTime;
    }

    final eatingStyle = EatingStyle.fromKey(prefs.eatingStyle);
    final isGymOmnivor = eatingStyle == EatingStyle.omnivorGym;
    final preferredGroups = prefs.preferredFoodGroups.toSet();
    final dislikedCats = prefs.dislikedCategories.toSet();
    final boostedTags = prefs.boostedTags.toSet();
    final penalizedTags = prefs.penalizedTags.toSet();

    final favCuisines = prefs.favoriteCuisines.toSet();
    final dislikedCuisines = prefs.dislikedCuisines.toSet();
    final favIngs = prefs.favoriteIngredients.map(normalizeRo).toSet();
    final dislikedIngs = prefs.dislikedIngredients.map(normalizeRo).toSet();

    final uniqueNonStaplesSoFar = weekNonStapleCounts.length;
    final budgetPerPerson = (prefs.weeklyBudgetRon != null && prefs.householdSize > 0)
        ? prefs.weeklyBudgetRon! / prefs.householdSize
        : null;
    final tightBudget =
        budgetMode || (budgetPerPerson != null && budgetPerPerson <= 300);

    final scored = <(Recipe, double)>[];
    for (final r in candidates) {
      var score = 50.0;
      final cls = classifications[r.id];

      // 1. Potrivire la densitatea proteică necesară (NU maximizare nelimitată!)
      //    Penalizează excesul de proteine > +10% față de țintă și încurajează carbo/grăsimi
      //    ieftine după ce proteinele zilei sunt aproape atinse.
      final density = r.proteinPer100Kcal;
      final densityDiff = (density - desiredProteinDensity).abs();
      score += (22.0 - min(densityDiff, 8.0) * 3.4);

      if (dayProtSoFar + r.proteinPerServing > dailyTargetProtein * maxProteinOverRatio) {
        score -= 22.0;
      }
      if (desiredProteinDensity < 5.5 && (cls?.hasCheapCarbOrFat ?? false)) {
        score += 10.0;
      }

      // 2. Surse de proteine & grupe preferate
      if (tightBudget) {
        if (r.fitnessTags.contains('gym_budget')) {
          score += 18.0;
        }
        // Implicit preferă pui, curcan, ouă, ton, brânză de vaci, iaurt grecesc;
        // vita doar dacă bugetul permite generos.
        if (_budgetFriendlyProteins.contains(r.proteinSource) ||
            (r.proteinSource == 'peste' &&
                normalizeRo(r.title).contains('ton'))) {
          score += 12.0;
        }
        if (r.proteinSource == 'vita') {
          score -= 36.0;
        }
        if (cls?.hasExpensiveIngredient == true) {
          score -= 26.0;
        }
        // Scor direct după costul pe porție
        final cost = cls?.costPerServing ?? 10.0;
        score += (14.0 - min(cost, 22.0)) * 2.2;
      } else if (isGymOmnivor && _gymProteinSources.contains(r.proteinSource)) {
        score += 10.0;
      }

      if (cls != null) {
        final matchedGroups = cls.foodGroups.intersection(preferredGroups).length;
        score += min(matchedGroups, 3) * 4.0;
        final hitDisliked = cls.dislikedTags.intersection(dislikedCats).length;
        score -= hitDisliked * 45.0;
      }

      // 3. Potrivire la ținta mesei
      if (mealTarget != null) {
        final kcalDiffRatio =
            (r.kcalPerServing - mealTarget.kcal).abs() / max(mealTarget.kcal, 200);
        score -= min(kcalDiffRatio, 1.0) * 10.0;
        if (mealTarget.isPostWorkout) {
          score += min(r.carbsPerServing, 70) * 0.18;
          if (r.fitnessTags.contains('post_antrenament')) score += 8.0;
        }
      }

      // 4. Reutilizare ingrediente (non-staple + condimente/conserve comune) & limită ~25 unice
      final ings = ingredientsByRecipe[r.id] ?? const [];
      var sharedNonStaple = 0;
      var newNonStaple = 0;
      var sharedStaple = 0;
      for (final item in ings) {
        final norm = item.ingredient.normalizedName;
        if (favIngs.any((f) => norm.contains(f))) score += 4.0;
        if (dislikedIngs.any((d) => norm.contains(d))) score -= 18.0;

        if (_stapleNormalizedIngredients.contains(norm) ||
            PackageRounder.isPantryStaple(
              item.ingredient.canonicalName,
              item.ingredient.defaultLidlAisle,
            )) {
          if ((weekStapleCounts[norm] ?? 0) > 0) sharedStaple++;
        } else {
          if ((weekNonStapleCounts[norm] ?? 0) > 0) {
            sharedNonStaple++;
          } else {
            newNonStaple++;
          }
        }
      }
      score += min(sharedNonStaple, 6) * (tightBudget ? 6.5 : 4.0);
      score += min(sharedStaple, 4) * 1.8;

      if (tightBudget) {
        score -= newNonStaple * (uniqueNonStaplesSoFar >= 18 ? 7.5 : 3.0);
      } else if (uniqueNonStaplesSoFar >= 22) {
        score -= newNonStaple * 4.5;
      }

      // 5. Varietate proteine & bucătării (mai blândă în mod buget strict ca să păstrăm ingrediente comune)
      if (isMainMeal) {
        if (lastMainProtein != null && r.proteinSource == lastMainProtein) {
          score -= tightBudget ? 4.0 : 9.0;
        }
        score -= (proteinUsage[r.proteinSource] ?? 0) * (tightBudget ? 1.5 : 3.0);
        if (lastMainCuisine != null && r.cuisine == lastMainCuisine) {
          score -= tightBudget ? 2.5 : 7.0;
        }
        score -= (cuisineUsage[r.cuisine] ?? 0) * (tightBudget ? 1.0 : 2.0);
      }

      // 6. Feedback utilizator
      final recipeFeatureTags = <String>{
        'protein:${r.proteinSource}',
        'cat:${r.imageCategory}',
        'cuisine:${r.cuisine}',
        ...r.fitnessTags,
      };
      for (final t in recipeFeatureTags) {
        if (boostedTags.contains(t)) score += 10.0;
        if (penalizedTags.contains(t)) score -= 24.0;
      }

      // 7. Preferințe & favorite
      if (favCuisines.contains(r.cuisine)) score += 4.0;
      if (dislikedCuisines.contains(r.cuisine)) score -= 18.0;
      if (r.isFavorite) score += 8.0;
      if (r.rating >= 4) score += 6.0;
      if (r.rating == 1 || r.rating == 2) score -= 12.0;

      // 8. Meal prep bonus
      if (preferBatchFriendly) {
        if (r.fitnessTags.contains('meal_prep') ||
            const {'stew', 'soup', 'baked', 'rice', 'pasta', 'bowl'}
                .contains(r.imageCategory)) {
          score += 12.0;
        }
      }

      // 9. Zgomot mic pentru varietate
      score += rng.nextDouble() * (tightBudget ? 3.0 : 5.5);
      scored.add((r, score));
    }

    scored.sort((a, b) => b.$2.compareTo(a.$2));
    final topN = min(tightBudget ? 2 : 3, scored.length);
    return scored[rng.nextInt(topN)].$1;
  }

  static double _scoreSwapCandidate(
    Recipe r,
    Map<String, int> weekIngredients,
    RecipeClassification? cls,
    UserPreferencesTableData prefs,
  ) {
    var score = 30.0;
    if (cls != null) {
      for (final norm in cls.nonStapleIngredients) {
        if ((weekIngredients[norm] ?? 0) > 0) {
          score += 4.5;
        }
      }
      if (cls.dislikedTags
          .intersection(prefs.dislikedCategories.toSet())
          .isNotEmpty) {
        score -= 40.0;
      }
      if (prefs.weeklyBudgetRon != null && prefs.weeklyBudgetRon! > 0) {
        score -= cls.costPerServing * 1.4;
      }
    }
    if (r.isFavorite) score += 6.0;
    score += r.rating * 1.5;
    if (prefs.favoriteCuisines.contains(r.cuisine)) score += 4.0;
    if (r.totalMinutes <= prefs.maxCookMinutesPerDay) score += 4.0;
    return score;
  }

  static double _projectedProtAfterSwap(
    double curKcal,
    double curProt,
    Recipe removed,
    Recipe added,
    double targetKcal,
  ) {
    final nextKcal = curKcal - removed.kcalPerServing + added.kcalPerServing;
    final nextProt =
        curProt - removed.proteinPerServing + added.proteinPerServing;
    return nextKcal > 0 ? nextProt * (targetKcal / nextKcal) : nextProt;
  }

  static int _sharedNonStapleCount(
    RecipeClassification? cls,
    Map<String, int> counts,
  ) {
    if (cls == null) return 0;
    var shared = 0;
    for (final n in cls.nonStapleIngredients) {
      if ((counts[n] ?? 0) > 0) shared++;
    }
    return shared;
  }

  static void _trackRecipeIngredients(
    RecipeClassification cls,
    Map<String, int> nonStapleCounts,
    Map<String, int> stapleCounts,
  ) {
    for (final n in cls.nonStapleIngredients) {
      nonStapleCounts[n] = (nonStapleCounts[n] ?? 0) + 1;
    }
    for (final s in cls.stapleIngredients) {
      stapleCounts[s] = (stapleCounts[s] ?? 0) + 1;
    }
  }

  static bool _isGymRecipe(Recipe r) {
    if (r.id.startsWith('gym_')) return true;
    final tags = r.fitnessTags;
    return tags.contains('gym_budget') ||
        tags.contains('high_protein') ||
        tags.contains('post_antrenament') ||
        tags.contains('bulk') ||
        tags.contains('cut');
  }

  static double _roundScale(double v) => (v * 20).round() / 20.0;
  static double _round2(double v) => (v * 100).round() / 100.0;

  static String _slotKey(DateTime date, String mealType) =>
      '${date.year}-${date.month}-${date.day}_$mealType';
}
