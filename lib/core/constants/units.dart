/// Unități de măsură suportate, conversii și formatare prietenoasă în română.
enum UnitDimension { mass, volume, count, other }

class MeasurementUnit {
  const MeasurementUnit({
    required this.key,
    required this.shortLabel,
    required this.label,
    required this.dimension,
    required this.toBaseFactor,
  });

  final String key;
  final String shortLabel;
  final String label;
  final UnitDimension dimension;

  /// Factor de conversie către unitatea de bază:
  /// - mass -> g
  /// - volume -> ml
  /// - count/other -> 1
  final double toBaseFactor;
}

class UnitsCatalog {
  static const Map<String, MeasurementUnit> units = {
    'g': MeasurementUnit(
      key: 'g',
      shortLabel: 'g',
      label: 'grame',
      dimension: UnitDimension.mass,
      toBaseFactor: 1,
    ),
    'kg': MeasurementUnit(
      key: 'kg',
      shortLabel: 'kg',
      label: 'kilograme',
      dimension: UnitDimension.mass,
      toBaseFactor: 1000,
    ),
    'ml': MeasurementUnit(
      key: 'ml',
      shortLabel: 'ml',
      label: 'mililitri',
      dimension: UnitDimension.volume,
      toBaseFactor: 1,
    ),
    'l': MeasurementUnit(
      key: 'l',
      shortLabel: 'l',
      label: 'litri',
      dimension: UnitDimension.volume,
      toBaseFactor: 1000,
    ),
    'lingurita': MeasurementUnit(
      key: 'lingurita',
      shortLabel: 'lgț',
      label: 'linguriță',
      dimension: UnitDimension.volume,
      toBaseFactor: 5,
    ),
    'lingura': MeasurementUnit(
      key: 'lingura',
      shortLabel: 'lg',
      label: 'lingură',
      dimension: UnitDimension.volume,
      toBaseFactor: 15,
    ),
    'cana': MeasurementUnit(
      key: 'cana',
      shortLabel: 'cană',
      label: 'cană',
      dimension: UnitDimension.volume,
      toBaseFactor: 250,
    ),
    'buc': MeasurementUnit(
      key: 'buc',
      shortLabel: 'buc',
      label: 'bucăți',
      dimension: UnitDimension.count,
      toBaseFactor: 1,
    ),
    'legatura': MeasurementUnit(
      key: 'legatura',
      shortLabel: 'leg.',
      label: 'legătură',
      dimension: UnitDimension.other,
      toBaseFactor: 1,
    ),
    'catel': MeasurementUnit(
      key: 'catel',
      shortLabel: 'căței',
      label: 'cățel',
      dimension: UnitDimension.other,
      toBaseFactor: 1,
    ),
    'felie': MeasurementUnit(
      key: 'felie',
      shortLabel: 'felii',
      label: 'felie',
      dimension: UnitDimension.other,
      toBaseFactor: 1,
    ),
    'pachet': MeasurementUnit(
      key: 'pachet',
      shortLabel: 'pac.',
      label: 'pachet',
      dimension: UnitDimension.other,
      toBaseFactor: 1,
    ),
    'conserva': MeasurementUnit(
      key: 'conserva',
      shortLabel: 'cons.',
      label: 'conservă',
      dimension: UnitDimension.other,
      toBaseFactor: 1,
    ),
    'praf': MeasurementUnit(
      key: 'praf',
      shortLabel: 'praf',
      label: 'praf',
      dimension: UnitDimension.other,
      toBaseFactor: 1,
    ),
  };

  static MeasurementUnit resolve(String rawUnit) {
    final normalized = normalizeUnitKey(rawUnit);
    return units[normalized] ??
        MeasurementUnit(
          key: normalized,
          shortLabel: normalized,
          label: normalized,
          dimension: UnitDimension.other,
          toBaseFactor: 1,
        );
  }

  static String normalizeUnitKey(String raw) {
    final u = raw.trim().toLowerCase();
    switch (u) {
      case 'g':
      case 'gr':
      case 'grame':
      case 'gram':
        return 'g';
      case 'kg':
      case 'kilogram':
      case 'kilograme':
        return 'kg';
      case 'ml':
      case 'mililitri':
      case 'mililitru':
        return 'ml';
      case 'l':
      case 'litru':
      case 'litri':
        return 'l';
      case 'lingurita':
      case 'linguriță':
      case 'lingurițe':
      case 'lingurite':
      case 'lgț':
      case 'lgt':
      case 'tsp':
        return 'lingurita';
      case 'lingura':
      case 'lingură':
      case 'linguri':
      case 'lg':
      case 'tbsp':
        return 'lingura';
      case 'cana':
      case 'cană':
      case 'cani':
      case 'căni':
      case 'cup':
      case 'cups':
        return 'cana';
      case 'buc':
      case 'bucata':
      case 'bucată':
      case 'bucati':
      case 'bucăți':
      case 'pcs':
        return 'buc';
      case 'legatura':
      case 'legătură':
      case 'legaturi':
      case 'legături':
      case 'leg.':
        return 'legatura';
      case 'catel':
      case 'cățel':
      case 'catei':
      case 'căței':
        return 'catel';
      case 'felie':
      case 'felii':
        return 'felie';
      case 'pachet':
      case 'pachete':
      case 'pac.':
        return 'pachet';
      case 'conserva':
      case 'conservă':
      case 'conserve':
      case 'cons.':
        return 'conserva';
      case 'praf':
        return 'praf';
      default:
        return u.isEmpty ? 'buc' : u;
    }
  }

