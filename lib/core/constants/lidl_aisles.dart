import 'package:flutter/material.dart';

/// Cele 12 raioane tipice Lidl România, în ordinea parcurgerii magazinului.
enum LidlAisle {
  legumeFructe(
    key: 'legume_fructe',
    label: 'Legume și fructe',
    shortLabel: 'Legume & fructe',
    order: 1,
    icon: Icons.eco_rounded,
    color: Color(0xFF2E7D32),
  ),
  panificatie(
    key: 'panificatie',
    label: 'Panificație',
    shortLabel: 'Panificație',
    order: 2,
    icon: Icons.bakery_dining_rounded,
    color: Color(0xFFC77728),
  ),
  lactateOua(
    key: 'lactate_oua',
    label: 'Lactate și ouă',
    shortLabel: 'Lactate & ouă',
    order: 3,
    icon: Icons.egg_rounded,
    color: Color(0xFF1E88E5),
  ),
  carneMezeluri(
    key: 'carne_mezeluri',
    label: 'Carne și mezeluri',
    shortLabel: 'Carne',
    order: 4,
    icon: Icons.set_meal_rounded,
    color: Color(0xFFC62828),
  ),
  peste(
    key: 'peste',
    label: 'Pește',
    shortLabel: 'Pește',
    order: 5,
    icon: Icons.phishing_rounded,
    color: Color(0xFF00838F),
  ),
  congelate(
    key: 'congelate',
    label: 'Congelate',
    shortLabel: 'Congelate',
    order: 6,
    icon: Icons.ac_unit_rounded,
    color: Color(0xFF0277BD),
  ),
  conserveBacanie(
    key: 'conserve_bacanie',
    label: 'Conserve și băcănie',
    shortLabel: 'Conserve',
    order: 7,
    icon: Icons.inventory_2_rounded,
    color: Color(0xFF8D6E63),
  ),
  pasteOrezCereale(
    key: 'paste_orez_cereale',
    label: 'Paste, orez și cereale',
    shortLabel: 'Paste & orez',
    order: 8,
    icon: Icons.rice_bowl_rounded,
    color: Color(0xFFD88B28),
  ),
  condimenteUleiuri(
    key: 'condimente_uleiuri',
    label: 'Condimente și uleiuri',
    shortLabel: 'Condimente',
    order: 9,
    icon: Icons.local_dining_rounded,
    color: Color(0xFF6D4C41),
  ),
  bauturi(
    key: 'bauturi',
    label: 'Băuturi',
    shortLabel: 'Băuturi',
    order: 10,
    icon: Icons.local_drink_rounded,
    color: Color(0xFF00897B),
  ),
  curatenie(
    key: 'curatenie',
    label: 'Produse de curățenie',
    shortLabel: 'Curățenie',
    order: 11,
    icon: Icons.cleaning_services_rounded,
    color: Color(0xFF5C6BC0),
  ),
  altele(
    key: 'altele',
    label: 'Altele',
    shortLabel: 'Altele',
    order: 12,
    icon: Icons.shopping_basket_rounded,
    color: Color(0xFF757575),
  );

  const LidlAisle({
    required this.key,
    required this.label,
    required this.shortLabel,
    required this.order,
    required this.icon,
    required this.color,
  });

  final String key;
  final String label;
  final String shortLabel;
  final int order;
  final IconData icon;
  final Color color;

  static LidlAisle fromKey(String? key) {
    if (key == null) return LidlAisle.altele;
    for (final aisle in LidlAisle.values) {
      if (aisle.key == key) return aisle;
    }
    return LidlAisle.altele;
  }

