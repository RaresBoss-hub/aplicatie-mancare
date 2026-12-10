import 'package:masamea/core/constants/lidl_reference_prices.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/utils/string_utils.dart';

/// Rezultatul rotunjirii unei cantități necesare din rețete la pachetul real din Lidl.
class RoundedPackage {
  const RoundedPackage({
    required this.neededQty,
    required this.neededUnit,
    required this.buyQty,
    required this.buyUnit,
    required this.isPantryStaple,
    this.packDescription,
  });

  final double neededQty;
  final String neededUnit;
  final double buyQty;
  final String buyUnit;
  final bool isPantryStaple;

  /// Descriere lizibilă pentru UI când pachetul cumpărat diferă de necesar,
  /// ex. „ai nevoie de 19 buc, cumperi 20 buc (2 cofraje × 10)”.
  final String? packDescription;

  bool get differsFromNeeded =>
      (buyQty - neededQty).abs() > 0.01 || buyUnit != neededUnit;

  /// Text compact de subtitlu pentru lista de cumpărături.
  String? get comparisonSubtitle {
    if (!differsFromNeeded && packDescription == null) return null;
    final neededStr = UnitsCatalog.formatQuantity(neededQty, neededUnit);
    final buyStr = UnitsCatalog.formatQuantity(buyQty, buyUnit);
    if (packDescription != null && packDescription!.isNotEmpty) {
      return 'Ai nevoie de $neededStr, cumperi $buyStr ($packDescription)';
    }
    return 'Ai nevoie de $neededStr, cumperi $buyStr';
  }
}

/// Rotunjește cantitățile agregate din rețete la unități și pachete cumpărabile real în Lidl
/// și identifică produsele de tip „bază de cămară” (condimente, uleiuri, sosuri).
class PackageRounder {
  static const _liquidStapleKeywords = <String>{
    'ulei',
    'sos de soia',
    'otet',
    'esenta de vanilie',
  };

  static const _jarStapleKeywords = <String>{
    'sare',
    'piper',
    'boia',
    'chimion',
    'cimbru',
    'oregano',
    'rozmarin',
    'tarhon',
    'foi de dafin',
    'scortisoara',
    'turmeric',
    'curry',
    'chili',
    'zahar',
    'praf de copt',
    'mustar',
    'miere',
    'pasta de tomate',
    'hrean',
    'cacao',
    'seminte de susan',
  };

  /// Determină dacă un ingredient aparține secțiunii „Probabil ai deja acasă”.
  static bool isPantryStaple(String name, String lidlAisle) {
    final norm = normalizeRo(name);
    if (lidlAisle == 'condimente_uleiuri') return true;
    final ref = LidlReferencePrices.byNormalizedName[norm];
    if (ref != null && ref.isPantryStaple) return true;
    for (final kw in _liquidStapleKeywords) {
      if (norm.contains(kw)) return true;
    }
    for (final kw in _jarStapleKeywords) {
      if (norm == kw || norm.contains(kw)) return true;
    }
    return false;
  }

