import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';
import 'package:masamea/features/shopping/data/shopping_exporter.dart';
import 'package:masamea/features/shopping/data/shopping_repository.dart';
import 'package:masamea/features/shopping/domain/shopping_list_generator.dart';

void main() {
  late AppDatabase db;
  late RecipeRepository recipeRepo;
  late PlannerRepository plannerRepo;
  late ShoppingRepository shoppingRepo;

  setUp(() async {
    await initializeDateFormatting('ro_RO');
    db = AppDatabase.forTesting(NativeDatabase.memory());
    recipeRepo = RecipeRepository(db);
    plannerRepo = PlannerRepository(db);
    shoppingRepo = ShoppingRepository(db, plannerRepo);
  });

  tearDown(() async => db.close());

  test('merges ingredients with unit conversions, scales servings, skips leftovers',
      () async {
    final r1Id = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Rețeta A',
        defaultServings: 2,
        ingredients: [
          EditableIngredientInput(
            name: 'Ceapă',
            quantity: 200,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
          EditableIngredientInput(
            name: 'Cartofi',
            quantity: 700,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
          EditableIngredientInput(
            name: 'Piept de pui',
            quantity: 400,
            unit: 'g',
            aisle: 'carne_mezeluri',
          ),
        ],
      ),
    );
    final r2Id = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Rețeta B',
        defaultServings: 2,
        ingredients: [
          EditableIngredientInput(
            name: 'Ceapă',
            quantity: 300,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
          EditableIngredientInput(
            name: 'Cartofi',
            quantity: 500,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
          EditableIngredientInput(
            name: 'Lapte',
            quantity: 500,
            unit: 'ml',
            aisle: 'lactate_oua',
          ),
        ],
      ),
    );

    final monday = DateTime(2026, 12, 7);
    final tuesday = DateTime(2026, 12, 8);
    await plannerRepo.addManualRecipe(
      date: monday,
      mealType: 'pranz',
      recipeId: r1Id,
      servings: 2,
    );
    // Resturi pentru marți: NU trebuie să dubleze cantitățile
    await plannerRepo.addManualRecipe(
      date: tuesday,
      mealType: 'pranz',
      recipeId: r1Id,
      servings: 2,
      isLeftover: true,
    );
    // Rețeta B pentru marți cină cu 4 porții (scalare 2x -> 600g ceapă, 1000g cartofi, 1000ml lapte)
    await plannerRepo.addManualRecipe(
      date: tuesday,
      mealType: 'cina',
      recipeId: r2Id,
      servings: 4,
    );
    // Masă în oraș: 0 ingrediente
    await plannerRepo.addDiningOut(date: monday, mealType: 'cina');

    final meals = await plannerRepo.getMealsForWeek(monday);
    final ings = await db.getIngredientsForRecipes([r1Id, r2Id]);

    final list = ShoppingListGenerator.generate(
      meals: meals,
      ingredientsByRecipe: ings,
      pantryItems: const [],
    );

    // Verifică ordinea raioanelor Lidl: legume_fructe (1) -> lactate_oua (3) -> carne_mezeluri (4)
    final aisleOrders =
        list.map((e) => LidlAisle.fromKey(e.lidlAisle).order).toList();
    expect(aisleOrders, orderedEquals([...aisleOrders]..sort()));

    final ceapa = list.firstWhere((e) => e.name == 'Ceapă');
    expect(ceapa.neededQuantity, 800); // 200g (r1) + 600g (r2 x2)
    expect(ceapa.neededUnit, 'g');
    expect(ceapa.quantity, closeTo(1.0, 0.01)); // rotunjit la 250g -> 1 kg
    expect(ceapa.unit, 'kg');

    final cartofi = list.firstWhere((e) => e.name == 'Cartofi');
    expect(cartofi.neededQuantity, closeTo(1.7, 0.01)); // 700g + 1000g = 1.7 kg
    expect(cartofi.neededUnit, 'kg');
    expect(cartofi.quantity, closeTo(2.0, 0.01)); // rotunjit la 500g -> 2 kg
    expect(cartofi.unit, 'kg');

    final lapte = list.firstWhere((e) => e.name == 'Lapte');
    expect(lapte.quantity, closeTo(1.0, 0.01)); // 500ml x2 = 1 l
    expect(lapte.unit, 'l');

    final pui = list.firstWhere((e) => e.name == 'Piept de pui');
    expect(pui.quantity, 400); // resturile nu au dublat!

    // Filtru doar pentru luni
    final mondayOnly = ShoppingListGenerator.generate(
      meals: meals,
      ingredientsByRecipe: ings,
      pantryItems: const [],
      filterDate: monday,
    );
    expect(mondayOnly.any((e) => e.name == 'Lapte'), isFalse);
    expect(mondayOnly.firstWhere((e) => e.name == 'Ceapă').neededQuantity, 200);
    expect(mondayOnly.firstWhere((e) => e.name == 'Ceapă').quantity, 250);
  });

  test('subtracts pantry items accurately (partial & full removal)', () async {
    final rId = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Test cămară',
        defaultServings: 2,
        ingredients: [
          EditableIngredientInput(
            name: 'Ceapă',
            quantity: 500,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
          EditableIngredientInput(
            name: 'Orez basmati',
            quantity: 300,
            unit: 'g',
            aisle: 'paste_orez_cereale',
          ),
        ],
      ),
    );
    final monday = DateTime(2026, 12, 7);
    await plannerRepo.addManualRecipe(
      date: monday,
      mealType: 'pranz',
      recipeId: rId,
      servings: 2,
    );
    final meals = await plannerRepo.getMealsForWeek(monday);
    final ings = await db.getIngredientsForRecipes([rId]);

    final pantry = [
      PantryItem(
        id: 'p1',
        ingredientId: null,
        name: 'Ceapă',
        normalizedName: 'ceapa',
        quantity: 200,
        unit: 'g',
        lidlAisle: 'legume_fructe',
        expiryDate: null,
        addedAt: monday,
        updatedAt: monday,
      ),
      PantryItem(
        id: 'p2',
        ingredientId: null,
        name: 'Orez basmati',
        normalizedName: 'orez basmati',
        quantity: 1,
        unit: 'kg',
        lidlAisle: 'paste_orez_cereale',
        expiryDate: null,
        addedAt: monday,
        updatedAt: monday,
      ),
    ];

    final list = ShoppingListGenerator.generate(
      meals: meals,
      ingredientsByRecipe: ings,
      pantryItems: pantry,
    );

    // Orezul e acoperit 100% (1 kg >= 300 g) -> dispare din listă
    expect(list.any((e) => e.name == 'Orez basmati'), isFalse);
    // Ceapa scade de la 500g la 300g necesar (rotunjit la 500g de cumpărat)
    final ceapa = list.single;
    expect(ceapa.name, 'Ceapă');
    expect(ceapa.neededQuantity, 300);
    expect(ceapa.neededUnit, 'g');
    expect(ceapa.quantity, 500);
    expect(ceapa.unit, 'g');
  });

  test('remembers manual prices, moves checked items to pantry, exports text & PDF',
      () async {
    final rId = await recipeRepo.saveRecipe(
      const RecipeDraft(
        title: 'Test preț & cămară',
        defaultServings: 2,
        ingredients: [
          EditableIngredientInput(
            name: 'Roșii',
            quantity: 500,
            unit: 'g',
            aisle: 'legume_fructe',
          ),
        ],
      ),
    );
    final monday = DateTime(2026, 12, 7);
    await plannerRepo.addManualRecipe(
      date: monday,
      mealType: 'cina',
      recipeId: rId,
      servings: 2,
    );

    await shoppingRepo.regenerateFromPlan(weekStart: monday);
    final plan = await plannerRepo.getOrCreatePlanForWeek(monday);
    final items = await (db.select(db.shoppingItems)
          ..where((s) => s.mealPlanId.equals(plan.id)))
        .get();
    expect(items.length, 1);

    // Introdu preț manual 8.50 lei pentru 500 g și memorează
    await shoppingRepo.updateItem(
      item: items.single,
      name: items.single.name,
      quantity: 500,
      unit: 'g',
      lidlAisle: 'legume_fructe',
      estimatedPrice: 8.50,
      rememberPrice: true,
    );

    // Regenerează -> prețul memorat se păstrează automat!
    await shoppingRepo.regenerateFromPlan(weekStart: monday);
    final afterRegen = await (db.select(db.shoppingItems)
          ..where((s) => s.mealPlanId.equals(plan.id)))
        .get();
    expect(afterRegen.single.estimatedPrice, closeTo(8.50, 0.01));

    // Export text & PDF
    final plain = ShoppingExporter.formatAsPlainText(
      items: afterRegen,
      weekStart: monday,
    );
    expect(plain, contains('Roșii'));
    expect(plain, contains('LEGUME ȘI FRUCTE'));
    final pdfBytes = await ShoppingExporter.buildPdfBytes(
      items: afterRegen,
      weekStart: monday,
      weeklyBudgetRon: 300,
    );
    expect(pdfBytes.length, greaterThan(500));

    // Bifează și mută în cămară („Am cumpărat”)
    await shoppingRepo.toggleChecked(afterRegen.single.id, false);
    final moved = await shoppingRepo.moveCheckedToPantry(plan.id);
    expect(moved, 1);

    final pantryRows = await db.select(db.pantryItems).get();
    expect(pantryRows.length, 1);
    expect(pantryRows.single.name, 'Roșii');
    expect(pantryRows.single.quantity, 500);
  });
}
