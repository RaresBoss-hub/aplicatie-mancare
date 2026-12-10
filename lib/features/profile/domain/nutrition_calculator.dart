import 'dart:math';

import 'package:masamea/core/constants/fitness_constants.dart';
import 'package:masamea/core/database/app_database.dart';

class BodyProfileInput {
  const BodyProfileInput({
    required this.sex,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.activityLevel,
    required this.fitnessGoal,
    required this.weeklyRateKg,
    this.bodyFatPercent,
    this.useKatchMcArdle = false,
    this.gymWorkoutsPerWeek = 4,
  });

  final BiologicalSex sex;
  final int age;
  final double heightCm;
  final double weightKg;
  final double? bodyFatPercent;
  final bool useKatchMcArdle;
  final ActivityLevel activityLevel;
  final int gymWorkoutsPerWeek;
  final FitnessGoal fitnessGoal;
  final double weeklyRateKg;

  factory BodyProfileInput.fromPreferences(UserPreferencesTableData prefs) {
    return BodyProfileInput(
      sex: BiologicalSex.fromKey(prefs.sex),
      age: prefs.age,
      heightCm: prefs.heightCm,
      weightKg: prefs.weightKg,
      bodyFatPercent: prefs.bodyFatPercent,
      useKatchMcArdle: prefs.useKatchMcArdle,
      activityLevel: ActivityLevel.fromKey(prefs.activityLevel),
      gymWorkoutsPerWeek: prefs.gymWorkoutsPerWeek,
      fitnessGoal: FitnessGoal.fromKey(prefs.fitnessGoal),
      weeklyRateKg: prefs.weeklyRateKg,
    );
  }
}

class NutritionTargets {
  const NutritionTargets({
    required this.bmr,
    required this.tdee,
    required this.targetKcal,
    required this.proteinGrams,
    required this.fatGrams,
    required this.carbsGrams,
    required this.formulaUsed,
    required this.dailyDeltaKcal,
    required this.safetyClamped,
    this.safetyMessage,
  });

  final int bmr;
  final int tdee;
  final int targetKcal;
  final int proteinGrams;
  final int fatGrams;
  final int carbsGrams;
  final String formulaUsed;
  final int dailyDeltaKcal;
  final bool safetyClamped;
  final String? safetyMessage;

  double get proteinPercent =>
      targetKcal > 0 ? (proteinGrams * 400.0) / targetKcal : 0;
  double get carbsPercent =>
      targetKcal > 0 ? (carbsGrams * 400.0) / targetKcal : 0;
  double get fatPercent =>
      targetKcal > 0 ? (fatGrams * 900.0) / targetKcal : 0;
}

class MealSlotMacroTarget {
  const MealSlotMacroTarget({
    required this.mealType,
    required this.percent,
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.isPostWorkout,
  });

  final String mealType;
  final int percent;
  final int kcal;
  final int protein;
  final int carbs;
  final int fat;
  final bool isPostWorkout;
}

class NutritionCalculator {
  /// 1 kg țesut adipos ≈ 7700 kcal => 1100 kcal/zi per 1 kg/săptămână.
  static const double kcalPerKg = 7700.0;

  /// BMR cu formula Mifflin-St Jeor.
  static double calculateMifflinStJeor({
    required BiologicalSex sex,
    required double weightKg,
    required double heightCm,
    required int age,
  }) {
    final base = 10.0 * weightKg + 6.25 * heightCm - 5.0 * age;
    return sex == BiologicalSex.male ? base + 5.0 : base - 161.0;
  }

  /// BMR cu formula Katch-McArdle (necesită % grăsime corporală valid, 4–60%).
  static double calculateKatchMcArdle({
    required double weightKg,
    required double bodyFatPercent,
  }) {
    final bf = bodyFatPercent.clamp(4.0, 60.0);
    final leanMassKg = weightKg * (1.0 - bf / 100.0);
    return 370.0 + 21.6 * leanMassKg;
  }

