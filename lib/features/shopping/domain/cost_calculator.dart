import 'package:masamea/core/constants/lidl_reference_prices.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/features/shopping/domain/package_rounder.dart';

/// Cost estimat pentru o rețetă (pe porție și per 100g proteine).
class RecipeCostBreakdown {
  const RecipeCostBreakdown({
    required this.totalRecipeCost,
    required this.costPerServing,
    required this.costPer100gProtein,
    required this.unconfirmedCount,
    required this.totalPricedCount,
  });

  final double totalRecipeCost;
  final double costPerServing;
  final double? costPer100gProtein;
  final int unconfirmedCount;
  final int totalPricedCount;

  bool get hasUnconfirmedPrices => unconfirmedCount > 0;
}

/// Rezultat preț calculat pentru un produs din listă sau rețetă.
class ResolvedPrice {
  const ResolvedPrice({
    required this.priceRon,
    required this.isConfirmed,
  });

  final double priceRon;
  final bool isConfirmed;
}

class CostCalculator {
  /// Calculează prețul pentru o cantitate [qty] / [unit] a unui ingredient,
  /// folosind cu prioritate prețul introdus de utilizator (`isUserPrice == true`),
  /// apoi prețul salvat în DB, apoi tabelul local de prețuri orientative Lidl.
  static ResolvedPrice? resolvePackagePrice({
    required String name,
    required double qty,
    required String unit,
    required String lidlAisle,
    double? dbEstimatedPrice,
    double? dbRefQty,
    String? dbRefUnit,
    bool dbIsUserPrice = false,
  }) {
    if (qty <= 0) return null;

    // 1. Preț din DB (confirmat de utilizator sau deja salvat)
    if (dbEstimatedPrice != null && dbEstimatedPrice > 0) {
      final scaled = _scalePrice(
        basePrice: dbEstimatedPrice,
        qty: qty,
        unit: unit,
        refQty: dbRefQty,
        refUnit: dbRefUnit,
      );
      if (scaled != null) {
        return ResolvedPrice(priceRon: _round2(scaled), isConfirmed: dbIsUserPrice);
      }
    }

    // 2. Fallback: tabel local orientativ Lidl (întotdeauna marcat neconfirmat)
    final ref = LidlReferencePrices.lookup(name);
    if (ref == null) return null;
    final scaled = _scalePrice(
      basePrice: ref.priceRon,
      qty: qty,
      unit: unit,
      refQty: ref.refQty,
      refUnit: ref.refUnit,
    );
    if (scaled == null) return null;
    return ResolvedPrice(priceRon: _round2(scaled), isConfirmed: false);
  }

  /// Calculează costul proporțional al unei rețete (pe porție & per 100g proteine).
  /// Pentru condimente/uleiuri folosite în cantități mici într-o rețetă, estimează
  /// fracțiunea proporțională din sticlă/borcan (~1 sticlă = 500 ml, ~1 borcan = 30 lingurițe).
  static RecipeCostBreakdown estimateRecipeCost({
    required int defaultServings,
    required double proteinPerServing,
    required List<RecipeIngredientWithDetails> ingredients,
  }) {
    var totalCost = 0.0;
    var unconfirmed = 0;
    var priced = 0;

    for (final item in ingredients) {
      final ri = item.recipeIngredient;
      final ing = item.ingredient;
      final isStaple =
          PackageRounder.isPantryStaple(ing.canonicalName, ing.defaultLidlAisle);

      double? itemCost;
      var confirmed = false;

      if (isStaple) {
        // Estimează fracțiunea consumată dintr-o sticlă/borcan
        final resolvedPack = resolvePackagePrice(
          name: ing.canonicalName,
          qty: 1,
          unit: ing.priceReferenceUnit ?? 'borcan',
          lidlAisle: ing.defaultLidlAisle,
          dbEstimatedPrice: ing.estimatedPrice,
          dbRefQty: ing.priceReferenceQty,
          dbRefUnit: ing.priceReferenceUnit,
          dbIsUserPrice: ing.isUserPrice,
        );
        if (resolvedPack != null) {
          confirmed = resolvedPack.isConfirmed;
          final u = UnitsCatalog.resolve(ri.unit);
          if (u.dimension == UnitDimension.volume) {
            final ml = ri.quantity * u.toBaseFactor;
            // O sticlă medie = 500 ml, un borcan de condiment ≈ 150 ml (30 lingurițe)
            final packMl =
                (ing.priceReferenceUnit == 'sticla') ? 500.0 : 150.0;
            itemCost = resolvedPack.priceRon * (ml / packMl).clamp(0.01, 1.0);
          } else {
            itemCost = resolvedPack.priceRon * 0.05;
          }
        }
      } else {
        final resolved = resolvePackagePrice(
          name: ing.canonicalName,
          qty: ri.quantity,
          unit: ri.unit,
          lidlAisle: ing.defaultLidlAisle,
          dbEstimatedPrice: ing.estimatedPrice,
          dbRefQty: ing.priceReferenceQty,
          dbRefUnit: ing.priceReferenceUnit,
          dbIsUserPrice: ing.isUserPrice,
        );
        if (resolved != null) {
          itemCost = resolved.priceRon;
          confirmed = resolved.isConfirmed;
        }
      }

      if (itemCost != null && itemCost > 0) {
        totalCost += itemCost;
        priced++;
        if (!confirmed) unconfirmed++;
      }
    }

    final servings = defaultServings > 0 ? defaultServings : 1;
    final perServing = _round2(totalCost / servings);
    final costPer100P = proteinPerServing > 0
        ? _round2((perServing / proteinPerServing) * 100.0)
        : null;

    return RecipeCostBreakdown(
      totalRecipeCost: _round2(totalCost),
      costPerServing: perServing,
      costPer100gProtein: costPer100P,
      unconfirmedCount: unconfirmed,
      totalPricedCount: priced,
    );
  }

  static double? _scalePrice({
    required double basePrice,
    required double qty,
    required String unit,
    double? refQty,
    String? refUnit,
  }) {
    if (refQty != null && refQty > 0 && refUnit != null) {
      final conv = UnitsCatalog.convert(qty, unit, refUnit);
      if (conv != null) {
        return basePrice * (conv / refQty);
      }
      // Conversie specială usturoi: 1 buc (căpățână) ≈ 10 căței
      final normU = UnitsCatalog.normalizeUnitKey(unit);
      final normRef = UnitsCatalog.normalizeUnitKey(refUnit);
      if (normU == 'buc' && normRef == 'catel') {
        return basePrice * ((qty * 10) / refQty);
      }
      if (normU == 'catel' && normRef == 'buc') {
        return basePrice * ((qty / 10) / refQty);
      }
      // Dacă ambele sunt unități de container (sticlă/borcan/pachet), înmulțim cu qty
      if (normU == normRef) {
        return basePrice * (qty / refQty);
      }
      // Dacă unitățile sunt incompatibile (ex. pachet vs. g), NU înmulți prețul cu grame!
      // Întoarce prețul unui pachet de referință (sau număr mic de bucăți).
      final uDim = UnitsCatalog.resolve(normU).dimension;
      if (uDim == UnitDimension.mass || uDim == UnitDimension.volume) {
        return basePrice;
      }
      return basePrice * qty.clamp(1.0, 20.0);
    }
    return basePrice * qty.clamp(1.0, 20.0);
  }

  static double _round2(double v) => (v * 100).round() / 100;
}
