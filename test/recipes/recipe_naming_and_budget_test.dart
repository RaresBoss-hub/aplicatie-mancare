import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/seed_loader.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/domain/meal_plan_generator.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';
import 'package:masamea/features/shopping/domain/cost_calculator.dart';
import 'package:masamea/features/shopping/domain/package_rounder.dart';

void main() {
  group('Recipe naming quality & ingredient unification', () {
    test('zero recipes contain forbidden words, cedillas, or duplicate products',
        () async {
      final raw = await File('assets/data/recipes_ro.json').readAsString();
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final recipes = data['recipes'] as List<dynamic>;
      expect(recipes.length, greaterThanOrEqualTo(256));

      final forbiddenPatterns = [
        RegExp(r'\bslab[ăaei]?\b', caseSensitive: false),
        RegExp(r'\bhigh[\s-]?protein\b', caseSensitive: false),
        RegExp(r'\bmeal\s*prep\b', caseSensitive: false),
        RegExp(r'\bproteic[ăae]?\b', caseSensitive: false),
        RegExp(r'\bde\s+cut\b', caseSensitive: false),
        RegExp(r'\bpentru\s+bulk\b', caseSensitive: false),
        RegExp(r'\bde\s+sală\b', caseSensitive: false),
        RegExp(r'\bmonster\s+mash\b', caseSensitive: false),
        RegExp(r'\begg\s+fried\s+rice\b', caseSensitive: false),
        RegExp(r'\bwhey\b', caseSensitive: false),
        RegExp(r'\blight\b', caseSensitive: false),
        RegExp(r'\bcottage\b', caseSensitive: false),
        RegExp(r'\bscramble\b', caseSensitive: false),
        RegExp(r'\bpassata\b', caseSensitive: false),
        RegExp(r'[şţŞŢ]'),
      ];

      final ingredientNames = <String>{};
      for (final r in recipes) {
        final map = r as Map<String, dynamic>;
        final title = map['title'] as String;
        for (final pat in forbiddenPatterns) {
          expect(
            pat.hasMatch(title),
            isFalse,
            reason: 'Titlu neconform (${map['id']}): "$title" matched $pat',
          );
        }
        for (final ing in (map['ingredients'] as List<dynamic>)) {
          final name = (ing as Map<String, dynamic>)['name'] as String;
          ingredientNames.add(name);
          expect(
            RegExp(r'[şţŞŢ]').hasMatch(name),
            isFalse,
            reason: 'Ingredient cu sedilă: $name',
          );
        }
      }

      // Verifică unificarea ingredientelor cheie
      expect(ingredientNames, isNot(contains('Brânză cottage')));
      expect(ingredientNames, isNot(contains('Brânză de vaci slabă')));
      expect(ingredientNames, isNot(contains('Passata de roșii')));
      expect(ingredientNames, isNot(contains('Mozzarella light')));
      expect(ingredientNames, isNot(contains('Iaurt grecesc 2%')));
      expect(ingredientNames, isNot(contains('Lapte 1.5%')));
      expect(ingredientNames, contains('Brânză de vaci'));
      expect(ingredientNames, contains('Pasată de roșii'));
      expect(ingredientNames, contains('Mozzarella'));
    });
  });

  group('Budget (250 lei) & protein cap (<= +10%) for 178 cm / 64 kg profile',
      () {
    late AppDatabase db;
    late List<Recipe> allRecipes;
    late Map<String, List<RecipeIngredientWithDetails>> ingsByRecipe;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      final rawJson = await File('assets/data/recipes_ro.json').readAsString();
      await SeedLoader.seedFromJsonString(db, rawJson);
      allRecipes = await db.getAllRecipes();
      ingsByRecipe =
          await db.getIngredientsForRecipes(allRecipes.map((r) => r.id));
    });

    tearDown(() async => db.close());

    test('fits 250 lei budget (or reports minimum cost) and caps protein <= +10%',
        () async {
      await db.savePreferences(
        UserPreferencesTableCompanion(
          householdSize: const drift.Value(1),
          sex: const drift.Value('male'),
          age: const drift.Value(26),
          heightCm: const drift.Value(178.0),
          weightKg: const drift.Value(64.0),
          activityLevel: const drift.Value('moderate'),
          fitnessGoal: const drift.Value('maintain'),
          weeklyRateKg: const drift.Value(0.0),
          weeklyBudgetRon: const drift.Value(250.0),
          eatingStyle: const drift.Value('omnivor_gym'),
          enabledMealTypesJson: drift.Value(
            jsonEncode(['mic_dejun', 'pranz', 'cina', 'gustare']),
          ),
          maxCookMinutesPerDay: const drift.Value(60),
        ),
      );
      final prefs = await db.getPreferences();
      final targets = NutritionCalculator.resolveEffectiveTargets(prefs);
      final monday = DateTime(2026, 12, 7);

      final report = MealPlanGenerator.generateWeekWithReport(
        weekStart: monday,
        allRecipes: allRecipes,
        ingredientsByRecipe: ingsByRecipe,
        prefs: prefs,
        options: const PlanGenerationOptions(seed: 42),
      );

      expect(report.slots, isNotEmpty);

      // (b) Nu depășește bugetul de 250 lei SAU raportează sincer costul minim estimat
      if (report.budgetExceeded) {
        expect(report.minimumEstimatedCost, isNotNull);
        expect(report.minimumEstimatedCost!, greaterThan(250.0));
      } else {
        expect(report.estimatedListCost, lessThanOrEqualTo(250.0));
      }

      // (c) Proteinele reale pe fiecare zi <= țintă + 10%
      final days = daysOfWeek(monday);
      for (final day in days) {
        final daySlots =
            report.slots.where((s) => isSameDay(s.date, day)).toList();
        expect(daySlots, isNotEmpty);

        final dayProt = daySlots.fold<double>(
          0,
          (sum, s) => sum + s.recipe.proteinPerServing * s.servingsScale,
        );
        expect(
          dayProt,
          lessThanOrEqualTo(targets.proteinGrams * 1.10 + 0.5),
          reason:
              'Ziua $day: proteine=$dayProt > max=${targets.proteinGrams * 1.10}',
        );
      }

      // (b.2) Buget imposibil (ex. 50 lei) -> setează budgetExceeded + minimumEstimatedCost
      await db.savePreferences(
        const UserPreferencesTableCompanion(
          weeklyBudgetRon: drift.Value(50.0),
        ),
      );
      final tinyBudgetPrefs = await db.getPreferences();
      final tinyReport = MealPlanGenerator.generateWeekWithReport(
        weekStart: monday,
        allRecipes: allRecipes,
        ingredientsByRecipe: ingsByRecipe,
        prefs: tinyBudgetPrefs,
        options: const PlanGenerationOptions(seed: 42),
      );
      expect(tinyReport.budgetExceeded, isTrue);
      expect(tinyReport.minimumEstimatedCost, isNotNull);
      expect(tinyReport.minimumEstimatedCost!, greaterThan(50.0));
    });

    test('zero anomalous ingredient prices across all 256 recipes', () {
      for (final list in ingsByRecipe.values) {
        for (final item in list) {
          final ing = item.ingredient;
          final rounded = PackageRounder.round(
            name: ing.canonicalName,
            neededQty: item.recipeIngredient.quantity,
            neededUnit: item.recipeIngredient.unit,
            lidlAisle: ing.defaultLidlAisle,
          );
          final resolved = CostCalculator.resolvePackagePrice(
            name: ing.canonicalName,
            qty: rounded.buyQty,
            unit: rounded.buyUnit,
            lidlAisle: ing.defaultLidlAisle,
            dbEstimatedPrice: ing.estimatedPrice,
            dbRefQty: ing.priceReferenceQty,
            dbRefUnit: ing.priceReferenceUnit,
            dbIsUserPrice: ing.isUserPrice,
          );
          expect(resolved, isNotNull, reason: 'Missing price for ${ing.canonicalName}');
          expect(
            resolved!.priceRon,
            lessThan(120.0),
            reason:
                'Anomalous price for ${ing.canonicalName}: ${resolved.priceRon} lei (buy=${rounded.buyQty} ${rounded.buyUnit})',
          );
        }
      }
    });

    test('lean bulk 178 cm / 64 kg with onlyGymRecipes fits 250 lei budget and <= +10% protein',
        () async {
      await db.savePreferences(
        UserPreferencesTableCompanion(
          householdSize: const drift.Value(1),
          sex: const drift.Value('male'),
          age: const drift.Value(22),
          heightCm: const drift.Value(178.0),
          weightKg: const drift.Value(64.0),
          activityLevel: const drift.Value('moderate'),
          fitnessGoal: const drift.Value('lean_bulk'),
          weeklyRateKg: const drift.Value(0.25),
          weeklyBudgetRon: const drift.Value(250.0),
          eatingStyle: const drift.Value('omnivor_gym'),
          enabledMealTypesJson: drift.Value(
            jsonEncode(['mic_dejun', 'pranz', 'cina', 'gustare']),
          ),
          maxCookMinutesPerDay: const drift.Value(60),
        ),
      );
      final prefs = await db.getPreferences();
      final targets = NutritionCalculator.resolveEffectiveTargets(prefs);
      final monday = DateTime(2026, 12, 7);

      final report = MealPlanGenerator.generateWeekWithReport(
        weekStart: monday,
        allRecipes: allRecipes,
        ingredientsByRecipe: ingsByRecipe,
        prefs: prefs,
        options: const PlanGenerationOptions(
          onlyGymRecipes: true,
          optimizeForBudget: true,
          seed: 42,
        ),
      );

      expect(report.slots, isNotEmpty);
      expect(report.budgetExceeded, isFalse,
          reason: 'Cost ${report.estimatedListCost} exceeded 250 lei');
      expect(report.estimatedListCost, lessThanOrEqualTo(250.0));

      for (final day in daysOfWeek(monday)) {
        final daySlots =
            report.slots.where((s) => isSameDay(s.date, day)).toList();
        final dayProt = daySlots.fold<double>(
          0,
          (sum, s) => sum + s.recipe.proteinPerServing * s.servingsScale,
        );
        expect(
          dayProt,
          lessThanOrEqualTo(targets.proteinGrams * 1.10 + 0.5),
        );
      }
    });
  });
}
