import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/seed_loader.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('seeds >= 150 Romanian recipes with ingredients and Lidl aisles', () async {
    final jsonString =
        await File('assets/data/recipes_ro.json').readAsString();
    final inserted = await SeedLoader.seedFromJsonString(db, jsonString);

    expect(inserted, greaterThanOrEqualTo(150));
    expect(await db.countRecipes(), inserted);

    final allRecipes = await db.getAllRecipes();
    expect(allRecipes.length, inserted);

    // Verifică o rețetă eșantion și ingredientele ei
    final first = allRecipes.first;
    final ings = await db.getIngredientsForRecipe(first.id);
    expect(ings, isNotEmpty);
    expect(first.steps, isNotEmpty);

    for (final item in ings) {
      final aisle = LidlAisle.fromKey(item.ingredient.defaultLidlAisle);
      expect(aisle, isNotNull);
      expect(item.recipeIngredient.quantity, greaterThan(0));
    }
  });

  test('saves and reads user preferences', () async {
    final initial = await db.getPreferences();
    expect(initial.onboardingCompleted, isFalse);
    expect(initial.householdSize, 2);

    await db.savePreferences(
      UserPreferencesTableCompanion(
        householdSize: const drift.Value(4),
        dietsJson: drift.Value(jsonEncode(['post_ortodox', 'fara_gluten'])),
        weeklyBudgetRon: const drift.Value(350.0),
        onboardingCompleted: const drift.Value(true),
      ),
    );

    final updated = await db.getPreferences();
    expect(updated.onboardingCompleted, isTrue);
    expect(updated.householdSize, 4);
    expect(updated.diets, containsAll(['post_ortodox', 'fara_gluten']));
    expect(updated.weeklyBudgetRon, 350.0);
  });
}
