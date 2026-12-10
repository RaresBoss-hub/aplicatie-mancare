import 'package:drift/drift.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/shopping/domain/shopping_list_generator.dart';
import 'package:uuid/uuid.dart';

class ShoppingRepository {
  ShoppingRepository(this._db, this._plannerRepo);

  final AppDatabase _db;
  final PlannerRepository _plannerRepo;
  static const _uuid = Uuid();

  Stream<List<ShoppingItem>> watchItemsForPlan(String mealPlanId) {
    return (_db.select(_db.shoppingItems)
          ..where((s) => s.mealPlanId.equals(mealPlanId)))
        .watch()
        .map((items) {
      final sorted = items.toList()
        ..sort((a, b) {
          final orderA = LidlAisle.fromKey(a.lidlAisle).order;
          final orderB = LidlAisle.fromKey(b.lidlAisle).order;
          final cmp = orderA.compareTo(orderB);
          if (cmp != 0) return cmp;
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });
      return sorted;
    });
  }

  /// Sincronizează lista de cumpărături cu planul săptămânal curent (sau doar pentru [filterDate]),
  /// păstrând produsele adăugate manual și starea de bifat pentru ingredientele deja bifate.
  Future<int> regenerateFromPlan({
    required DateTime weekStart,
    DateTime? filterDate,
  }) async {
    final plan = await _plannerRepo.getOrCreatePlanForWeek(weekStart);
    final meals = await _plannerRepo.getMealsForWeek(weekStart);
    final recipeIds =
        meals.map((m) => m.meal.recipeId).whereType<String>().toSet();
    final ingsByRecipe = await _db.getIngredientsForRecipes(recipeIds);
    final pantry = await _db.select(_db.pantryItems).get();

    final generated = ShoppingListGenerator.generate(
      meals: meals,
      ingredientsByRecipe: ingsByRecipe,
      pantryItems: pantry,
      filterDate: filterDate,
    );

    final existingItems = await (_db.select(_db.shoppingItems)
          ..where((s) => s.mealPlanId.equals(plan.id)))
        .get();

    // Reține starea de bifat, raionul ajustat și prețul introdus manual
    final prevChecked = <String, bool>{};
    final prevPrice = <String, double?>{};
    final prevAisle = <String, String>{};
    for (final item in existingItems) {
      if (item.isManual) continue;
      final k = normalizeRo(item.name);
      prevChecked[k] = item.isChecked;
      prevPrice[k] = item.estimatedPrice;
      prevAisle[k] = item.lidlAisle;
    }

    await _db.transaction(() async {
      // Șterge doar articolele auto-generate (păstrează cele manuale)
      await (_db.delete(_db.shoppingItems)
            ..where(
              (s) => s.mealPlanId.equals(plan.id) & s.isManual.equals(false),
            ))
          .go();

      await _db.batch((batch) {
        for (final g in generated) {
          final k = normalizeRo(g.name);
          batch.insert(
            _db.shoppingItems,
            ShoppingItemsCompanion.insert(
              id: 'sh_${_uuid.v4().substring(0, 10)}',
              mealPlanId: Value(plan.id),
              ingredientId: Value(g.ingredientId),
              name: g.name,
              quantity: g.quantity,
              unit: g.unit,
              lidlAisle: Value(prevAisle[k] ?? g.lidlAisle),
              isChecked: Value(prevChecked[k] ?? false),
              estimatedPrice: Value(g.estimatedPrice ?? prevPrice[k]),
              isManual: const Value(false),
              forDate: Value(g.forDate),
            ),
          );
        }
      });
    });

    return generated.length;
  }

  /// Generează o previzualizare rapidă doar pentru o anumită zi (fără a pierde lista săptămânii).
  Future<List<AggregatedShoppingEntry>> computeForSingleDay({
    required DateTime weekStart,
    required DateTime day,
  }) async {
    final meals = await _plannerRepo.getMealsForWeek(weekStart);
    final recipeIds =
        meals.map((m) => m.meal.recipeId).whereType<String>().toSet();
    final ingsByRecipe = await _db.getIngredientsForRecipes(recipeIds);
    final pantry = await _db.select(_db.pantryItems).get();

    return ShoppingListGenerator.generate(
      meals: meals,
      ingredientsByRecipe: ingsByRecipe,
      pantryItems: pantry,
      filterDate: dateOnly(day),
    );
  }

  Future<void> toggleChecked(String itemId, bool currentValue) async {
    await (_db.update(_db.shoppingItems)..where((s) => s.id.equals(itemId)))
        .write(ShoppingItemsCompanion(isChecked: Value(!currentValue)));
  }

