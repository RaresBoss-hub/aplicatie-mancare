import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/shopping/domain/cost_calculator.dart';
import 'package:masamea/features/shopping/domain/package_rounder.dart';

class AggregatedShoppingEntry {
  const AggregatedShoppingEntry({
    required this.ingredientId,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.lidlAisle,
    required this.neededQuantity,
    required this.neededUnit,
    this.packDescription,
    this.isPantryStaple = false,
    this.haveAtHome = false,
    this.estimatedPrice,
    this.isPriceConfirmed = false,
    this.forDate,
  });

  final String? ingredientId;
  final String name;

  /// Cantitatea rotunjită de cumpărat (la pachet/bucată reală din Lidl).
  final double quantity;
  final String unit;

  /// Cantitatea exactă necesară din rețete (după scăderea cămării).
  final double neededQuantity;
  final String neededUnit;

  /// Detaliu pachet (ex. „2 cofraje × 10”, „1 cutie × 500 ml”).
  final String? packDescription;

  final String lidlAisle;

  /// True pentru condimente, uleiuri, sare, piper, muștar, sos de soia etc.
  final bool isPantryStaple;

  /// True când utilizatorul are deja produsul de bază acasă (nu intră în cost sau lista principală).
  final bool haveAtHome;

  /// Costul pe pachet(e) întregi de cumpărat.
  final double? estimatedPrice;

  /// True doar dacă prețul provine din preț introdus/confirmat de utilizator.
  final bool isPriceConfirmed;

  final DateTime? forDate;

  bool get countsInMainList => !(isPantryStaple && haveAtHome);
}

