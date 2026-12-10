import 'dart:math';

import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';

/// Ingrediente de bază care nu contează ca „reutilizare anti-risipă”
/// (sare, piper, ulei, zahăr etc. le are oricine în dulap).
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

class GeneratedSlot {
  const GeneratedSlot({
    required this.date,
    required this.mealType,
    required this.recipe,
    required this.servings,
    this.isLeftover = false,
    this.sourceSlotIndex,
  });

  final DateTime date;
  final String mealType;
  final Recipe recipe;
  final int servings;
  final bool isLeftover;

  /// Dacă `isLeftover == true`, indexul în lista de rezultate al mesei sursă gătite.
  final int? sourceSlotIndex;
}

class PlanGenerationOptions {
  const PlanGenerationOptions({
    this.enableMealPrep = false,
    this.mealPrepExtraDays = 2,
    this.seed,
  });

  /// Când e activat, o rețetă potrivită gătită luni (sau duminică) la prânz/cină
  /// acoperă 2–3 mese (porțiile se înmulțesc automat, resturile au 0 timp de gătit).
  final bool enableMealPrep;
  final int mealPrepExtraDays;
  final int? seed;
}

class MealPlanGenerator {
  /// Generează un plan săptămânal (7 zile × tipurile de mese active) respectând:
  /// - preferințele de dietă, alergeni, ingrediente excluse, rețete blocate
  /// - timpul maxim de gătit pe zi
  /// - zero repetiții în aceeași săptămână (cu excepția resturilor meal-prep intenționate)
  /// - diversitate de proteine și bucătării
  /// - reutilizare de ingrediente perisabile între rețete pentru reducerea risipei și costului
  /// - păstrarea meselor deja blocate (`lockedMeals`).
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
            (a, b) =>
                MealType.fromKey(a).sortOrder.compareTo(MealType.fromKey(b).sortOrder),
          ));

    // 1. Filtrare strictă (dietă, alergeni, ingrediente excluse, rețete blocate).
    final eligible = filterEligibleRecipes(
      allRecipes: allRecipes,
      ingredientsByRecipe: ingredientsByRecipe,
      prefs: prefs,
    );

    if (eligible.isEmpty) return const [];

    // 2. Urmărește ce sloturi sunt deja blocate și ce rețete/ingrediente sunt deja folosite.
    final lockedKeys = <String>{};
    final usedRecipeIds = <String>{};
    final weekIngredientCounts = <String, int>{};
    final recipeById = {for (final r in allRecipes) r.id: r};

    for (final locked in lockedMeals) {
      lockedKeys.add(_slotKey(locked.date, locked.mealType));
      if (locked.recipeId != null) {
        usedRecipeIds.add(locked.recipeId!);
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
    String? lastMainProtein;
    String? lastMainCuisine;

    // Dacă Meal Prep e activat, pregătim 1–2 „ancore” de prânz (ex. luni + joi)
    // care se gătesc cu porții multiple și acoperă ziua următoare (resturi).
    final mealPrepSourceIndices = <String, int>{}; // slotKey -> index în results
    final leftoverTargets = <String, String>{}; // targetSlotKey -> sourceSlotKey

    if (options.enableMealPrep && enabledMeals.contains('pranz')) {
      // Luni prânz -> Marți prânz (+ Miercuri prânz dacă mealPrepExtraDays >= 2)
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
      // Joi prânz -> Vineri prânz
      final thuKey = _slotKey(days[3], 'pranz');
      final friKey = _slotKey(days[4], 'pranz');
      if (!lockedKeys.contains(thuKey) && !lockedKeys.contains(friKey)) {
        leftoverTargets[friKey] = thuKey;
      }
    }

    // Calculează câte resturi are fiecare sursă meal prep pentru a scala porțiile sursă.
    final leftoverCountBySource = <String, int>{};
    for (final srcKey in leftoverTargets.values) {
      leftoverCountBySource[srcKey] = (leftoverCountBySource[srcKey] ?? 0) + 1;
    }

    final maxDayMinutes =
        prefs.maxCookMinutesPerDay >= 120 ? 999 : prefs.maxCookMinutesPerDay;

    for (var dayIdx = 0; dayIdx < days.length; dayIdx++) {
      final day = days[dayIdx];
      var dayCookMinutesUsed = 0;

      // Adaugă minutele meselor blocate din ziua curentă
      for (final locked in lockedMeals) {
        if (isSameDay(locked.date, day) &&
            !locked.isLeftover &&
            locked.recipeId != null) {
          dayCookMinutesUsed += recipeById[locked.recipeId]?.totalMinutes ?? 0;
        }
      }

      for (final mealType in enabledMeals) {
        final key = _slotKey(day, mealType);
        if (lockedKeys.contains(key)) continue;

        // Verifică dacă acest slot este un slot de „resturi / meal prep”
        final sourceKey = leftoverTargets[key];
        if (sourceKey != null && mealPrepSourceIndices.containsKey(sourceKey)) {
          final srcIdx = mealPrepSourceIndices[sourceKey]!;
          final srcSlot = results[srcIdx];
          results.add(
            GeneratedSlot(
              date: day,
              mealType: mealType,
              recipe: srcSlot.recipe,
              servings: prefs.householdSize,
              isLeftover: true,
              sourceSlotIndex: srcIdx,
            ),
          );
          continue;
        }

        final isMealPrepSource = leftoverCountBySource.containsKey(key);
        final remainingDayMinutes =
            (maxDayMinutes - dayCookMinutesUsed).clamp(15, 999);

        final picked = _pickBestRecipe(
          mealType: mealType,
          eligible: eligible,
          usedRecipeIds: usedRecipeIds,
          ingredientsByRecipe: ingredientsByRecipe,
          weekIngredientCounts: weekIngredientCounts,
          proteinUsage: proteinUsage,
          cuisineUsage: cuisineUsage,
          lastMainProtein: lastMainProtein,
          lastMainCuisine: lastMainCuisine,
          remainingDayMinutes: remainingDayMinutes,
          prefs: prefs,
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
            isLeftover: false,
          ),
        );

        if (isMealPrepSource) {
          mealPrepSourceIndices[key] = newIndex;
        }

        usedRecipeIds.add(picked.id);
        dayCookMinutesUsed += picked.totalMinutes;
        _addRecipeIngredients(
          picked.id,
          ingredientsByRecipe,
          weekIngredientCounts,
        );

        if (mealType == 'pranz' || mealType == 'cina') {
          proteinUsage[picked.proteinSource] =
              (proteinUsage[picked.proteinSource] ?? 0) + 1;
          cuisineUsage[picked.cuisine] =
              (cuisineUsage[picked.cuisine] ?? 0) + 1;
          lastMainProtein = picked.proteinSource;
          lastMainCuisine = picked.cuisine;
        }
      }
    }

    return results;
  }

  /// Sugerează alternative potrivite pentru „Swap” pe o anumită masă.
  static List<Recipe> suggestSwapAlternatives({
    required String mealType,
    required String? currentRecipeId,
    required Set<String> usedWeekRecipeIds,
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
    int limit = 12,
  }) {
    final eligible = filterEligibleRecipes(
      allRecipes: allRecipes,
      ingredientsByRecipe: ingredientsByRecipe,
      prefs: prefs,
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
            .where((r) => r.id != currentRecipeId && !usedWeekRecipeIds.contains(r.id))
            .toList();

    pool.sort((a, b) {
      final sa = _scoreSwapCandidate(a, weekIngredients, ingredientsByRecipe, prefs);
      final sb = _scoreSwapCandidate(b, weekIngredients, ingredientsByRecipe, prefs);
      return sb.compareTo(sa);
    });

    return pool.take(limit).toList();
  }

  /// Filtrează rețetele eligibile conform dietei, alergenilor, ingredientelor excluse și blocărilor.
  static List<Recipe> filterEligibleRecipes({
    required List<Recipe> allRecipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required UserPreferencesTableData prefs,
  }) {
    final requiredDiets = prefs.diets
        .where((d) => d != DietType.omnivor.key)
        .toSet();
    final excludedAllergens = prefs.excludedAllergens.toSet();
    final excludedIngs =
        prefs.excludedIngredients.map(normalizeRo).where((s) => s.isNotEmpty).toSet();

    return allRecipes.where((r) {
      if (r.isBlocked) return false;

      // Toate dietele restrictive selectate trebuie să fie prezente în rețetă.
      for (final d in requiredDiets) {
        if (!r.dietTags.contains(d)) return false;
      }

      final ings = ingredientsByRecipe[r.id] ?? const [];
      for (final item in ings) {
        // Verifică alergeni
        for (final allergen in item.ingredient.allergenTags) {
          if (excludedAllergens.contains(allergen)) return false;
        }
        // Verifică ingrediente excluse explicit
        final normName = item.ingredient.normalizedName;
        final normDisp = normalizeRo(item.recipeIngredient.displayName);
        for (final excl in excludedIngs) {
          if (normName.contains(excl) || normDisp.contains(excl)) return false;
        }
      }

      return true;
    }).toList();
  }

  static Recipe? _pickBestRecipe({
    required String mealType,
    required List<Recipe> eligible,
    required Set<String> usedRecipeIds,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required Map<String, int> weekIngredientCounts,
    required Map<String, int> proteinUsage,
    required Map<String, int> cuisineUsage,
    required String? lastMainProtein,
    required String? lastMainCuisine,
    required int remainingDayMinutes,
    required UserPreferencesTableData prefs,
    required bool preferBatchFriendly,
    required Random rng,
  }) {
    // 1. Preferă rețetele potrivite pentru tipul de masă care NU au fost folosite în săptămână.
    var candidates = eligible
        .where(
          (r) => !usedRecipeIds.contains(r.id) && r.mealTypes.contains(mealType),
        )
        .toList();

    // 2. Fallback: dacă un tip de masă strict (ex. mic dejun) rămâne fără rețete noi pe diete foarte restrictive.
    if (candidates.isEmpty) {
      candidates = eligible
          .where((r) => !usedRecipeIds.contains(r.id))
          .toList();
    }
    if (candidates.isEmpty) return null;

    // 3. Aplică filtrul de timp maxim dacă există destule opțiuni.
    final withinTime =
        candidates.where((r) => r.totalMinutes <= remainingDayMinutes).toList();
    if (withinTime.isNotEmpty) {
      candidates = withinTime;
    }

    final favCuisines = prefs.favoriteCuisines.toSet();
    final dislikedCuisines = prefs.dislikedCuisines.toSet();
    final favIngs = prefs.favoriteIngredients.map(normalizeRo).toSet();
    final dislikedIngs = prefs.dislikedIngredients.map(normalizeRo).toSet();
    final isMainMeal = mealType == 'pranz' || mealType == 'cina';

    final scored = <(Recipe, double)>[];
    for (final r in candidates) {
      var score = 50.0;

      // a) Reutilizare ingrediente perisabile (reduce risipa și costul la Lidl!)
      final ings = ingredientsByRecipe[r.id] ?? const [];
      var sharedCount = 0;
      for (final item in ings) {
        final norm = item.ingredient.normalizedName;
        if (_stapleNormalizedIngredients.contains(norm)) continue;
        if ((weekIngredientCounts[norm] ?? 0) > 0) {
          sharedCount++;
        }
        if (favIngs.any((f) => norm.contains(f))) score += 5.0;
        if (dislikedIngs.any((d) => norm.contains(d))) score -= 18.0;
      }
      score += min(sharedCount, 5) * 4.5;

      // b) Diversitate proteine și bucătării pentru prânz și cină
      if (isMainMeal) {
        if (lastMainProtein != null && r.proteinSource == lastMainProtein) {
          score -= 18.0;
        }
        score -= (proteinUsage[r.proteinSource] ?? 0) * 5.0;

        if (lastMainCuisine != null && r.cuisine == lastMainCuisine) {
          score -= 10.0;
        }
        score -= (cuisineUsage[r.cuisine] ?? 0) * 3.0;
      }

      // c) Preferințe bucătării & rating personal
      if (favCuisines.contains(r.cuisine)) score += 7.0;
      if (dislikedCuisines.contains(r.cuisine)) score -= 20.0;
      if (r.isFavorite) score += 8.0;
      if (r.rating >= 4) score += 6.0;
      if (r.rating == 1 || r.rating == 2) score -= 10.0;

      // d) Meal prep: preferă supe/tocănițe/cuptor/paste/orez care se reîncălzesc excelent
      if (preferBatchFriendly) {
        const batchCategories = {'stew', 'soup', 'baked', 'rice', 'pasta'};
        if (batchCategories.contains(r.imageCategory)) {
          score += 14.0;
        }
      }

      // e) Buget: când e setat un buget mic (< 250 RON), favorizează rețete cu ingrediente puține și comune
      if (prefs.weeklyBudgetRon != null && prefs.weeklyBudgetRon! <= 280) {
        if (ings.length <= 7) score += 4.0;
        if (r.proteinSource == 'leguminoase' ||
            r.proteinSource == 'oua' ||
            r.proteinSource == 'pui' ||
            r.proteinSource == 'vegetal') {
          score += 5.0;
        }
      }

      // f) Zgomot mic controlat ca regenerările să aducă variație plăcută
      score += rng.nextDouble() * 8.0;

      scored.add((r, score));
    }

    scored.sort((a, b) => b.$2.compareTo(a.$2));
    // Alege din top 3 pentru variație păstrând scorul mare
    final topN = min(3, scored.length);
    return scored[rng.nextInt(topN)].$1;
  }

  static double _scoreSwapCandidate(
    Recipe r,
    Map<String, int> weekIngredients,
    Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    UserPreferencesTableData prefs,
  ) {
    var score = 0.0;
    final ings = ingredientsByRecipe[r.id] ?? const [];
    for (final item in ings) {
      final norm = item.ingredient.normalizedName;
      if (!_stapleNormalizedIngredients.contains(norm) &&
          (weekIngredients[norm] ?? 0) > 0) {
        score += 4.0;
      }
    }
    if (r.isFavorite) score += 6.0;
    score += r.rating * 1.5;
    if (prefs.favoriteCuisines.contains(r.cuisine)) score += 4.0;
    if (r.totalMinutes <= prefs.maxCookMinutesPerDay) score += 5.0;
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

  static String _slotKey(DateTime date, String mealType) =>
      '${date.year}-${date.month}-${date.day}_$mealType';
}
