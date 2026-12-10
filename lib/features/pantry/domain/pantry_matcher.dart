import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';

const _pantryStaples = <String>{
  'sare',
  'piper negru',
  'apa',
  'ulei de masline',
  'ulei de floarea-soarelui',
};

class PantryRecipeMatch {
  const PantryRecipeMatch({
    required this.recipe,
    required this.matchedCount,
    required this.totalCount,
    required this.missingIngredients,
    required this.usesExpiringSoonCount,
  });

  final Recipe recipe;
  final int matchedCount;
  final int totalCount;
  final List<RecipeIngredientWithDetails> missingIngredients;
  final int usesExpiringSoonCount;

  double get matchRatio => totalCount == 0 ? 0 : matchedCount / totalCount;
  int get matchPercent => (matchRatio * 100).round();
}

class PantryMatcher {
  /// Calculează ce rețete poți găti cu ce ai deja în cămară, ordonând după:
  /// 1) procentul de ingrediente disponibile,
  /// 2) prioritate pentru rețetele care folosesc ingrediente care expiră curând,
  /// 3) numărul cât mai mic de ingrediente lipsă.
  static List<PantryRecipeMatch> findCookableRecipes({
    required List<Recipe> recipes,
    required Map<String, List<RecipeIngredientWithDetails>> ingredientsByRecipe,
    required List<PantryItem> pantryItems,
    int expirySoonDays = 3,
    int limit = 40,
  }) {
    final activePantry = pantryItems.where((p) => p.quantity > 0).toList();
    if (activePantry.isEmpty) return const [];

    final now = DateTime.now();
    final soonCutoff =
        DateTime(now.year, now.month, now.day).add(Duration(days: expirySoonDays));

    final pantryIds = <String>{};
    final pantryNormNames = <String>{};
    final expiringIds = <String>{};
    final expiringNames = <String>{};

    for (final p in activePantry) {
      final norm = normalizeRo(p.name);
      if (p.ingredientId != null) pantryIds.add(p.ingredientId!);
      pantryNormNames.add(norm);

      if (p.expiryDate != null && !p.expiryDate!.isAfter(soonCutoff)) {
        if (p.ingredientId != null) expiringIds.add(p.ingredientId!);
        expiringNames.add(norm);
      }
    }

    final matches = <PantryRecipeMatch>[];

    for (final recipe in recipes) {
      if (recipe.isBlocked) continue;
      final ings = ingredientsByRecipe[recipe.id] ?? const [];
      if (ings.isEmpty) continue;

      final meaningful = ings
          .where((i) => !_pantryStaples.contains(i.ingredient.normalizedName))
          .toList();
      final checkList = meaningful.isEmpty ? ings : meaningful;

      var matched = 0;
      var expiringUsed = 0;
      final missing = <RecipeIngredientWithDetails>[];

      for (final item in checkList) {
        final ingId = item.ingredient.id;
        final norm = item.ingredient.normalizedName;
        final inPantry = pantryIds.contains(ingId) ||
            pantryNormNames.contains(norm) ||
            pantryNormNames.any((p) => p.contains(norm) || norm.contains(p));

        if (inPantry) {
          matched++;
          if (expiringIds.contains(ingId) ||
              expiringNames.contains(norm) ||
              expiringNames.any((e) => e.contains(norm) || norm.contains(e))) {
            expiringUsed++;
          }
        } else {
          missing.add(item);
        }
      }

      if (matched == 0) continue;

      matches.add(
        PantryRecipeMatch(
          recipe: recipe,
          matchedCount: matched,
          totalCount: checkList.length,
          missingIngredients: missing,
          usesExpiringSoonCount: expiringUsed,
        ),
      );
    }

    matches.sort((a, b) {
      // Bonus pentru ingrediente care expiră curând (anti-risipă)
      final scoreA = a.matchRatio + (a.usesExpiringSoonCount * 0.08);
      final scoreB = b.matchRatio + (b.usesExpiringSoonCount * 0.08);
      final cmp = scoreB.compareTo(scoreA);
      if (cmp != 0) return cmp;
      final missCmp =
          a.missingIngredients.length.compareTo(b.missingIngredients.length);
      if (missCmp != 0) return missCmp;
      return a.recipe.totalMinutes.compareTo(b.recipe.totalMinutes);
    });

    return matches.take(limit).toList();
  }
}