  /// Verifică dacă două unități pot fi adunate / scăzute prin conversie.
  static bool areCompatible(String unitA, String unitB) {
    final a = resolve(unitA);
    final b = resolve(unitB);
    if (a.key == b.key) return true;
    if (a.dimension == UnitDimension.mass && b.dimension == UnitDimension.mass) {
      return true;
    }
    if (a.dimension == UnitDimension.volume &&
        b.dimension == UnitDimension.volume) {
      return true;
    }
    return false;
  }

  /// Convertește [quantity] din [fromUnit] în [toUnit]. Returnează null dacă nu sunt compatibile.
  static double? convert(double quantity, String fromUnit, String toUnit) {
    final from = resolve(fromUnit);
    final to = resolve(toUnit);
    if (from.key == to.key) return quantity;
    if (!areCompatible(from.key, to.key)) return null;
    final inBase = quantity * from.toBaseFactor;
    return inBase / to.toBaseFactor;
  }

  /// Adună două cantități compatibile și alege automat cea mai lizibilă unitate (ex. 1200 g -> 1.2 kg).
  static ({double quantity, String unit})? addQuantities(
    double qtyA,
    String unitA,
    double qtyB,
    String unitB,
  ) {
    final a = resolve(unitA);
    final b = resolve(unitB);
    if (!areCompatible(a.key, b.key)) return null;

    if (a.key == b.key &&
        a.dimension != UnitDimension.mass &&
        a.dimension != UnitDimension.volume) {
      return (quantity: qtyA + qtyB, unit: a.key);
    }

    final totalBase = qtyA * a.toBaseFactor + qtyB * b.toBaseFactor;
    return normalizeDisplay(totalBase, a.dimension, preferredUnit: a.key);
  }

  /// Scade [subtractQty]/[subtractUnit] din [baseQty]/[baseUnit].
  /// Returnează null dacă unitățile sunt incompatibile; altfel cantitatea rămasă (>= 0).
  static ({double quantity, String unit})? subtractQuantities(
    double baseQty,
    String baseUnit,
    double subtractQty,
    String subtractUnit,
  ) {
    final a = resolve(baseUnit);
    final b = resolve(subtractUnit);
    if (!areCompatible(a.key, b.key)) return null;

    if (a.key == b.key &&
        a.dimension != UnitDimension.mass &&
        a.dimension != UnitDimension.volume) {
      final rem = (baseQty - subtractQty).clamp(0.0, double.infinity);
      return (quantity: rem, unit: a.key);
    }

    final remBase = (baseQty * a.toBaseFactor - subtractQty * b.toBaseFactor)
        .clamp(0.0, double.infinity);
    return normalizeDisplay(remBase, a.dimension, preferredUnit: a.key);
  }

  /// Alege cea mai curată reprezentare pentru masă (g/kg) și volum (ml/l/linguriță/lingură).
  static ({double quantity, String unit}) normalizeDisplay(
    double baseValue,
    UnitDimension dimension, {
    String? preferredUnit,
  }) {
    if (dimension == UnitDimension.mass) {
      if (baseValue >= 1000) {
        return (quantity: _round2(baseValue / 1000), unit: 'kg');
      }
      return (quantity: _round1(baseValue), unit: 'g');
    }
    if (dimension == UnitDimension.volume) {
      if (baseValue >= 1000) {
        return (quantity: _round2(baseValue / 1000), unit: 'l');
      }
      // Păstrează linguriță/lingură dacă suma e mică și provine din lingurițe/linguri
      if (preferredUnit == 'lingurita' && baseValue < 15) {
        return (quantity: _round2(baseValue / 5), unit: 'lingurita');
      }
      if ((preferredUnit == 'lingura' || preferredUnit == 'lingurita') &&
          baseValue >= 15 &&
          baseValue <= 90) {
        return (quantity: _round1(baseValue / 15), unit: 'lingura');
      }
      return (quantity: _round1(baseValue), unit: 'ml');
    }
    return (quantity: _round2(baseValue), unit: preferredUnit ?? 'buc');
  }

  static String formatQuantity(double quantity, String unitKey) {
    final unit = resolve(unitKey);
    final formattedNum = formatNumber(quantity);
    return '$formattedNum ${unit.shortLabel}';
  }

  static String formatNumber(double value) {
    if ((value - value.roundToDouble()).abs() < 0.01) {
      return value.round().toString();
    }
    if ((value - 0.5).abs() < 0.02) return '½';
    if ((value - 0.25).abs() < 0.02) return '¼';
    if ((value - 0.75).abs() < 0.02) return '¾';
    final rounded = (value * 10).round() / 10;
    if ((rounded - rounded.roundToDouble()).abs() < 0.01) {
      return rounded.round().toString();
    }
    return rounded.toStringAsFixed(1).replaceAll('.', ',');
  }

  static double _round1(double v) => (v * 10).round() / 10;
  static double _round2(double v) => (v * 100).round() / 100;
}
