/// Utilitare pentru normalizarea textului românesc (căutare și potrivire ingrediente).
String normalizeRo(String input) {
  final lower = input.trim().toLowerCase();
  const replacements = {
    'ă': 'a',
    'â': 'a',
    'î': 'i',
    'ș': 's',
    'ş': 's',
    'ț': 't',
    'ţ': 't',
    'é': 'e',
    'è': 'e',
    'à': 'a',
    'ç': 'c',
  };
  final buffer = StringBuffer();
  for (var i = 0; i < lower.length; i++) {
    final ch = lower[i];
    buffer.write(replacements[ch] ?? ch);
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ');
}

/// Creează un ID stabil dintr-un nume canonic (ex. "Piept de pui" -> "ing_piept_de_pui").
String canonicalIngredientId(String name) {
  final norm = normalizeRo(name)
      .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
  return 'ing_$norm';
}
