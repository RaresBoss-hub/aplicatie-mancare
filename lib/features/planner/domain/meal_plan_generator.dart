import 'dart:math';

import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/constants/fitness_constants.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';

const _stapleNormalizedIngredients = <String>{
  'sare',
  'piper negru',
  'ulei de masline',
  'ulei de floarea-soarelui',
  'zahar',
  'apa',
  'boia dulce',
  'oregano uscat',
  'cimbru uscat',
  'scortisoara',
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

  /// Scalare inteligentă per persoană (ex. 1.25×) pentru încadrare în ±5% kcal și ≥90% proteine.
  final double servingsScale;
  final bool isLeftover;
  final int? sourceSlotIndex;

  GeneratedSlot copyWith({
    Recipe? recipe,
    int? servings,
    double? servingsScale,
  }) {
    return GeneratedSlot(
      date: date,
      mealType: mealType,
      recipe: recipe ?? this.recipe,
      servings: servings ?? this.servings,
      servingsScale: servingsScale ?? this.servingsScale,
      isLeftover: isLeftover,
      sourceSlotIndex: sourceSlotIndex,
    );
  }
}

class PlanGenerationOptions {
  const PlanGenerationOptions({
    this.enableMealPrep = false,
    this.mealPrepExtraDays = 1,
    this.seed,
  });

  final bool enableMealPrep;
  final int mealPrepExtraDays;
  final int? seed;
}

class RecipeClassification {
  const RecipeClassification({
    required this.dislikedTags,
    required this.foodGroups,
    required this.isSalad,
  });

  final Set<String> dislikedTags;
  final Set<String> foodGroups;
  final bool isSalad;
}

