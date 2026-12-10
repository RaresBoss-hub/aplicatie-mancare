import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';

class AggregatedShoppingEntry {
  const AggregatedShoppingEntry({
    required this.ingredientId,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.lidlAisle,
    this.estimatedPrice,
    this.forDate,
  });

  final String? ingredientId;
  final String name;
  final double quantity;
  final String unit;
  final String lidlAisle;
  final double? estimatedPrice;
  final DateTime? forDate;
}

class ShoppingListGenerator {
  /// Generează lista agregată de cumpărături din [meals]:
  /// - Scalează cantitățile după `meal.servings / recipe.defaultServings`.
  /// - Ignoră mesele `isLeftover` (ingredientele sunt deja incluse în masa sursă)
  ///   și mesele fără rețetă („Masă în oraș / fără gătit”).
  /// - Opțional filtrează doar mesele dintr-o anumită zi ([filterDate]).
  /// - Unește ingredientele identice și convertește unitățile compatibile (g↔kg, ml↔l, lgț↔lg).
  /// - Scade cantitățile deja existente în [pantryItems].
  /// - Ordonează rezultatul exact după ordinea celor 12 raioane Lidl.
  static List<AggregatedShoppingEntry> generate({
    required List<PlannedMealWithRecipe> meals,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required List<PantryItem> pantryItems,
    DateTime? filterDate,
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
            // Fallback cu cheie distinctă pe unitate dacă dimensiunile diferă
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

        // Consumă din pool-ul de cămară doar cât am folosit efectiv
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

      // Normalizează frumos cantitatea finală (ex. 1200 g -> 1.2 kg)
      final u = UnitsCatalog.resolve(remainingUnit);
      final normalized = (u.dimension == UnitDimension.mass ||
              u.dimension == UnitDimension.volume)
          ? UnitsCatalog.normalizeDisplay(
              remainingQty * u.toBaseFactor,
              u.dimension,
              preferredUnit: u.key,
            )
          : (quantity: _round2(remainingQty), unit: u.key);

      final price = _estimatePrice(
        bucket: bucket,
        qty: normalized.quantity,
        unit: normalized.unit,
      );

      results.add(
        AggregatedShoppingEntry(
          ingredientId: bucket.ingredientId,
          name: bucket.name,
          quantity: normalized.quantity,
          unit: normalized.unit,
          lidlAisle: bucket.lidlAisle,
          estimatedPrice: price,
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

  static double? _estimatePrice({
    required _IngredientBucket bucket,
    required double qty,
    required String unit,
  }) {
    final basePrice = bucket.estimatedPrice;
    if (basePrice == null || basePrice <= 0) return null;
    if (bucket.priceReferenceQty != null &&
        bucket.priceReferenceQty! > 0 &&
        bucket.priceReferenceUnit != null) {
      final converted = UnitsCatalog.convert(
        qty,
        unit,
        bucket.priceReferenceUnit!,
      );
      if (converted != null) {
        return _round2(basePrice * (converted / bucket.priceReferenceQty!));
      }
    }
    return _round2(basePrice);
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
