import 'package:drift/drift.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/shopping/domain/package_rounder.dart';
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
  /// păstrând produsele adăugate manual, starea de bifat, raionul și bifa „am deja” pentru bazele de cămară.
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

    // Reține starea de bifat, „am deja”, raionul ajustat și prețul confirmat
    final prevChecked = <String, bool>{};
    final prevHaveAtHome = <String, bool>{};
    final prevPrice = <String, double?>{};
    final prevPriceConfirmed = <String, bool>{};
    final prevAisle = <String, String>{};
    for (final item in existingItems) {
      if (item.isManual) continue;
      final k = normalizeRo(item.name);
      prevChecked[k] = item.isChecked;
      prevHaveAtHome[k] = item.haveAtHome;
      prevPrice[k] = item.estimatedPrice;
      prevPriceConfirmed[k] = item.isPriceConfirmed;
      prevAisle[k] = item.lidlAisle;
    }

    await _db.transaction(() async {
      await (_db.delete(_db.shoppingItems)
            ..where(
              (s) => s.mealPlanId.equals(plan.id) & s.isManual.equals(false),
            ))
          .go();

      await _db.batch((batch) {
        for (final g in generated) {
          final k = normalizeRo(g.name);
          final usePrevPrice =
              g.estimatedPrice == null && prevPrice[k] != null;
          batch.insert(
            _db.shoppingItems,
            ShoppingItemsCompanion.insert(
              id: 'sh_${_uuid.v4().substring(0, 10)}',
              mealPlanId: Value(plan.id),
              ingredientId: Value(g.ingredientId),
              name: g.name,
              quantity: g.quantity,
              unit: g.unit,
              neededQuantity: Value(g.neededQuantity),
              neededUnit: Value(g.neededUnit),
              packDescription: Value(g.packDescription),
              isPantryStaple: Value(g.isPantryStaple),
              haveAtHome: Value(prevHaveAtHome[k] ?? g.haveAtHome),
              lidlAisle: Value(prevAisle[k] ?? g.lidlAisle),
              isChecked: Value(prevChecked[k] ?? false),
              estimatedPrice: Value(
                usePrevPrice ? prevPrice[k] : g.estimatedPrice,
              ),
              isPriceConfirmed: Value(
                usePrevPrice
                    ? (prevPriceConfirmed[k] ?? false)
                    : g.isPriceConfirmed,
              ),
              isManual: const Value(false),
              forDate: Value(g.forDate),
            ),
          );
        }
      });
    });

    return generated.length;
  }

  /// Generează o previzualizare rapidă doar pentru o anumită zi.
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

  /// Comută bifa „am deja” pentru produsele din secțiunea „Probabil ai deja acasă”.
  Future<void> toggleHaveAtHome(String itemId, bool currentValue) async {
    await (_db.update(_db.shoppingItems)..where((s) => s.id.equals(itemId)))
        .write(ShoppingItemsCompanion(haveAtHome: Value(!currentValue)));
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

    final cleanUnit = UnitsCatalog.normalizeUnitKey(unit);
    final cleanQty = quantity > 0 ? quantity : 1.0;
    final norm = normalizeRo(cleanName);
    final existingIng = await (_db.select(_db.ingredients)
          ..where((i) => i.normalizedName.equals(norm)))
        .getSingleOrNull();

    String? ingId = existingIng?.id;
    final hasPrice = estimatedPrice != null && estimatedPrice > 0;
    if (hasPrice) {
      ingId ??= canonicalIngredientId(cleanName);
      await _db.into(_db.ingredients).insertOnConflictUpdate(
            IngredientsCompanion(
              id: Value(ingId),
              canonicalName: Value(cleanName),
              normalizedName: Value(norm),
              defaultLidlAisle: Value(lidlAisle),
              defaultUnit: Value(cleanUnit),
              estimatedPrice: Value(estimatedPrice),
              priceReferenceQty: Value(cleanQty),
              priceReferenceUnit: Value(cleanUnit),
              isUserPrice: const Value(true),
              updatedAt: Value(DateTime.now()),
            ),
          );
    }

    final staple = PackageRounder.isPantryStaple(cleanName, lidlAisle);
    await _db.into(_db.shoppingItems).insert(
          ShoppingItemsCompanion.insert(
            id: 'sh_${_uuid.v4().substring(0, 10)}',
            mealPlanId: Value(plan.id),
            ingredientId: Value(ingId),
            name: cleanName,
            quantity: cleanQty,
            unit: cleanUnit,
            neededQuantity: Value(cleanQty),
            neededUnit: Value(cleanUnit),
            isPantryStaple: Value(staple),
            haveAtHome: const Value(false),
            lidlAisle: Value(lidlAisle),
            estimatedPrice: Value(hasPrice ? estimatedPrice : null),
            isPriceConfirmed: Value(hasPrice),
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
    final cleanQty = quantity > 0 ? quantity : 1.0;
    final hasPrice = estimatedPrice != null && estimatedPrice > 0;
    final priceChanged =
        hasPrice && (item.estimatedPrice == null || (item.estimatedPrice! - estimatedPrice).abs() > 0.001);
    final confirmed = hasPrice && (item.isPriceConfirmed || priceChanged || rememberPrice);

    await (_db.update(_db.shoppingItems)..where((s) => s.id.equals(item.id)))
        .write(
      ShoppingItemsCompanion(
        name: Value(name.trim()),
        quantity: Value(cleanQty),
        unit: Value(cleanUnit),
        lidlAisle: Value(lidlAisle),
        estimatedPrice: Value(hasPrice ? estimatedPrice : null),
        isPriceConfirmed: Value(confirmed),
      ),
    );

    if (rememberPrice && hasPrice) {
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
              priceReferenceQty: Value(cleanQty),
              priceReferenceUnit: Value(cleanUnit),
              isUserPrice: const Value(true),
              updatedAt: Value(DateTime.now()),
            ),
          );
    }
  }

  Future<void> deleteItem(String itemId) async {
    await (_db.delete(_db.shoppingItems)..where((s) => s.id.equals(itemId)))
        .go();
  }

  /// Mută toate produsele bifate (din lista principală) în Cămară (`PantryItems`).
  Future<int> moveCheckedToPantry(String mealPlanId) async {
    final checked = await (_db.select(_db.shoppingItems)
          ..where(
            (s) =>
                s.mealPlanId.equals(mealPlanId) &
                s.isChecked.equals(true) &
                s.addedToPantry.equals(false) &
                s.haveAtHome.equals(false),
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