  /// Ghicește raionul Lidl pe baza numelui unui produs introdus manual.
  static LidlAisle guessFromName(String rawName) {
    final n = rawName.toLowerCase();
    if (_containsAny(n, [
      'ceap', 'usturoi', 'morcov', 'cartof', 'roși', 'rosi', 'ardei',
      'castrav', 'dovlec', 'vinet', 'ciuperc', 'spanac', 'broccoli',
      'conopid', 'varz', 'salat', 'rucola', 'țelin', 'telin', 'sfecl',
      'pătrunjel', 'patrunjel', 'mărar', 'marar', 'lămâi', 'lamai',
      'avocado', 'banan', 'măr', 'mere', 'pară', 'pere', 'portocal',
      'afin', 'căpșun', 'capsun', 'zmeur', 'kiwi', 'fruct', 'legum',
    ])) {
      return LidlAisle.legumeFructe;
    }
    if (_containsAny(n, [
      'pâine', 'paine', 'baghet', 'lipi', 'chifl', 'crutoan', 'pesmet',
      'covrig', 'corn', 'franzel',
    ])) {
      return LidlAisle.panificatie;
    }
    if (_containsAny(n, [
      'ou', 'lapte', 'iaurt', 'kefir', 'smântân', 'smantan', 'unt ',
      'brânz', 'branz', 'telemea', 'feta', 'cașcaval', 'cascaval',
      'mozzarella', 'parmezan', 'cheddar', 'halloumi', 'tofu', 'cottage',
    ])) {
      return LidlAisle.lactateOua;
    }
    if (_containsAny(n, [
      'pui', 'curcan', 'porc', 'vită', 'vita', 'carne', 'bacon',
      'cârnaț', 'carnat', 'șunc', 'sunc', 'coaste', 'ficăț', 'ficat',
      'mușchi', 'muschi', 'mezel', 'salam',
    ])) {
      return LidlAisle.carneMezeluri;
    }
    if (_containsAny(n, [
      'somon', 'păstrăv', 'pastrav', 'macrou', 'cod', 'crap', 'pește',
      'peste', 'dorada', 'hering', 'sardin',
    ])) {
      return LidlAisle.peste;
    }
    if (_containsAny(n, ['congelat', 'înghețat', 'inghetat', 'creveț', 'crevet'])) {
      return LidlAisle.congelate;
    }
    if (_containsAny(n, [
      'orez', 'spaghet', 'paste', 'penne', 'lasagna', 'gnocchi', 'tăițe',
      'taite', 'mălai', 'malai', 'ovăz', 'ovaz', 'griș', 'gris', 'făin',
      'fain', 'quinoa', 'bulgur', 'linte', 'granola', 'cereale', 'rondele',
    ])) {
      return LidlAisle.pasteOrezCereale;
    }
    if (_containsAny(n, [
      'conserv', 'passata', 'tomat', 'fasole', 'năut', 'naut', 'porumb',
      'măslin', 'maslin', 'mura', 'cocos', 'pesto', 'hummus', 'zacusc',
      'arahide', 'tahini', 'miere', 'gem', 'curmal', 'nuci', 'migdal',
      'seminț', 'semint', 'chia', 'hrean', 'cacao', 'ciocolat',
    ])) {
      return LidlAisle.conserveBacanie;
    }
    if (_containsAny(n, [
      'ulei', 'oțet', 'otet', 'soia', 'muștar', 'mustar', 'sare', 'piper',
      'boia', 'cimbru', 'oregano', 'rozmarin', 'tarhon', 'dafin', 'chimion',
      'curry', 'turmeric', 'scorțișoar', 'scortisoar', 'chili', 'vanilie',
      'zahăr', 'zahar', 'condiment',
    ])) {
      return LidlAisle.condimenteUleiuri;
    }
    if (_containsAny(n, [
      'apă', 'apa', 'suc', 'borș', 'bors', 'băutur', 'bautur', 'ceai',
      'cafea', 'bere', 'vin', 'supă bază',
    ])) {
      return LidlAisle.bauturi;
    }
    if (_containsAny(n, [
      'detergent', 'săpun', 'sapun', 'burete', 'hârtie', 'hartie',
      'șerveț', 'servet', 'sac', 'curăț', 'curat', 'vase', 'clor',
    ])) {
      return LidlAisle.curatenie;
    }
    return LidlAisle.altele;
  }

  static bool _containsAny(String input, List<String> needles) {
    for (final needle in needles) {
      if (input.contains(needle)) return true;
    }
    return false;
  }
}
