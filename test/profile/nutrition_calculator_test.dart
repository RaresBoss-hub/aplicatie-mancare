import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/constants/fitness_constants.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';

void main() {
  group('NutritionCalculator (BMR / TDEE / Gym Macros)', () {
    test('computes Mifflin-St Jeor accurately for male and female', () {
      // Bărbat: 10*80 + 6.25*180 - 5*28 + 5 = 800 + 1125 - 140 + 5 = 1790
      final bmrMale = NutritionCalculator.calculateMifflinStJeor(
        sex: BiologicalSex.male,
        weightKg: 80,
        heightCm: 180,
        age: 28,
      );
      expect(bmrMale, closeTo(1790, 0.01));

      // Femeie: 10*60 + 6.25*165 - 5*25 - 161 = 600 + 1031.25 - 125 - 161 = 1345.25
      final bmrFemale = NutritionCalculator.calculateMifflinStJeor(
        sex: BiologicalSex.female,
        weightKg: 60,
        heightCm: 165,
        age: 25,
      );
      expect(bmrFemale, closeTo(1345.25, 0.01));
    });

    test('computes Katch-McArdle when body fat % is enabled', () {
      // 80 kg, 15% BF -> LBM = 68 kg -> BMR = 370 + 21.6 * 68 = 1838.8
      final targets = NutritionCalculator.calculate(
        const BodyProfileInput(
          sex: BiologicalSex.male,
          age: 28,
          heightCm: 180,
          weightKg: 80,
          bodyFatPercent: 15,
          useKatchMcArdle: true,
          activityLevel: ActivityLevel.moderate,
          fitnessGoal: FitnessGoal.maintain,
          weeklyRateKg: 0,
        ),
      );
      expect(targets.formulaUsed, 'Katch-McArdle');
      expect(targets.bmr, 1839);
      expect(targets.tdee, (1838.8 * 1.55).round());
    });

    test('enforces safety floor >= BMR on aggressive cut for sedentary user',
        () {
      final targets = NutritionCalculator.calculate(
        const BodyProfileInput(
          sex: BiologicalSex.female,
          age: 30,
          heightCm: 162,
          weightKg: 58,
          activityLevel: ActivityLevel.sedentary, // TDEE = 1.2 * BMR
          fitnessGoal: FitnessGoal.cut,
          weeklyRateKg: -0.75, // -825 kcal ar scădea mult sub BMR!
        ),
      );
      expect(targets.targetKcal, greaterThanOrEqualTo(targets.bmr));
      expect(targets.safetyClamped, isTrue);
      expect(targets.safetyMessage, isNotNull);
    });

    test('applies lean bulk (+250..400) and bulk (+400..600) surpluses and gym macros',
        () {
      final leanBulk = NutritionCalculator.calculate(
        const BodyProfileInput(
          sex: BiologicalSex.male,
          age: 25,
          heightCm: 180,
          weightKg: 78,
          activityLevel: ActivityLevel.moderate,
          fitnessGoal: FitnessGoal.leanBulk,
          weeklyRateKg: 0.25,
        ),
      );
      expect(leanBulk.dailyDeltaKcal, inInclusiveRange(250, 400));
      // Proteine între 1.8 și 2.2 g/kg
      final protPerKg = leanBulk.proteinGrams / 78.0;
      expect(protPerKg, inInclusiveRange(1.8, 2.2));
      // Grăsimi minim 20% din calorii
      expect(leanBulk.fatPercent, greaterThanOrEqualTo(19.5));

      final bulk = NutritionCalculator.calculate(
        const BodyProfileInput(
          sex: BiologicalSex.male,
          age: 25,
          heightCm: 180,
          weightKg: 78,
          activityLevel: ActivityLevel.veryActive,
          fitnessGoal: FitnessGoal.bulk,
          weeklyRateKg: 0.5,
        ),
      );
      expect(bulk.dailyDeltaKcal, inInclusiveRange(400, 600));
      expect(bulk.carbsGrams, greaterThan(leanBulk.carbsGrams));
    });

    test('distributes meal macros and boosts post-workout meal protein & carbs',
        () {
      final daily = NutritionCalculator.calculate(
        const BodyProfileInput(
          sex: BiologicalSex.male,
          age: 26,
          heightCm: 180,
          weightKg: 82,
          activityLevel: ActivityLevel.moderate,
          fitnessGoal: FitnessGoal.leanBulk,
          weeklyRateKg: 0.25,
        ),
      );

      final normal = NutritionCalculator.computeMealTargets(
        daily: daily,
        enabledMealTypes: const ['mic_dejun', 'pranz', 'cina', 'gustare'],
        distribution: const {'mic_dejun': 25, 'pranz': 35, 'cina': 30, 'gustare': 10},
      );
      final withPostWo = NutritionCalculator.computeMealTargets(
        daily: daily,
        enabledMealTypes: const ['mic_dejun', 'pranz', 'cina', 'gustare'],
        distribution: const {'mic_dejun': 25, 'pranz': 35, 'cina': 30, 'gustare': 10},
        postWorkoutMealType: 'cina',
      );

      final normalDinner = normal.firstWhere((m) => m.mealType == 'cina');
      final pwDinner = withPostWo.firstWhere((m) => m.mealType == 'cina');
      expect(pwDinner.isPostWorkout, isTrue);
      expect(pwDinner.protein, greaterThan(normalDinner.protein));
      expect(pwDinner.carbs, greaterThan(normalDinner.carbs));
      expect(pwDinner.fat, lessThan(normalDinner.fat));
    });
  });
}