  Future<void> addManualItem({
    required DateTime weekStart,
    required String name,
    required double quantity,
    required String unit,
    required String lidlAisle,
    double? estimatedPrice,
  }) async {
    final plan = await _plannerRepo.getOrCreatePlanForWeek(weekStart);
    final cleanName = name.trim();
    if (cleanName.isEmpty) return;

    final norm = normalizeRo(cleanName);
    final existingIng = await (_db.select(_db.ingredients)
          ..where((i) => i.normalizedName.equals(norm)))
        .getSingleOrNull();

    // Memorează prețul dacă a fost introdus
    String? ingId = existingIng?.id;
    if (estimatedPrice != null && estimatedPrice > 0) {
      ingId ??= canonicalIngredientId(cleanName);
      await _db.into(_db.ingredients).insertOnConflictUpdate(
            IngredientsCompanion(
              id: Value(ingId),
              canonicalName: Value(cleanName),
              normalizedName: Value(norm),
              defaultLidlAisle: Value(lidlAisle),
              defaultUnit: Value(UnitsCatalog.normalizeUnitKey(unit)),
              estimatedPrice: Value(estimatedPrice),
              priceReferenceQty: Value(quantity),
              priceReferenceUnit: Value(UnitsCatalog.normalizeUnitKey(unit)),
              updatedAt: Value(DateTime.now()),
            ),
          );
    }

    await _db.into(_db.shoppingItems).insert(
          ShoppingItemsCompanion.insert(
            id: 'sh_${_uuid.v4().substring(0, 10)}',
            mealPlanId: Value(plan.id),
            ingredientId: Value(ingId),
            name: cleanName,
            quantity: quantity > 0 ? quantity : 1,
            unit: UnitsCatalog.normalizeUnitKey(unit),
            lidlAisle: Value(lidlAisle),
            estimatedPrice: Value(estimatedPrice),
            isManual: const Value(true),
          ),
        );
  }

  Future<void> updateItem({
    required ShoppingItem item,
    required String name,
    required double quantity,
    required String unit,
    required String lidlAisle,
    required double? estimatedPrice,
    bool rememberPrice = true,
  }) async {
    final cleanUnit = UnitsCatalog.normalizeUnitKey(unit);
    await (_db.update(_db.shoppingItems)..where((s) => s.id.equals(item.id)))
        .write(
      ShoppingItemsCompanion(
        name: Value(name.trim()),
        quantity: Value(quantity > 0 ? quantity : 1),
        unit: Value(cleanUnit),
        lidlAisle: Value(lidlAisle),
        estimatedPrice: Value(estimatedPrice),
      ),
    );

    if (rememberPrice && estimatedPrice != null && estimatedPrice > 0) {
      final norm = normalizeRo(name);
      final targetIngId = item.ingredientId ?? canonicalIngredientId(name);
      final existingIng = await (_db.select(_db.ingredients)
            ..where((i) => i.normalizedName.equals(norm)))
          .getSingleOrNull();

      await _db.into(_db.ingredients).insertOnConflictUpdate(
            IngredientsCompanion(
              id: Value(existingIng?.id ?? targetIngId),
              canonicalName: Value(name.trim()),
              normalizedName: Value(norm),
              defaultLidlAisle: Value(lidlAisle),
              defaultUnit: Value(cleanUnit),
              estimatedPrice: Value(estimatedPrice),
              priceReferenceQty: Value(quantity > 0 ? quantity : 1),
              priceReferenceUnit: Value(cleanUnit),
              updatedAt: Value(DateTime.now()),
            ),
          );
    }
  }

  Future<void> deleteItem(String itemId) async {
    await (_db.delete(_db.shoppingItems)..where((s) => s.id.equals(itemId)))
        .go();
  }

  /// Mută toate produsele bifate în Cămară (`PantryItems`), adunând cantitatea
  /// dacă produsul există deja în cămară.
  Future<int> moveCheckedToPantry(String mealPlanId) async {
    final checked = await (_db.select(_db.shoppingItems)
          ..where(
            (s) =>
                s.mealPlanId.equals(mealPlanId) &
                s.isChecked.equals(true) &
                s.addedToPantry.equals(false),
          ))
        .get();
    if (checked.isEmpty) return 0;

    final existingPantry = await _db.select(_db.pantryItems).get();
    final now = DateTime.now();

    await _db.transaction(() async {
      for (final item in checked) {
        final norm = normalizeRo(item.name);
        PantryItem? match;
        for (final p in existingPantry) {
          if ((item.ingredientId != null && p.ingredientId == item.ingredientId) ||
              p.normalizedName == norm) {
            match = p;
            break;
          }
        }

        if (match != null) {
          final summed = UnitsCatalog.addQuantities(
            match.quantity,
            match.unit,
            item.quantity,
            item.unit,
          );
          if (summed != null) {
            await (_db.update(_db.pantryItems)
                  ..where((p) => p.id.equals(match!.id)))
                .write(
              PantryItemsCompanion(
                quantity: Value(summed.quantity),
                unit: Value(summed.unit),
                updatedAt: Value(now),
              ),
            );
          } else {
            await _insertPantryItem(item, norm, now);
          }
        } else {
          await _insertPantryItem(item, norm, now);
        }

        await (_db.update(_db.shoppingItems)
              ..where((s) => s.id.equals(item.id)))
            .write(const ShoppingItemsCompanion(addedToPantry: Value(true)));
      }
    });

    return checked.length;
  }

  Future<void> _insertPantryItem(
    ShoppingItem item,
    String norm,
    DateTime now,
  ) async {
    await _db.into(_db.pantryItems).insert(
          PantryItemsCompanion.insert(
            id: 'pan_${_uuid.v4().substring(0, 10)}',
            ingredientId: Value(item.ingredientId),
            name: item.name,
            normalizedName: norm,
            quantity: item.quantity,
            unit: item.unit,
            lidlAisle: Value(item.lidlAisle),
            addedAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }
}
