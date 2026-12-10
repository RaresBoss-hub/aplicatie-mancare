import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/seed_loader.dart';
import 'package:masamea/features/recipes/data/recipe_importer.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';
import 'package:masamea/features/recipes/domain/recipe_filter.dart';

void main() {
  group('RecipeImporter', () {
    test('parses schema.org/Recipe JSON-LD inside @graph', () {
      const sampleHtml = '''
<!doctype html>
<html>
<head>
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@graph": [
    {"@type": "WebPage", "name": "Blog culinar"},
    {
      "@type": "Recipe",
      "name": "Supă cremă de roșii",
      "description": "Simplă și gustoasă",
      "prepTime": "PT10M",
      "cookTime": "PT25M",
      "recipeYield": "4 porții",
      "recipeIngredient": [
        "800 g roșii",
        "2 linguri ulei de măsline",
        "1/2 legătură busuioc"
      ],
      "recipeInstructions": [
        {"@type": "HowToStep", "text": "Coace roșiile timp de 20 minute."},
        {"@type": "HowToStep", "text": "Pasează cu blenderul și servește."}
      ],
      "nutrition": {
        "calories": "210 kcal",
        "proteinContent": "5 g",
        "carbohydrateContent": "22 g",
        "fatContent": "9 g"
      }
    }
  ]
}
</script>
</head>
<body></body>
</html>
''';
      final draft = RecipeImporter.parseHtmlWithJsonLd(
        sampleHtml,
        sourceUrl: 'https://example.com/supa',
      );
      expect(draft, isNotNull);
      expect(draft!.title, 'Supă cremă de roșii');
      expect(draft.prepMinutes, 10);
      expect(draft.cookMinutes, 25);
      expect(draft.defaultServings, 4);
      expect(draft.ingredients.length, 3);
      expect(draft.ingredients[0].quantity, 800);
      expect(draft.ingredients[0].unit, 'g');
      expect(draft.ingredients[1].unit, 'lingura');
      expect(draft.ingredients[2].quantity, closeTo(0.5, 0.01));
      expect(draft.steps.length, 2);
      expect(draft.steps[0].timerSeconds, 1200);
      expect(draft.kcalPerServing, 210);
    });

    test('parses pasted Romanian recipe text with timers and Lidl aisles', () {
      const text = '''Omletă rapidă cu spanac
Ingrediente:
- 4 ouă
- 100 g spanac proaspăt
- 1 lingură unt

Mod de preparare:
1. Călește spanacul în unt timp de 2 minute.
2. Toarnă ouăle bătute și gătește 4 minute la foc mic.''';

      final draft = RecipeImporter.parseFromPastedText(text);
      expect(draft.title, 'Omletă rapidă cu spanac');
      expect(draft.ingredients.length, 3);
      expect(draft.ingredients[0].aisle, 'lactate_oua');
      expect(draft.ingredients[1].aisle, 'legume_fructe');
      expect(draft.steps.length, 2);
      expect(draft.steps[0].timerSeconds, 120);
      expect(draft.steps[1].timerSeconds, 240);
    });
  });

  group('RecipeRepository & Filtering', () {
    late AppDatabase db;
    late RecipeRepository repo;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = RecipeRepository(db);
      final rawJson = await File('assets/data/recipes_ro.json').readAsString();
      await SeedLoader.seedFromJsonString(db, rawJson);
    });

    tearDown(() async => db.close());

    test('creates, updates, rates, cooks, and deletes custom recipe', () async {
      final id = await repo.saveRecipe(
        const RecipeDraft(
          title: 'Pastele mele test',
          prepMinutes: 5,
          cookMinutes: 10,
          defaultServings: 2,
          ingredients: [
            EditableIngredientInput(
              name: 'Paste penne',
              quantity: 200,
              unit: 'g',
              aisle: 'paste_orez_cereale',
            ),
          ],
          steps: [RecipeStepModel(text: 'Fierbe 10 minute.', timerSeconds: 600)],
        ),
      );

      final created = await db.getRecipeById(id);
      expect(created, isNotNull);
      expect(created!.isCustom, isTrue);

      await repo.toggleFavorite(id, false);
      await repo.setRating(id, 5);
      await repo.recordCooked(id, servings: 3);

      final updated = await db.getRecipeById(id);
      expect(updated!.isFavorite, isTrue);
      expect(updated.rating, 5);
      expect(updated.timesCooked, 1);

      await repo.deleteRecipe(id);
      expect(await db.getRecipeById(id), isNull);
    });

    test('filters recipes by diet, ingredient (no diacritics), and max time',
        () async {
      final all = await db.getAllRecipes();
      final ingMap = await repo.getAllRecipeIngredientNamesNormalized();

      final postRapid = applyRecipeFilters(
        recipes: all,
        filter: const RecipeFilterState(
          dietKey: 'post_ortodox',
          maxMinutes: 20,
          sortBy: RecipeSortOption.quickest,
        ),
        normalizedIngredientsByRecipe: ingMap,
      );
      expect(postRapid, isNotEmpty);
      for (final r in postRapid) {
        expect(r.dietTags, contains('post_ortodox'));
        expect(r.totalMinutes, lessThanOrEqualTo(20));
      }

      final withCiup = applyRecipeFilters(
        recipes: all,
        filter: const RecipeFilterState(ingredientQuery: 'ciuperci'),
        normalizedIngredientsByRecipe: ingMap,
      );
      expect(withCiup, isNotEmpty);
      for (final r in withCiup) {
        expect(
          ingMap[r.id]!.any((i) => i.contains('ciuperci')),
          isTrue,
        );
      }
    });
  });
}