  /// Aplică regulile de rotunjire Lidl pentru un ingredient agregat.
  static RoundedPackage round({
    required String name,
    required double neededQty,
    required String neededUnit,
    required String lidlAisle,
  }) {
    final norm = normalizeRo(name);
    final unitKey = UnitsCatalog.normalizeUnitKey(neededUnit);
    final staple = isPantryStaple(name, lidlAisle);

    // 1. Bază de cămară: condimente, ulei, sos de soia, muștar -> „1 sticlă” / „1 borcan”
    if (staple) {
      final isLiquid = _liquidStapleKeywords.any((k) => norm.contains(k));
      final containerUnit = isLiquid ? 'sticla' : 'borcan';
      return RoundedPackage(
        neededQty: _round2(neededQty),
        neededUnit: unitKey,
        buyQty: 1,
        buyUnit: containerUnit,
        isPantryStaple: true,
      );
    }

    // 2. Ouă -> cofraje standard Lidl: 6, 10, 12, apoi multiplu de 10 (ex. 19 -> 20)
    if (norm == 'oua' || norm == 'ou') {
      final neededInt = neededQty.ceil().clamp(1, 999);
      final int buyEggs;
      final String packNote;
      if (neededInt <= 6) {
        buyEggs = 6;
        packNote = '1 cofraj × 6';
      } else if (neededInt <= 10) {
        buyEggs = 10;
        packNote = '1 cofraj × 10';
      } else if (neededInt <= 12) {
        buyEggs = 12;
        packNote = '1 cofraj × 12';
      } else {
        buyEggs = ((neededInt + 9) ~/ 10) * 10;
        final cartons = buyEggs ~/ 10;
        packNote = '$cartons cofraje × 10';
      }
      return RoundedPackage(
        neededQty: neededInt.toDouble(),
        neededUnit: 'buc',
        buyQty: buyEggs.toDouble(),
        buyUnit: 'buc',
        isPantryStaple: false,
        packDescription: packNote,
      );
    }

    // 3. Usturoi în căței -> căpățâni (1 buc ≈ 10 căței)
    if (norm == 'usturoi' && unitKey == 'catel') {
      final cloves = neededQty.ceil().clamp(1, 999);
      final bulbs = ((cloves + 9) ~/ 10).clamp(1, 99);
      return RoundedPackage(
        neededQty: cloves.toDouble(),
        neededUnit: 'catel',
        buyQty: bulbs.toDouble(),
        buyUnit: 'buc',
        isPantryStaple: false,
        packDescription: bulbs == 1 ? '1 căpățână' : '$bulbs căpățâni',
      );
    }

    // 4. Verdețuri proaspete -> la legătură întreagă (NU și pesto / sosuri măsurate la gram!)
    final resolvedInputUnit = UnitsCatalog.resolve(unitKey);
    final isFreshHerb = unitKey == 'legatura' ||
        (!norm.contains('pesto') &&
            resolvedInputUnit.dimension != UnitDimension.mass &&
            resolvedInputUnit.dimension != UnitDimension.volume &&
            (norm.contains('patrunjel') ||
                norm.contains('marar') ||
                norm.contains('busuioc') ||
                norm.contains('leustean') ||
                norm.contains('coriandru')));
    if (isFreshHerb) {
      final buyCount = neededQty.ceil().clamp(1, 99);
      return RoundedPackage(
        neededQty: _round2(neededQty),
        neededUnit: 'legatura',
        buyQty: buyCount.toDouble(),
        buyUnit: 'legatura',
        isPantryStaple: false,
      );
    }

    // 5. Pâine în felii -> pâine întreagă (16 felii / pâine)
    if ((norm.contains('paine')) && unitKey == 'felie') {
      final neededSlices = neededQty.ceil().clamp(1, 999);
      final loaves = ((neededSlices + 15) ~/ 16).clamp(1, 20);
      return RoundedPackage(
        neededQty: neededSlices.toDouble(),
        neededUnit: 'felie',
        buyQty: (loaves * 16).toDouble(),
        buyUnit: 'felie',
        isPantryStaple: false,
        packDescription: loaves == 1 ? '1 pâine' : '$loaves pâini',
      );
    }

    // 6. Produse la bucată (roșii, castraveți, ardei, ceapă, chifle, tortilla, fructe) -> bucăți întregi în sus
    if (unitKey == 'buc' || unitKey == 'felie') {
      final buyCount = neededQty.ceil().clamp(1, 999);
      return RoundedPackage(
        neededQty: _round2(neededQty),
        neededUnit: unitKey,
        buyQty: buyCount.toDouble(),
        buyUnit: unitKey,
        isPantryStaple: false,
      );
    }

    final u = UnitsCatalog.resolve(unitKey);

    // 7. Masă (g / kg)
    if (u.dimension == UnitDimension.mass) {
      final grams = neededQty * u.toBaseFactor;
      final neededDisp = UnitsCatalog.normalizeDisplay(grams, UnitDimension.mass);

      // Spanac 200 g, Rucola 125 g
      if (norm.contains('spanac')) {
        return _packGrams(neededDisp, grams, 200, 'pachet × 200 g');
      }
      if (norm.contains('rucola')) {
        return _packGrams(neededDisp, grams, 125, 'pachet × 125 g');
      }

      // Carne & pește & creveți -> la 100 g în sus
      if (lidlAisle == 'carne_mezeluri' ||
          lidlAisle == 'peste' ||
          norm.contains('creveti')) {
        final buyGrams = _ceilStep(grams, 100);
        final buyDisp =
            UnitsCatalog.normalizeDisplay(buyGrams, UnitDimension.mass);
        return RoundedPackage(
          neededQty: neededDisp.quantity,
          neededUnit: neededDisp.unit,
          buyQty: buyDisp.quantity,
          buyUnit: buyDisp.unit,
          isPantryStaple: false,
        );
      }

      // Conserve (400 g standard, ton 160 g, porumb 340 g)
      if (norm.contains('ton')) {
        return _packGrams(neededDisp, grams, 160, 'conservă × 160 g');
      }
      if (norm.contains('porumb conserva')) {
        return _packGrams(neededDisp, grams, 340, 'conservă × 340 g');
      }
      if (norm.contains('conserva')) {
        return _packGrams(neededDisp, grams, 400, 'conservă × 400 g');
      }

      // Congelate Lidl -> 450 g
      if (lidlAisle == 'congelate') {
        return _packGrams(neededDisp, grams, 450, 'pungă × 450 g');
      }

      // Lactate (pachete standard Lidl)
      if (lidlAisle == 'lactate_oua') {
        if (norm == 'skyr' || norm == 'albus de ou') {
          return _packGrams(neededDisp, grams, 500, 'cutie × 500 g');
        }
        if (norm.contains('iaurt') || norm == 'smantana') {
          return _packGrams(neededDisp, grams, 400, 'cutie × 400 g');
        }
        if (norm.contains('branza de vaci') ||
            norm == 'cascaval' ||
            norm.contains('telemea')) {
          return _packGrams(neededDisp, grams, 250, 'pachet × 250 g');
        }
        if (norm == 'mozzarella') {
          return _packGrams(neededDisp, grams, 125, 'pachet × 125 g');
        }
        if (norm == 'parmezan') {
          return _packGrams(neededDisp, grams, 100, 'pachet × 100 g');
        }
        return _packGrams(neededDisp, grams, 200, 'pachet × 200 g');
      }

      // Paste, orez, cereale, leguminoase uscate
      if (lidlAisle == 'paste_orez_cereale') {
        if (norm == 'faina alba' || norm == 'malai') {
          return _packGrams(neededDisp, grams, 1000, 'pachet × 1 kg');
        }
        if (norm == 'orez alb' || norm == 'orez basmati') {
          // 500 g dacă <= 500 g, altfel la 1 kg
          if (grams <= 500) {
            return _packGrams(neededDisp, grams, 500, 'pachet × 500 g');
          }
          return _packGrams(neededDisp, grams, 1000, 'pachet × 1 kg');
        }
        return _packGrams(neededDisp, grams, 500, 'pachet × 500 g');
      }

      // Legume/fructe la kg sau caserolă
      if (lidlAisle == 'legume_fructe') {
        if (norm == 'afine' || norm == 'zmeura') {
          return _packGrams(neededDisp, grams, 125, 'caserolă × 125 g');
        }
        if (norm == 'rosii cherry' || norm == 'capsuni') {
          return _packGrams(neededDisp, grams, 250, 'caserolă × 250 g');
        }
        if (norm == 'cartofi' ||
            norm.contains('varza') ||
            norm.contains('dovleac') ||
            norm.contains('sfecla') ||
            norm.contains('telina') ||
            norm == 'conopida') {
          final buyGrams = _ceilStep(grams, 500);
          final buyDisp =
              UnitsCatalog.normalizeDisplay(buyGrams, UnitDimension.mass);
          return RoundedPackage(
            neededQty: neededDisp.quantity,
            neededUnit: neededDisp.unit,
            buyQty: buyDisp.quantity,
            buyUnit: buyDisp.unit,
            isPantryStaple: false,
          );
        }
        final buyGrams = _ceilStep(grams, 250);
        final buyDisp =
            UnitsCatalog.normalizeDisplay(buyGrams, UnitDimension.mass);
        return RoundedPackage(
          neededQty: neededDisp.quantity,
          neededUnit: neededDisp.unit,
          buyQty: buyDisp.quantity,
          buyUnit: buyDisp.unit,
          isPantryStaple: false,
        );
      }

      // Băcănie ambalată
      if (norm == 'unt de arahide') {
        return _packGrams(neededDisp, grams, 350, 'borcan × 350 g');
      }
      if (norm == 'castraveti murati') {
        return _packGrams(neededDisp, grams, 500, 'borcan × 500 g');
      }
      if (norm == 'pesto de busuioc') {
        return _packGrams(neededDisp, grams, 190, 'borcan × 190 g');
      }
      if (norm == 'pudra proteica') {
        // Pachete de 300g / 900g sau pas de 100g dacă e cumpărată la tub
        return _packGrams(neededDisp, grams, 300, 'pungă × 300 g');
      }
      if (norm == 'ciocolata neagra' || norm == 'crutoane') {
        return _packGrams(neededDisp, grams, 100, 'pachet × 100 g');
      }
      return _packGrams(neededDisp, grams, 200, 'pachet × 200 g');
    }

    // 8. Volum (ml / l)
    if (u.dimension == UnitDimension.volume) {
      final ml = neededQty * u.toBaseFactor;
      final neededDisp =
          UnitsCatalog.normalizeDisplay(ml, UnitDimension.volume);

      if (norm == 'pasata de rosii') {
        return _packMl(neededDisp, ml, 500, 'cutie × 500 ml');
      }
      if (norm.contains('lapte de cocos')) {
        return _packMl(neededDisp, ml, 400, 'conservă × 400 ml');
      }
      if (norm == 'smantana de gatit') {
        return _packMl(neededDisp, ml, 200, 'cutie × 200 ml');
      }
      if (norm == 'kefir') {
        return _packMl(neededDisp, ml, 500, 'sticlă × 500 ml');
      }
      // Lapte, băuturi vegetale, borș, supă bază -> 1 l
      return _packMl(neededDisp, ml, 1000, 'cutie × 1 l');
    }

    // Fallback generic: rotunjire în sus la întreg
    final buyInt = neededQty.ceil().clamp(1, 999);
    return RoundedPackage(
      neededQty: _round2(neededQty),
      neededUnit: unitKey,
      buyQty: buyInt.toDouble(),
      buyUnit: unitKey,
      isPantryStaple: false,
    );
  }

