import 'dart:convert';

import 'package:html/parser.dart' as html_parser;
import 'package:http/http.dart' as http;
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';

class RecipeImportException implements Exception {
  const RecipeImportException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Importator 100% local (fără server):
/// 1) Parsează JSON-LD `schema.org/Recipe` dintr-o pagină web.
/// 2) Parsează text lipit (titlu, ingrediente cu cantități, pași + timpi).
class RecipeImporter {
  static Future<RecipeDraft> importFromUrl(
    String rawUrl, {
    http.Client? client,
  }) async {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
      throw const RecipeImportException(
        'Te rugăm să introduci un link valid (http:// sau https://).',
      );
    }

    final httpClient = client ?? http.Client();
    try {
      final response = await httpClient.get(
        uri,
        headers: const {
          'User-Agent': 'MasaMeaRecipeImporter/1.0 (Local Offline App)',
          'Accept': 'text/html,application/xhtml+xml',
        },
      ).timeout(const Duration(seconds: 12));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw RecipeImportException(
          'Pagina nu a putut fi descărcată (HTTP ${response.statusCode}). Poți copia textul rețetei și folosi importul din text.',
        );
      }

      final htmlBody = utf8.decode(response.bodyBytes, allowMalformed: true);
      final draft = parseHtmlWithJsonLd(htmlBody, sourceUrl: uri.toString());
      if (draft == null) {
        throw const RecipeImportException(
          'Nu am găsit date structurate schema.org/Recipe pe această pagină. Copiază textul rețetei și folosește tab-ul „Din text”.',
        );
      }
      return draft;
    } on RecipeImportException {
      rethrow;
    } catch (_) {
      throw const RecipeImportException(
        'Nu am putut accesa pagina (conexiune blocată sau CORS pe Web). Poți lipi textul rețetei în tab-ul „Din text”.',
      );
    } finally {
      if (client == null) httpClient.close();
    }
  }

  /// Extrage un [RecipeDraft] din scripturile `<script type="application/ld+json">`.
  static RecipeDraft? parseHtmlWithJsonLd(String htmlString, {String? sourceUrl}) {
    final doc = html_parser.parse(htmlString);
    final scripts = doc.querySelectorAll('script[type="application/ld+json"]');

    for (final script in scripts) {
      final raw = script.text.trim();
      if (raw.isEmpty) continue;
      try {
        final decoded = jsonDecode(raw);
        final recipeMap = _findRecipeNode(decoded);
        if (recipeMap != null) {
          return _recipeMapToDraft(recipeMap, sourceUrl: sourceUrl);
        }
      } catch (_) {
        // Unele site-uri au JSON-LD invalid în unul dintre blocuri; continuăm.
      }
    }
    return null;
  }

  static Map<String, dynamic>? _findRecipeNode(dynamic node) {
    if (node is Map<String, dynamic>) {
      final type = node['@type'];
      if (_isRecipeType(type)) return node;
      if (node.containsKey('@graph')) {
        final found = _findRecipeNode(node['@graph']);
        if (found != null) return found;
      }
      for (final val in node.values) {
        if (val is Map || val is List) {
          final found = _findRecipeNode(val);
          if (found != null) return found;
        }
      }
    } else if (node is List) {
      for (final item in node) {
        final found = _findRecipeNode(item);
        if (found != null) return found;
      }
    }
    return null;
  }

  static bool _isRecipeType(dynamic type) {
    if (type is String) {
      return type.toLowerCase() == 'recipe' ||
          type.toLowerCase().endsWith('/recipe');
    }
    if (type is List) {
      return type.any(_isRecipeType);
    }
    return false;
  }

  static RecipeDraft _recipeMapToDraft(
    Map<String, dynamic> map, {
    String? sourceUrl,
  }) {
    final title = _cleanHtmlText((map['name'] ?? 'Rețetă importată').toString());
    final description =
        _cleanHtmlText((map['description'] ?? '').toString());
    final prep = parseIsoDurationMinutes(map['prepTime']?.toString()) ?? 10;
    final cook = parseIsoDurationMinutes(map['cookTime']?.toString()) ??
        parseIsoDurationMinutes(map['totalTime']?.toString()) ??
        20;
    final servings = _parseServings(map['recipeYield']) ?? 2;

    final rawIngredients = map['recipeIngredient'];
    final ingredients = <EditableIngredientInput>[];
    if (rawIngredients is List) {
      for (final line in rawIngredients) {
        final parsed = parseIngredientLine(_cleanHtmlText(line.toString()));
        if (parsed != null) ingredients.add(parsed);
      }
    }

    final steps = _parseInstructions(map['recipeInstructions']);

    int kcal = 350;
    double protein = 15;
    double carbs = 35;
    double fat = 12;
    if (map['nutrition'] is Map<String, dynamic>) {
      final nut = map['nutrition'] as Map<String, dynamic>;
      kcal = _extractFirstNumber(nut['calories'])?.round() ?? kcal;
      protein = _extractFirstNumber(nut['proteinContent']) ?? protein;
      carbs = _extractFirstNumber(nut['carbohydrateContent']) ?? carbs;
      fat = _extractFirstNumber(nut['fatContent']) ?? fat;
    }

    return RecipeDraft(
      title: title,
      description: description,
      prepMinutes: prep,
      cookMinutes: cook,
      defaultServings: servings,
      ingredients: ingredients,
      steps: steps,
      kcalPerServing: kcal,
      proteinPerServing: protein,
      carbsPerServing: carbs,
      fatPerServing: fat,
      sourceUrl: sourceUrl,
    );
  }

  /// Parsează o rețetă din text simplu lipit (ex. din notițe, WhatsApp sau blog).
  static RecipeDraft parseFromPastedText(String rawText) {
    final lines = rawText
        .split(RegExp(r'\r?\n'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();

    if (lines.isEmpty) {
      throw const RecipeImportException('Lipește textul unei rețete înainte de import.');
    }

    var title = 'Rețetă importată';
    var startIndex = 0;

    // Prima linie (dacă nu e un header „Ingrediente:” și nu începe cu cifră/bulină) e titlul.
    final firstLower = lines.first.toLowerCase();
    if (!firstLower.startsWith('ingredient') &&
        !firstLower.startsWith('mod de') &&
        !firstLower.startsWith('prepar') &&
        !RegExp(r'^(\d+|[-•*])').hasMatch(lines.first)) {
      title = lines.first;
      startIndex = 1;
    }

    final ingredientLines = <String>[];
    final stepLines = <String>[];
    String mode = 'auto'; // 'ingredients' | 'steps' | 'auto'

    for (var i = startIndex; i < lines.length; i++) {
      final line = lines[i];
      final lower = line.toLowerCase();

      if (RegExp(r'^(ingrediente|ingredients)\s*:?$').hasMatch(lower)) {
        mode = 'ingredients';
        continue;
      }
      if (RegExp(
        r'^(mod de preparare|preparare|pași|pasi|instrucțiuni|instructiuni|directions|steps)\s*:?$',
      ).hasMatch(lower)) {
        mode = 'steps';
        continue;
      }

      if (mode == 'ingredients') {
        ingredientLines.add(line);
      } else if (mode == 'steps') {
        stepLines.add(line);
      } else {
        // Detectare euristică: liniile scurte cu cantități sau buline sunt ingrediente; frazele lungi sunt pași.
        final looksLikeIngredient =
            RegExp(r'^[-•*]?\s*\d+([.,]\d+)?\s*(g|kg|ml|l|buc|lg|lingur|can|praf|felii|căței|catei|leg)', caseSensitive: false)
                .hasMatch(line) ||
            (line.length < 55 && RegExp(r'^[-•*]').hasMatch(line));
        if (looksLikeIngredient && stepLines.isEmpty) {
          ingredientLines.add(line);
        } else {
          stepLines.add(line);
        }
      }
    }

    final parsedIngredients = ingredientLines
        .map(parseIngredientLine)
        .whereType<EditableIngredientInput>()
        .toList();

    final parsedSteps = stepLines.map((line) {
      final cleaned = line.replaceFirst(RegExp(r'^(\d+[.)]\s*|[-•*]\s*)'), '').trim();
      return RecipeStepModel(
        text: cleaned,
        timerSeconds: detectTimerSeconds(cleaned),
      );
    }).where((s) => s.text.isNotEmpty).toList();

    return RecipeDraft(
      title: title,
      ingredients: parsedIngredients,
      steps: parsedSteps,
    );
  }

  /// Parsează o linie de ingredient de tipul:
  /// "200 g ceapă", "2 linguri ulei de măsline", "1/2 lămâie", "3 ouă".
  static EditableIngredientInput? parseIngredientLine(String rawLine) {
    var line = rawLine
        .replaceFirst(RegExp(r'^[-•*▪]\s*'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (line.isEmpty) return null;

    // 1. Încearcă modelul: <cantitate> <unitate?> <nume>
    final regex = RegExp(
      r'^(\d+(?:[.,/]\d+)?)\s*(kg|g|grame|gram|gr|ml|l|litri|litru|bucăți|bucati|bucată|bucata|buc|lingurițe|lingurite|linguriță|lingurita|lgț|lgt|tsp|linguri|lingură|lingura|lg|tbsp|căni|cani|cană|cana|cup|cups|legături|legaturi|legătură|legatura|căței|catei|cățel|catel|felii|felie|pachete|pachet|conserve|conservă|conserva|praf)?\b\s*(?:de\s+)?(.+)$',
      caseSensitive: false,
    );

    final match = regex.firstMatch(line);
    if (match != null) {
      final qty = _parseFractionOrNumber(match.group(1)!) ?? 1.0;
      final rawUnit = match.group(2);
      final name = _capitalize(match.group(3)!.trim());
      if (name.isEmpty) return null;
      final unit = rawUnit != null && rawUnit.isNotEmpty
          ? UnitsCatalog.normalizeUnitKey(rawUnit)
          : 'buc';
      return EditableIngredientInput(
        name: name,
        quantity: qty,
        unit: unit,
        aisle: LidlAisle.guessFromName(name).key,
      );
    }

    // 2. Fallback: "<nume> - <cantitate> <unitate>"
    final reverseRegex = RegExp(
      r'^(.+?)\s*[-–:]\s*(\d+(?:[.,/]\d+)?)\s*([a-zA-ZăâîșțĂÂÎȘȚ]+)?$',
    );
    final revMatch = reverseRegex.firstMatch(line);
    if (revMatch != null) {
      final name = _capitalize(revMatch.group(1)!.trim());
      final qty = _parseFractionOrNumber(revMatch.group(2)!) ?? 1.0;
      final unit = revMatch.group(3) != null
          ? UnitsCatalog.normalizeUnitKey(revMatch.group(3)!)
          : 'buc';
      return EditableIngredientInput(
        name: name,
        quantity: qty,
        unit: unit,
        aisle: LidlAisle.guessFromName(name).key,
      );
    }

    final cleanName = _capitalize(line);
    return EditableIngredientInput(
      name: cleanName,
      quantity: 1,
      unit: 'buc',
      aisle: LidlAisle.guessFromName(cleanName).key,
    );
  }

  /// Parsează durate ISO-8601 (ex. `PT1H30M`, `PT25M`, `PT45S`) în minute.
  static int? parseIsoDurationMinutes(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    final match = RegExp(r'P(?:(\d+)D)?T?(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?')
        .firstMatch(iso.toUpperCase());
    if (match == null) return null;
    final days = int.tryParse(match.group(1) ?? '') ?? 0;
    final hours = int.tryParse(match.group(2) ?? '') ?? 0;
    final mins = int.tryParse(match.group(3) ?? '') ?? 0;
    final secs = int.tryParse(match.group(4) ?? '') ?? 0;
    final total = days * 1440 + hours * 60 + mins + (secs >= 30 ? 1 : 0);
    return total > 0 ? total : null;
  }

  /// Detectează automat un timp în textul unui pas (ex. „coace 20 minute” -> 1200 s).
  static int? detectTimerSeconds(String stepText) {
    final lower = stepText.toLowerCase();
    final hourMatch = RegExp(r'(\d+)\s*(ore|oră|ora|h\b)').firstMatch(lower);
    if (hourMatch != null) {
      final h = int.tryParse(hourMatch.group(1)!) ?? 0;
      if (h > 0 && h <= 6) return h * 3600;
    }
    final minMatch =
        RegExp(r'(\d+)\s*(minute|minut|min\b)').firstMatch(lower);
    if (minMatch != null) {
      final m = int.tryParse(minMatch.group(1)!) ?? 0;
      if (m > 0 && m <= 240) return m * 60;
    }
    final secMatch =
        RegExp(r'(\d+)\s*(secunde|secundă|sec\b)').firstMatch(lower);
    if (secMatch != null) {
      final s = int.tryParse(secMatch.group(1)!) ?? 0;
      if (s > 0 && s <= 300) return s;
    }
    return null;
  }

  static List<RecipeStepModel> _parseInstructions(dynamic raw) {
    final steps = <RecipeStepModel>[];
    void addStepText(String text) {
      final clean = _cleanHtmlText(text);
      if (clean.isEmpty) return;
      steps.add(
        RecipeStepModel(text: clean, timerSeconds: detectTimerSeconds(clean)),
      );
    }

    if (raw is String) {
      for (final line in raw.split(RegExp(r'\r?\n'))) {
        addStepText(line);
      }
    } else if (raw is List) {
      for (final item in raw) {
        if (item is String) {
          addStepText(item);
        } else if (item is Map<String, dynamic>) {
          if (item['text'] != null) {
            addStepText(item['text'].toString());
          } else if (item['itemListElement'] is List) {
            steps.addAll(_parseInstructions(item['itemListElement']));
          }
        }
      }
    }
    return steps;
  }

  static int? _parseServings(dynamic raw) {
    if (raw == null) return null;
    if (raw is int) return raw;
    if (raw is List && raw.isNotEmpty) return _parseServings(raw.first);
    return _extractFirstNumber(raw)?.round();
  }

  static double? _extractFirstNumber(dynamic raw) {
    if (raw == null) return null;
    if (raw is num) return raw.toDouble();
    final match = RegExp(r'(\d+(?:[.,]\d+)?)').firstMatch(raw.toString());
    if (match == null) return null;
    return double.tryParse(match.group(1)!.replaceAll(',', '.'));
  }

  static double? _parseFractionOrNumber(String text) {
    final trimmed = text.trim().replaceAll(',', '.');
    if (trimmed.contains('/')) {
      final parts = trimmed.split('/');
      if (parts.length == 2) {
        final a = double.tryParse(parts[0]);
        final b = double.tryParse(parts[1]);
        if (a != null && b != null && b != 0) return a / b;
      }
    }
    return double.tryParse(trimmed);
  }

  static String _cleanHtmlText(String input) {
    final parsed = html_parser.parseFragment(input);
    return (parsed.text ?? input).replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }
}