/// Clasifică o rețetă în categorii („salate”, „humus”, „tofu”, „quinoa”, etc.)
/// și grupe preferate de sală („pui_curcan”, „vita”, „oua”, „lactate_proteice”, etc.).
class RecipeGymClassifier {
  static RecipeClassification classify(
    Recipe r,
    List<RecipeIngredientWithDetails> ings,
  ) {
    final normTitle = normalizeRo(r.title);
    final ingNames =
        ings.map((i) => i.ingredient.normalizedName).toSet();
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
    if (normTitle.contains('supa crema') || explicitGroups.contains('supe_crema')) {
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

    if (ingNames.any(
      (n) =>
          n.contains('orez') ||
          n.contains('paste') ||
          n.contains('spaghet') ||
          n.contains('cartof') ||
          n.contains('ovaz') ||
          n.contains('malai'),
    )) {
      groups.add('carbo_complecsi');
    }
    if (const {'stew', 'baked', 'rice', 'pasta', 'pan', 'bowl'}
        .contains(r.imageCategory)) {
      groups.add('gatite_consistente');
    }

    return RecipeClassification(
      dislikedTags: disliked,
      foodGroups: groups,
      isSalad: isSalad,
    );
  }
}

class MealPlanGenerator {
  static List<GeneratedSlot> generateWeek({
    required DateTime weekStart,
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
    List<PlannedMeal> lockedMeals = const [],
    PlanGenerationOptions options = const PlanGenerationOptions(),
  }) {
    final rng = Random(options.seed ?? DateTime.now().microsecondsSinceEpoch);
    final days = daysOfWeek(weekStart);

    final enabledMeals = prefs.enabledMealTypes.isEmpty
        ? ['mic_dejun', 'pranz', 'cina']
        : (prefs.enabledMealTypes.toList()
          ..sort(
            (a, b) => MealType.fromKey(a)
                .sortOrder
                .compareTo(MealType.fromKey(b).sortOrder),
          ));

    // Clasifică toate rețetele o singură dată
    final classifications = <String, RecipeClassification>{
      for (final r in allRecipes)
        r.id: RecipeGymClassifier.classify(
          r,
          ingredientsByRecipe[r.id] ?? const [],
        ),
    };

    // 1. Filtrare strictă (dietă/stil alimentație, alergeni, ingrediente excluse, rețete blocate, „Nu vreau”)
    final eligible = filterEligibleRecipes(
      allRecipes: allRecipes,
      ingredientsByRecipe: ingredientsByRecipe,
      prefs: prefs,
      classifications: classifications,
    );
    if (eligible.isEmpty) return const [];

    // Calculează țintele zilnice & distribuția pe mese
    final dailyTargets = NutritionCalculator.resolveEffectiveTargets(prefs);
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
    final weekIngredientCounts = <String, int>{};
    final recipeById = {for (final r in allRecipes) r.id: r};

    var saladsUsedThisWeek = 0;
    for (final locked in lockedMeals) {
      lockedKeys.add(_slotKey(locked.date, locked.mealType));
      if (locked.recipeId != null) {
        usedRecipeIds.add(locked.recipeId!);
        if (classifications[locked.recipeId!]?.isSalad == true) {
          saladsUsedThisWeek++;
        }
        _addRecipeIngredients(
          locked.recipeId!,
          ingredientsByRecipe,
          weekIngredientCounts,
        );
      }
    }

    final results = <GeneratedSlot>[];
    final proteinUsage = <String, int>{};
    final cuisineUsage = <String, int>{};
    final recentDayMainProteins = <String>[];
    String? lastMainCuisine;

    // Meal prep setup
    final mealPrepSourceIndices = <String, int>{};
    final leftoverTargets = <String, String>{};
    if (options.enableMealPrep && enabledMeals.contains('pranz')) {
      final monKey = _slotKey(days[0], 'pranz');
      if (!lockedKeys.contains(monKey)) {
        final extra = options.mealPrepExtraDays.clamp(1, 2);
        for (var d = 1; d <= extra; d++) {
          final targetKey = _slotKey(days[d], 'pranz');
          if (!lockedKeys.contains(targetKey)) {
            leftoverTargets[targetKey] = monKey;
          }
        }
      }
      final thuKey = _slotKey(days[3], 'pranz');
      final friKey = _slotKey(days[4], 'pranz');
      if (!lockedKeys.contains(thuKey) && !lockedKeys.contains(friKey)) {
        leftoverTargets[friKey] = thuKey;
      }
    }

    final leftoverCountBySource = <String, int>{};
    for (final srcKey in leftoverTargets.values) {
      leftoverCountBySource[srcKey] = (leftoverCountBySource[srcKey] ?? 0) + 1;
    }

    final maxDayMinutes =
        prefs.maxCookMinutesPerDay >= 120 ? 999 : prefs.maxCookMinutesPerDay;
    final dislikesSalads = prefs.dislikedCategories.contains('salate');

    for (var dayIdx = 0; dayIdx < days.length; dayIdx++) {
      final day = days[dayIdx];
      var dayCookMinutesUsed = 0;
      final daySlotIndices = <int>[];
      final lockedOnDay = <PlannedMeal>[];

      for (final locked in lockedMeals) {
        if (isSameDay(locked.date, day)) {
          lockedOnDay.add(locked);
          if (!locked.isLeftover && locked.recipeId != null) {
            dayCookMinutesUsed += recipeById[locked.recipeId]?.totalMinutes ?? 0;
          }
        }
      }

      // Determină sursa de proteine care a apărut deja 3 zile consecutiv (interzisă ziua 4!)
      String? blockedStreakProtein;
      if (recentDayMainProteins.length >= 3) {
        final last3 =
            recentDayMainProteins.sublist(recentDayMainProteins.length - 3);
        if (last3[0] == last3[1] && last3[1] == last3[2]) {
          blockedStreakProtein = last3[2];
        }
      }

      String? dayPrimaryProtein;

      for (final mealType in enabledMeals) {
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
          continue;
        }

        final isMealPrepSource = leftoverCountBySource.containsKey(key);
        final remainingDayMinutes =
            (maxDayMinutes - dayCookMinutesUsed).clamp(15, 999);
        final allowSaladHere = !dislikesSalads && saladsUsedThisWeek < 1;

        final picked = _pickBestRecipe(
          mealType: mealType,
          mealTarget: mealTargetByType[mealType],
          eligible: eligible,
          usedRecipeIds: usedRecipeIds,
          ingredientsByRecipe: ingredientsByRecipe,
          classifications: classifications,
          weekIngredientCounts: weekIngredientCounts,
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

        if (isMealPrepSource) {
          mealPrepSourceIndices[key] = newIndex;
        }

        usedRecipeIds.add(picked.id);
        if (classifications[picked.id]?.isSalad == true) {
          saladsUsedThisWeek++;
        }
        dayCookMinutesUsed += picked.totalMinutes;
        _addRecipeIngredients(
          picked.id,
          ingredientsByRecipe,
          weekIngredientCounts,
        );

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

      // 2. Optimizator zilnic de calorii (±5%) & proteine (≥90%) prin upgrade + scalare porții
      if (daySlotIndices.isNotEmpty) {
        _optimizeDayToTargets(
          results: results,
          daySlotIndices: daySlotIndices,
          lockedOnDay: lockedOnDay,
          recipeById: recipeById,
          eligible: eligible,
          usedRecipeIds: usedRecipeIds,
          classifications: classifications,
          dailyTargets: dailyTargets,
          allowMoreSalads: !dislikesSalads && saladsUsedThisWeek < 1,
          blockedStreakProtein: blockedStreakProtein,
        );
      }
    }

    return results;
  }

  /// Ajustează sloturile unei zile (înlocuire pentru proteine + scalare fină `servingsScale`)
  /// astfel încât ziua să se încadreze în ±5% kcal și ≥90% proteine.
  static void _optimizeDayToTargets({
    required List<GeneratedSlot> results,
    required List<int> daySlotIndices,
    required List<PlannedMeal> lockedOnDay,
    required Map<String, Recipe> recipeById,
    required List<Recipe> eligible,
    required Set<String> usedRecipeIds,
    required Map<String, RecipeClassification> classifications,
    required NutritionTargets dailyTargets,
    required bool allowMoreSalads,
    required String? blockedStreakProtein,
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
    final minProtein = dailyTargets.proteinGrams * 0.90;

    // A) Dacă densitatea proteică totală a zilei e prea mică ca să atingem 90% proteine
    // la caloriile țintă, înlocuim până la 2 sloturi (ne-resturi) cu rețete mai bogate în proteine.
    for (var attempt = 0; attempt < 2; attempt++) {
      final curKcal = dayKcal();
      final curProt = dayProt();
      final projectedProtAtTarget =
          curKcal > 0 ? curProt * (targetKcal / curKcal) : curProt;
      if (projectedProtAtTarget >= minProtein) break;

      // Găsește slotul ajustabil cu cea mai mică densitate proteică
      int? weakestIdx;
      var weakestDensity = double.infinity;
      for (final idx in daySlotIndices) {
        final s = results[idx];
        if (s.isLeftover) continue;
        // Nu înlocuim o sursă meal-prep deja legată
        final isSource = results.any((o) => o.sourceSlotIndex == idx);
        if (isSource) continue;
        final d = s.recipe.proteinPer100Kcal;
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
        return r.proteinPer100Kcal > weakestDensity + 1.0;
      }).toList()
        ..sort((a, b) => b.proteinPer100Kcal.compareTo(a.proteinPer100Kcal));

      if (betterCandidates.isEmpty) break;

      final replacement = betterCandidates.first;
      usedRecipeIds.remove(weakSlot.recipe.id);
      usedRecipeIds.add(replacement.id);
      results[weakestIdx] = weakSlot.copyWith(recipe: replacement);
    }

    // B) Scalare inteligentă a porțiilor per persoană (păstrând `servingsScale` sincron pentru resturi)
    final adjustable = daySlotIndices.where((idx) {
      // Resturile moștenesc scala sursei lor dacă sursa e în altă zi, sau se scalează direct
      return !results[idx].isLeftover;
    }).toList();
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

    final neededAdjKcal = (targetKcal - fixedDayKcal).clamp(300.0, 5000.0);
    if (curAdjKcal <= 0) return;

    // 1) Scală uniformă inițială ca să ajungem exact la targetKcal
    final baseRatio = (neededAdjKcal / curAdjKcal).clamp(0.55, 2.50);
    for (final idx in adjustable) {
      results[idx] = results[idx].copyWith(servingsScale: _roundScale(baseRatio));
    }

    // 2) Dacă proteinele sunt încă sub 90%, creștem ușor scala slotului cu cea mai mare densitate proteică
    // și scădem corespunzător scala slotului cu cea mai mică densitate proteică (păstrând kcal în ±5%)!
    if (adjustable.length >= 2 && dayProt() < minProtein) {
      final byDensity = adjustable.toList()
        ..sort(
          (a, b) => results[b]
              .recipe
              .proteinPer100Kcal
              .compareTo(results[a].recipe.proteinPer100Kcal),
        );
      final hiIdx = byDensity.first;
      final loIdx = byDensity.last;

      for (var step = 0; step < 12 && dayProt() < minProtein; step++) {
        final hi = results[hiIdx];
        final lo = results[loIdx];
        if (hi.servingsScale >= 2.45 || lo.servingsScale <= 0.55) break;

        final nextHiScale = _roundScale((hi.servingsScale + 0.15).clamp(0.55, 2.50));
        final addedKcal =
            (nextHiScale - hi.servingsScale) * hi.recipe.kcalPerServing;
        final loDeltaScale = lo.recipe.kcalPerServing > 0
            ? addedKcal / lo.recipe.kcalPerServing
            : 0.0;
        final nextLoScale =
            _roundScale((lo.servingsScale - loDeltaScale).clamp(0.55, 2.50));

        results[hiIdx] = hi.copyWith(servingsScale: nextHiScale);
        results[loIdx] = lo.copyWith(servingsScale: nextLoScale);
      }
    }

    // 3) Corecție finală fină pe calorii pentru încadrare strictă în ±5%
    final finalKcal = dayKcal();
    final lowBound = targetKcal * 0.95;
    final highBound = targetKcal * 1.05;
    if (finalKcal < lowBound || finalKcal > highBound) {
      // Ajustează cel mai mare slot (la deficit, cel mai proteic; la surplus, cel mai puțin proteic)
      final sorted = adjustable.toList()
        ..sort(
          (a, b) => finalKcal < lowBound
              ? results[b]
                  .recipe
                  .proteinPer100Kcal
                  .compareTo(results[a].recipe.proteinPer100Kcal)
              : results[a]
                  .recipe
                  .proteinPer100Kcal
                  .compareTo(results[b].recipe.proteinPer100Kcal),
        );
      for (final idx in sorted) {
        final s = results[idx];
        if (s.recipe.kcalPerServing <= 0) continue;
        final diffKcal = targetKcal - dayKcal();
        final deltaScale = diffKcal / s.recipe.kcalPerServing;
        final nextScale =
            _roundScale((s.servingsScale + deltaScale).clamp(0.55, 2.50));
        results[idx] = s.copyWith(servingsScale: nextScale);
        final check = dayKcal();
        if (check >= lowBound && check <= highBound) break;
      }
    }

    // 4) Sincronizează `servingsScale` pentru eventualele resturi care au sursa în această zi
    for (var i = 0; i < results.length; i++) {
      final srcIdx = results[i].sourceSlotIndex;
      if (srcIdx != null && daySlotIndices.contains(srcIdx)) {
        results[i] =
            results[i].copyWith(servingsScale: results[srcIdx].servingsScale);
      }
    }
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
      _addRecipeIngredients(rid, ingredientsByRecipe, weekIngredients);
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
        ingredientsByRecipe,
        classifications[a.id],
        prefs,
      );
      final sb = _scoreSwapCandidate(
        b,
        weekIngredients,
        ingredientsByRecipe,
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

    // Aplică excluderea fermă pentru „Nu vreau” (ex. salate, humus, tofu, quinoa...)
    final strictPool = basePool.where((r) {
      final cls = classifications?[r.id] ??
          RecipeGymClassifier.classify(r, ingredientsByRecipe[r.id] ?? const []);
      for (final d in dislikedCats) {
        if (cls.dislikedTags.contains(d)) return false;
        // Suport și pentru etichete libere introduse de utilizator
        if (normalizeRo(r.title).contains(normalizeRo(d))) return false;
      }
      return true;
    }).toList();

    // Dacă utilizatorul are o dietă extrem de restrictivă (ex. vegan + fără gluten + nu vreau leguminoase)
    // și pool-ul strict devine prea mic (< 7 rețete), păstrăm pool-ul de bază dar penalizăm masiv la scor.
    return strictPool.length >= 7 ? strictPool : basePool;
  }

  static Recipe? _pickBestRecipe({
    required String mealType,
    required MealSlotMacroTarget? mealTarget,
    required List<Recipe> eligible,
    required Set<String> usedRecipeIds,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required Map<String, RecipeClassification> classifications,
    required Map<String, int> weekIngredientCounts,
    required Map<String, int> proteinUsage,
    required Map<String, int> cuisineUsage,
    required String? lastMainProtein,
    required String? blockedStreakProtein,
    required String? lastMainCuisine,
    required int remainingDayMinutes,
    required UserPreferencesTableData prefs,
    required bool allowSalad,
    required bool preferBatchFriendly,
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

    // Limită: maxim 3 zile consecutive cu aceeași sursă principală de proteine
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

    final scored = <(Recipe, double)>[];
    for (final r in candidates) {
      var score = 50.0;
      final cls = classifications[r.id];

      // 1. Densitate proteică (g proteine / 100 kcal) — cel mai important semnal pt. sală!
      final density = r.proteinPer100Kcal;
      score += min(density, 14.0) * (isGymOmnivor ? 3.2 : 1.6);

      // 2. Surse clasice de sală & grupe preferate
      if (isGymOmnivor && _gymProteinSources.contains(r.proteinSource)) {
        score += 14.0;
      }
      if (cls != null) {
        final matchedGroups = cls.foodGroups.intersection(preferredGroups).length;
        score += min(matchedGroups, 3) * 5.0;

        // Penalizare puternică pentru categorii din „Nu vreau” (în caz de fallback pool)
        final hitDisliked = cls.dislikedTags.intersection(dislikedCats).length;
        score -= hitDisliked * 45.0;
      }

      // 3. Potrivire la ținta mesei (și bonus post-antrenament pt. proteine + carbo)
      if (mealTarget != null) {
        final kcalDiffRatio =
            (r.kcalPerServing - mealTarget.kcal).abs() / max(mealTarget.kcal, 200);
        score -= min(kcalDiffRatio, 1.0) * 12.0;
        if (mealTarget.isPostWorkout) {
          score += min(r.proteinPerServing, 50) * 0.35;
          score += min(r.carbsPerServing, 70) * 0.2;
          if (r.fitnessTags.contains('post_antrenament')) score += 12.0;
        }
      }

      // 4. Reutilizare ingrediente anti-risipă (Lidl)
      final ings = ingredientsByRecipe[r.id] ?? const [];
      var sharedCount = 0;
      for (final item in ings) {
        final norm = item.ingredient.normalizedName;
        if (_stapleNormalizedIngredients.contains(norm)) continue;
        if ((weekIngredientCounts[norm] ?? 0) > 0) sharedCount++;
        if (favIngs.any((f) => norm.contains(f))) score += 4.0;
        if (dislikedIngs.any((d) => norm.contains(d))) score -= 18.0;
      }
      score += min(sharedCount, 5) * 3.5;

      // 5. Varietate proteine & bucătării
      if (isMainMeal) {
        if (lastMainProtein != null && r.proteinSource == lastMainProtein) {
          score -= 10.0;
        }
        score -= (proteinUsage[r.proteinSource] ?? 0) * 3.5;
        if (lastMainCuisine != null && r.cuisine == lastMainCuisine) {
          score -= 8.0;
        }
        score -= (cuisineUsage[r.cuisine] ?? 0) * 2.5;
      }

      // 6. Feedback utilizator („Mai multe ca aceasta” / „Nu mai vreau rețete ca aceasta”)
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
      if (favCuisines.contains(r.cuisine)) score += 5.0;
      if (dislikedCuisines.contains(r.cuisine)) score -= 18.0;
      if (r.isFavorite) score += 8.0;
      if (r.rating >= 4) score += 6.0;
      if (r.rating == 1 || r.rating == 2) score -= 12.0;

      // 8. Meal prep bonus
      if (preferBatchFriendly) {
        if (r.fitnessTags.contains('meal_prep') ||
            const {'stew', 'soup', 'baked', 'rice', 'pasta', 'bowl'}
                .contains(r.imageCategory)) {
          score += 14.0;
        }
      }

      // 9. Zgomot mic pentru varietate la regenerări
      score += rng.nextDouble() * 6.0;
      scored.add((r, score));
    }

    scored.sort((a, b) => b.$2.compareTo(a.$2));
    final topN = min(3, scored.length);
    return scored[rng.nextInt(topN)].$1;
  }

  static double _scoreSwapCandidate(
    Recipe r,
    Map<String, int> weekIngredients,
    Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    RecipeClassification? cls,
    UserPreferencesTableData prefs,
  ) {
    var score = r.proteinPer100Kcal * 2.5;
    final ings = ingredientsByRecipe[r.id] ?? const [];
    for (final item in ings) {
      final norm = item.ingredient.normalizedName;
      if (!_stapleNormalizedIngredients.contains(norm) &&
          (weekIngredients[norm] ?? 0) > 0) {
        score += 3.5;
      }
    }
    if (cls != null &&
        cls.dislikedTags.intersection(prefs.dislikedCategories.toSet()).isNotEmpty) {
      score -= 40.0;
    }
    if (r.isFavorite) score += 6.0;
    score += r.rating * 1.5;
    if (prefs.favoriteCuisines.contains(r.cuisine)) score += 4.0;
    if (r.totalMinutes <= prefs.maxCookMinutesPerDay) score += 4.0;
    return score;
  }

  static void _addRecipeIngredients(
    String recipeId,
    Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    Map<String, int> counts,
  ) {
    final ings = ingredientsByRecipe[recipeId] ?? const [];
    for (final item in ings) {
      final norm = item.ingredient.normalizedName;
      if (_stapleNormalizedIngredients.contains(norm)) continue;
      counts[norm] = (counts[norm] ?? 0) + 1;
    }
  }

  static double _roundScale(double v) => (v * 20).round() / 20.0;

  static String _slotKey(DateTime date, String mealType) =>
      '${date.year}-${date.month}-${date.day}_$mealType';
}