class ShoppingListGenerator {
  /// Generează lista agregată de cumpărături din [meals]:
  /// - Scalează cantitățile după `(meal.servings * meal.servingsScale) / recipe.defaultServings`.
  /// - Ignoră mesele `isLeftover` și mesele fără rețetă.
  /// - Unește ingredientele identice și convertește unitățile compatibile (g↔kg, ml↔l, lgț↔lg).
  /// - Scade cantitățile deja existente în [pantryItems].
  /// - Rotunjește fiecare produs la pachetul real din Lidl (ouă la 6/10/12/20, carne la 100g,
  ///   legume/fructe la bucăți întregi, condimente/ulei la 1 borcan/sticlă) păstrând și cantitatea necesară.
  /// - Calculează costul pe pachete întregi (preț confirmat de utilizator cu prioritate, altfel orientativ).
  /// - Ordonează rezultatul exact după ordinea celor 12 raioane Lidl.
  static List<AggregatedShoppingEntry> generate({
    required List<PlannedMealWithRecipe> meals,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required List<PantryItem> pantryItems,
    DateTime? filterDate,
    bool defaultStaplesHaveAtHome = true,
  }) {
    final buckets = <String, _IngredientBucket>{};

    for (final entry in meals) {
      final meal = entry.meal;
      final recipe = entry.recipe;
      if (recipe == null || meal.isLeftover) continue;
      if (filterDate != null && !isSameDay(meal.date, filterDate)) continue;

      final ings = ingredientsByRecipe[recipe.id] ?? const [];
      final scale = (meal.servings * meal.servingsScale) /
          (recipe.defaultServings > 0 ? recipe.defaultServings : 1);

      for (final item in ings) {
        final ri = item.recipeIngredient;
        final ing = item.ingredient;
        final scaledQty = ri.quantity * scale;
        if (scaledQty <= 0) continue;

        final unit = UnitsCatalog.resolve(ri.unit);
        final dimKey = _dimensionGroupKey(unit);
        final bucketKey = '${ing.normalizedName}::$dimKey';

        final existing = buckets[bucketKey];
        if (existing == null) {
          buckets[bucketKey] = _IngredientBucket(
            ingredientId: ing.id,
            normalizedName: ing.normalizedName,
            name: ing.canonicalName,
            lidlAisle: ing.defaultLidlAisle,
            quantity: scaledQty,
            unit: unit.key,
            estimatedPrice: ing.estimatedPrice,
            priceReferenceQty: ing.priceReferenceQty,
            priceReferenceUnit: ing.priceReferenceUnit,
            isUserPrice: ing.isUserPrice,
          );
        } else {
          final summed = UnitsCatalog.addQuantities(
            existing.quantity,
            existing.unit,
            scaledQty,
            unit.key,
          );
          if (summed != null) {
            existing.quantity = summed.quantity;
            existing.unit = summed.unit;
          } else {
            final altKey = '${ing.normalizedName}::${unit.key}';
            final alt = buckets[altKey];
            if (alt == null) {
              buckets[altKey] = _IngredientBucket(
                ingredientId: ing.id,
                normalizedName: ing.normalizedName,
                name: ing.canonicalName,
                lidlAisle: ing.defaultLidlAisle,
                quantity: scaledQty,
                unit: unit.key,
                estimatedPrice: ing.estimatedPrice,
                priceReferenceQty: ing.priceReferenceQty,
                priceReferenceUnit: ing.priceReferenceUnit,
                isUserPrice: ing.isUserPrice,
              );
            } else {
              alt.quantity += scaledQty;
            }
          }
        }
      }
    }

    // Scade produsele deja existente în cămară (cu conversii de unități)
    final pantryPool = pantryItems
        .where((p) => p.quantity > 0)
        .map(
          (p) => _PantryAvailable(
            normalizedName: normalizeRo(p.name),
            ingredientId: p.ingredientId,
            quantity: p.quantity,
            unit: UnitsCatalog.normalizeUnitKey(p.unit),
          ),
        )
        .toList();

    final results = <AggregatedShoppingEntry>[];
    for (final bucket in buckets.values) {
      var remainingQty = bucket.quantity;
      var remainingUnit = bucket.unit;

      for (final p in pantryPool) {
        if (p.quantity <= 0 || remainingQty <= 0) continue;
        final matches = (p.ingredientId != null &&
                p.ingredientId == bucket.ingredientId) ||
            p.normalizedName == bucket.normalizedName;
        if (!matches) continue;

        final sub = UnitsCatalog.subtractQuantities(
          remainingQty,
          remainingUnit,
          p.quantity,
          p.unit,
        );
        if (sub == null) continue;

        final usedFromPantry = UnitsCatalog.convert(
          remainingQty,
          remainingUnit,
          p.unit,
        );
        if (usedFromPantry != null) {
          p.quantity = (p.quantity - usedFromPantry).clamp(0, double.infinity);
        }

        remainingQty = sub.quantity;
        remainingUnit = sub.unit;
      }

      if (remainingQty <= 0.001) continue;

      // Normalizează cantitatea necesară (ex. 1200 g -> 1.2 kg)
      final u = UnitsCatalog.resolve(remainingUnit);
      final normalizedNeeded = (u.dimension == UnitDimension.mass ||
              u.dimension == UnitDimension.volume)
          ? UnitsCatalog.normalizeDisplay(
              remainingQty * u.toBaseFactor,
              u.dimension,
              preferredUnit: u.key,
            )
          : (quantity: _round2(remainingQty), unit: u.key);

      // Rotunjește la pachetul real din Lidl
      final rounded = PackageRounder.round(
        name: bucket.name,
        neededQty: normalizedNeeded.quantity,
        neededUnit: normalizedNeeded.unit,
        lidlAisle: bucket.lidlAisle,
      );

      // Calculează prețul pe pachete întregi (rotunjite!)
      final resolvedPrice = CostCalculator.resolvePackagePrice(
        name: bucket.name,
        qty: rounded.buyQty,
        unit: rounded.buyUnit,
        lidlAisle: bucket.lidlAisle,
        dbEstimatedPrice: bucket.estimatedPrice,
        dbRefQty: bucket.priceReferenceQty,
        dbRefUnit: bucket.priceReferenceUnit,
        dbIsUserPrice: bucket.isUserPrice,
      );

      results.add(
        AggregatedShoppingEntry(
          ingredientId: bucket.ingredientId,
          name: bucket.name,
          quantity: rounded.buyQty,
          unit: rounded.buyUnit,
          neededQuantity: rounded.neededQty,
          neededUnit: rounded.neededUnit,
          packDescription: rounded.packDescription,
          lidlAisle: bucket.lidlAisle,
          isPantryStaple: rounded.isPantryStaple,
          haveAtHome: rounded.isPantryStaple && defaultStaplesHaveAtHome,
          estimatedPrice: resolvedPrice?.priceRon,
          isPriceConfirmed: resolvedPrice?.isConfirmed ?? false,
          forDate: filterDate != null ? dateOnly(filterDate) : null,
        ),
      );
    }

    // Ordonează exact după ordinea celor 12 raioane Lidl, apoi alfabetic
    results.sort((a, b) {
      final orderA = LidlAisle.fromKey(a.lidlAisle).order;
      final orderB = LidlAisle.fromKey(b.lidlAisle).order;
      final cmp = orderA.compareTo(orderB);
      if (cmp != 0) return cmp;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    return results;
  }

  /// Costul total al listei (pachete întregi), excluzând bazele de cămară bifate „am deja”.
  static double computeMainListCost(List<AggregatedShoppingEntry> entries) {
    var sum = 0.0;
    for (final e in entries) {
      if (!e.countsInMainList) continue;
      sum += e.estimatedPrice ?? 0.0;
    }
    return _round2(sum);
  }

  static String _dimensionGroupKey(MeasurementUnit unit) {
    if (unit.dimension == UnitDimension.mass) return 'mass';
    if (unit.dimension == UnitDimension.volume) return 'volume';
    return unit.key;
  }

  static double _round2(double v) => (v * 100).round() / 100;
}

class _IngredientBucket {
  _IngredientBucket({
    required this.ingredientId,
    required this.normalizedName,
    required this.name,
    required this.lidlAisle,
    required this.quantity,
    required this.unit,
    this.estimatedPrice,
    this.priceReferenceQty,
    this.priceReferenceUnit,
    this.isUserPrice = false,
  });

  final String ingredientId;
  final String normalizedName;
  final String name;
  final String lidlAisle;
  double quantity;
  String unit;
  final double? estimatedPrice;
  final double? priceReferenceQty;
  final String? priceReferenceUnit;
  final bool isUserPrice;
}

class _PantryAvailable {
  _PantryAvailable({
    required this.normalizedName,
    required this.ingredientId,
    required this.quantity,
    required this.unit,
  });

  final String normalizedName;
  final String? ingredientId;
  double quantity;
  final String unit;
}