  static RoundedPackage _packGrams(
    ({double quantity, String unit}) neededDisp,
    double grams,
    double packSizeG,
    String singularPackLabel,
  ) {
    final packs = ((grams - 0.5) / packSizeG).ceil().clamp(1, 99);
    final buyGrams = packs * packSizeG;
    final buyDisp = UnitsCatalog.normalizeDisplay(buyGrams, UnitDimension.mass);
    final packDesc = packs == 1
        ? '1 $singularPackLabel'
        : '$packs × ${_pluralizePack(singularPackLabel)}';
    return RoundedPackage(
      neededQty: neededDisp.quantity,
      neededUnit: neededDisp.unit,
      buyQty: buyDisp.quantity,
      buyUnit: buyDisp.unit,
      isPantryStaple: false,
      packDescription: packDesc,
    );
  }

  static RoundedPackage _packMl(
    ({double quantity, String unit}) neededDisp,
    double ml,
    double packSizeMl,
    String singularPackLabel,
  ) {
    final packs = (ml / packSizeMl).ceil().clamp(1, 99);
    final buyMl = packs * packSizeMl;
    final buyDisp = UnitsCatalog.normalizeDisplay(buyMl, UnitDimension.volume);
    final packDesc = packs == 1
        ? '1 $singularPackLabel'
        : '$packs × ${_pluralizePack(singularPackLabel)}';
    return RoundedPackage(
      neededQty: neededDisp.quantity,
      neededUnit: neededDisp.unit,
      buyQty: buyDisp.quantity,
      buyUnit: buyDisp.unit,
      isPantryStaple: false,
      packDescription: packDesc,
    );
  }

  static String _pluralizePack(String singularLabel) {
    // Ex: „pachet × 500 g” -> „500 g”
    final idx = singularLabel.indexOf('×');
    if (idx != -1) {
      return singularLabel.substring(idx + 1).trim();
    }
    return singularLabel;
  }

  static double _ceilStep(double value, double step) {
    if (value <= 0) return step;
    return (value / step).ceil() * step;
  }

  static double _round2(double v) => (v * 100).round() / 100;
}