  /// Calculează BMR, TDEE, ținta zilnică de calorii (cu limite de siguranță ≥ BMR)
  /// și macronutrienții recomandați pentru sală:
  /// - Proteine: 1,8–2,2 g/kg (mai sus la cut pt. protecția masei musculare)
  /// - Grăsimi: 0,8–1,0 g/kg și minim 20% din calorii
  /// - Carbohidrați: restul caloriilor.
  static NutritionTargets calculate(BodyProfileInput input) {
    final w = input.weightKg.clamp(35.0, 250.0);
    final h = input.heightCm.clamp(120.0, 230.0);
    final a = input.age.clamp(14, 95);

    final useKatch = input.useKatchMcArdle &&
        input.bodyFatPercent != null &&
        input.bodyFatPercent! >= 4.0 &&
        input.bodyFatPercent! <= 60.0;

    final rawBmr = useKatch
        ? calculateKatchMcArdle(
            weightKg: w,
            bodyFatPercent: input.bodyFatPercent!,
          )
        : calculateMifflinStJeor(
            sex: input.sex,
            weightKg: w,
            heightCm: h,
            age: a,
          );

    final bmr = rawBmr.round();
    final tdee = (rawBmr * input.activityLevel.factor).round();

    var rawDelta = (input.weeklyRateKg * kcalPerKg / 7.0).round();
    var safetyClamped = false;
    String? safetyMessage;

    switch (input.fitnessGoal) {
      case FitnessGoal.maintain:
        rawDelta = 0;
      case FitnessGoal.cut:
        // Deficit moderat maxim 750 kcal/zi (sau 25% din TDEE) și niciodată sub BMR
        final maxSafeDeficit = min(750, (tdee * 0.25).round());
        if (rawDelta >= 0) {
          rawDelta = -((input.fitnessGoal.defaultWeeklyRateKg.abs() * kcalPerKg) / 7).round();
        }
        if (rawDelta.abs() > maxSafeDeficit) {
          rawDelta = -maxSafeDeficit;
          safetyClamped = true;
          safetyMessage =
              'Deficitul a fost limitat la $maxSafeDeficit kcal/zi pentru a evita un deficit extrem.';
        }
      case FitnessGoal.leanBulk:
        rawDelta = rawDelta.clamp(250, 400);
      case FitnessGoal.bulk:
        rawDelta = rawDelta.clamp(400, 600);
    }

    var targetKcal = tdee + rawDelta;
    if (targetKcal < bmr) {
      targetKcal = bmr;
      safetyClamped = true;
      safetyMessage =
          'Ținta a fost limitată la BMR ($bmr kcal) pentru siguranță metabolică.';
    }

    // Macronutrienți pentru sală
    final proteinPerKg = switch (input.fitnessGoal) {
      FitnessGoal.cut => 2.1,
      FitnessGoal.maintain => 2.0,
      FitnessGoal.leanBulk => 1.9,
      FitnessGoal.bulk => 1.85,
    };

    // Dacă e introdus % grăsime mare (>30%), folosim o greutate de referință realistă
    // păstrând totuși 1.8–2.2 g/kg pe cazurile uzuale.
    final refWeight =
        (input.bodyFatPercent != null && input.bodyFatPercent! > 32)
            ? w * (1 - (input.bodyFatPercent! - 20) / 100)
            : w;

    var proteinG = (refWeight * proteinPerKg).round();
    final fatPerKg = switch (input.fitnessGoal) {
      FitnessGoal.cut => 0.8,
      FitnessGoal.maintain => 0.9,
      FitnessGoal.leanBulk => 0.9,
      FitnessGoal.bulk => 0.95,
    };
    final minFatFor20Pct = ((targetKcal * 0.20) / 9.0).ceil();
    var fatG = max((refWeight * fatPerKg).round(), minFatFor20Pct);

    // Restul caloriilor -> carbohidrați
    var remainingKcal = targetKcal - (proteinG * 4) - (fatG * 9);
    if (remainingKcal < 200) {
      // Asigură minim 50g carbohidrați fără a scădea grăsimile sub 20%
      fatG = minFatFor20Pct;
      remainingKcal = targetKcal - (proteinG * 4) - (fatG * 9);
      if (remainingKcal < 200) {
        proteinG = ((targetKcal - fatG * 9 - 200) / 4).round().clamp(60, proteinG);
        remainingKcal = targetKcal - (proteinG * 4) - (fatG * 9);
      }
    }
    final carbsG = max(0, (remainingKcal / 4.0).round());

    return NutritionTargets(
      bmr: bmr,
      tdee: tdee,
      targetKcal: targetKcal,
      proteinGrams: proteinG,
      fatGrams: fatG,
      carbsGrams: carbsG,
      formulaUsed: useKatch ? 'Katch-McArdle' : 'Mifflin-St Jeor',
      dailyDeltaKcal: targetKcal - tdee,
      safetyClamped: safetyClamped,
      safetyMessage: safetyMessage,
    );
  }

