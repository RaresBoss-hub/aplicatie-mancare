import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';

enum RecipeSortOption {
  alphabetical('Alfabetic (A–Z)'),
  quickest('Cel mai rapid'),
  highestRated('Cel mai bun rating'),
  lowestCalories('Cele mai puține kcal'),
  mostCooked('Cele mai gătite');

  const RecipeSortOption(this.label);
  final String label;
}

class RecipeFilterState {
  const RecipeFilterState({
    this.query = '',
    this.dietKey,
    this.mealTypeKey,
    this.cuisine,
    this.maxMinutes,
    this.ingredientQuery = '',
    this.onlyFavorites = false,
    this.onlyCustom = false,
    this.hideBlocked = true,
    this.sortBy = RecipeSortOption.alphabetical,
  });

  final String query;
  final String? dietKey;
  final String? mealTypeKey;
  final String? cuisine;
  final int? maxMinutes;
  final String ingredientQuery;
  final bool onlyFavorites;
  final bool onlyCustom;
  final bool hideBlocked;
  final RecipeSortOption sortBy;

  int get activeFilterCount {
    var count = 0;
    if (dietKey != null) count++;
    if (mealTypeKey != null) count++;
    if (cuisine != null) count++;
    if (maxMinutes != null) count++;
    if (ingredientQuery.trim().isNotEmpty) count++;
    if (onlyFavorites) count++;
    if (onlyCustom) count++;
    return count;
  }

  RecipeFilterState copyWith({
    String? query,
    String? Function()? dietKey,
    String? Function()? mealTypeKey,
    String? Function()? cuisine,
    int? Function()? maxMinutes,
    String? ingredientQuery,
    bool? onlyFavorites,
    bool? onlyCustom,
    bool? hideBlocked,
    RecipeSortOption? sortBy,
  }) {
    return RecipeFilterState(
      query: query ?? this.query,
      dietKey: dietKey != null ? dietKey() : this.dietKey,
      mealTypeKey: mealTypeKey != null ? mealTypeKey() : this.mealTypeKey,
      cuisine: cuisine != null ? cuisine() : this.cuisine,
      maxMinutes: maxMinutes != null ? maxMinutes() : this.maxMinutes,
      ingredientQuery: ingredientQuery ?? this.ingredientQuery,
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
      onlyCustom: onlyCustom ?? this.onlyCustom,
      hideBlocked: hideBlocked ?? this.hideBlocked,
      sortBy: sortBy ?? this.sortBy,
    );
  }
}

List<Recipe> applyRecipeFilters({
  required List<Recipe> recipes,
  required RecipeFilterState filter,
  required Map<String, List<String>> normalizedIngredientsByRecipe,
}) {
  final normQuery = normalizeRo(filter.query);
  final normIngQuery = normalizeRo(filter.ingredientQuery);

  final filtered = recipes.where((r) {
    if (filter.hideBlocked && r.isBlocked) return false;
    if (filter.onlyFavorites && !r.isFavorite) return false;
    if (filter.onlyCustom && !r.isCustom) return false;

    if (filter.dietKey != null && !r.dietTags.contains(filter.dietKey)) {
      return false;
    }
    if (filter.mealTypeKey != null &&
        !r.mealTypes.contains(filter.mealTypeKey)) {
      return false;
    }
    if (filter.cuisine != null && r.cuisine != filter.cuisine) {
      return false;
    }
    if (filter.maxMinutes != null && r.totalMinutes > filter.maxMinutes!) {
      return false;
    }

    final ings = normalizedIngredientsByRecipe[r.id] ?? const [];
    if (normIngQuery.isNotEmpty) {
      final hasIng = ings.any((i) => i.contains(normIngQuery));
      if (!hasIng) return false;
    }

    if (normQuery.isNotEmpty) {
      final inTitle = normalizeRo(r.title).contains(normQuery);
      final inDesc = normalizeRo(r.description).contains(normQuery);
      final inCuisine = normalizeRo(r.cuisine).contains(normQuery);
      final inIngs = ings.any((i) => i.contains(normQuery));
      if (!inTitle && !inDesc && !inCuisine && !inIngs) return false;
    }

    return true;
  }).toList();

  filtered.sort((a, b) {
    switch (filter.sortBy) {
      case RecipeSortOption.alphabetical:
        return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      case RecipeSortOption.quickest:
        final cmp = a.totalMinutes.compareTo(b.totalMinutes);
        return cmp != 0 ? cmp : a.title.compareTo(b.title);
      case RecipeSortOption.highestRated:
        final cmp = b.rating.compareTo(a.rating);
        if (cmp != 0) return cmp;
        if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
        return a.title.compareTo(b.title);
      case RecipeSortOption.lowestCalories:
        final cmp = a.kcalPerServing.compareTo(b.kcalPerServing);
        return cmp != 0 ? cmp : a.title.compareTo(b.title);
      case RecipeSortOption.mostCooked:
        final cmp = b.timesCooked.compareTo(a.timesCooked);
        return cmp != 0 ? cmp : a.title.compareTo(b.title);
    }
  });

  return filtered;
}