  /// Returnează țintele active ale utilizatorului (suprascriere manuală sau calculate din profil).
  static NutritionTargets resolveEffectiveTargets(UserPreferencesTableData prefs) {
    final computed = calculate(BodyProfileInput.fromPreferences(prefs));
    if (!prefs.macroOverrideEnabled || prefs.targetDailyKcal == null) {
      return computed;
    }
    final kcal = prefs.targetDailyKcal!;
    final p = prefs.targetDailyProtein ?? computed.proteinGrams;
    final f = prefs.targetDailyFat ?? computed.fatGrams;
    final c = prefs.targetDailyCarbs ??
        max(0, ((kcal - p * 4 - f * 9) / 4.0).round());
    return NutritionTargets(
      bmr: computed.bmr,
      tdee: computed.tdee,
      targetKcal: kcal,
      proteinGrams: p,
      fatGrams: f,
      carbsGrams: c,
      formulaUsed: '${computed.formulaUsed} (editat manual)',
      dailyDeltaKcal: kcal - computed.tdee,
      safetyClamped: false,
    );
  }

  /// Distribuie caloriile și macro-urile pe mesele active (cu boost opțional pentru masa post-antrenament).
  static List<MealSlotMacroTarget> computeMealTargets({
    required NutritionTargets daily,
    required List<String> enabledMealTypes,
    required Map<String, int> distribution,
    String? postWorkoutMealType,
  }) {
    if (enabledMealTypes.isEmpty) return const [];

    // Normalizează procentele doar pe mesele active ca să dea exact 100%
    final rawWeights = <String, double>{};
    var sumWeights = 0.0;
    for (final mt in enabledMealTypes) {
      final w = (distribution[mt] ?? _defaultWeightFor(mt)).toDouble().clamp(5.0, 80.0);
      rawWeights[mt] = w;
      sumWeights += w;
    }

    final normPct = <String, double>{};
    for (final mt in enabledMealTypes) {
      normPct[mt] = rawWeights[mt]! / sumWeights;
    }

    // Dacă e aleasă o masă post-antrenament, îi alocăm +20% relativ din proteine & carbohidrați (cu grăsimi mai mici)
    final hasPostWo =
        postWorkoutMealType != null && enabledMealTypes.contains(postWorkoutMealType);

    double protWeightSum = 0;
    double carbWeightSum = 0;
    double fatWeightSum = 0;
    final pW = <String, double>{};
    final cW = <String, double>{};
    final fW = <String, double>{};

    for (final mt in enabledMealTypes) {
      final base = normPct[mt]!;
      final isPw = hasPostWo && mt == postWorkoutMealType;
      pW[mt] = isPw ? base * 1.25 : base;
      cW[mt] = isPw ? base * 1.30 : base;
      fW[mt] = isPw ? base * 0.75 : base;
      protWeightSum += pW[mt]!;
      carbWeightSum += cW[mt]!;
      fatWeightSum += fW[mt]!;
    }

    return enabledMealTypes.map((mt) {
      final isPw = hasPostWo && mt == postWorkoutMealType;
      final pct = (normPct[mt]! * 100).round();
      final p = (daily.proteinGrams * (pW[mt]! / protWeightSum)).round();
      final c = (daily.carbsGrams * (cW[mt]! / carbWeightSum)).round();
      final f = (daily.fatGrams * (fW[mt]! / fatWeightSum)).round();
      final kcal = (p * 4) + (c * 4) + (f * 9);
      return MealSlotMacroTarget(
        mealType: mt,
        percent: pct,
        kcal: kcal,
        protein: p,
        carbs: c,
        fat: f,
        isPostWorkout: isPw,
      );
    }).toList();
  }

  static int _defaultWeightFor(String mealType) {
    switch (mealType) {
      case 'mic_dejun':
        return 25;
      case 'pranz':
        return 35;
      case 'cina':
        return 30;
      case 'gustare':
        return 10;
      default:
        return 25;
    }
  }
}
