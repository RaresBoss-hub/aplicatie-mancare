import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/widgets/empty_state_view.dart';
import 'package:masamea/core/widgets/recipe_category_visual.dart';
import 'package:masamea/features/recipes/domain/recipe_filter.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';
import 'package:masamea/features/shopping/domain/cost_calculator.dart';

class RecipesScreen extends ConsumerStatefulWidget {
  const RecipesScreen({super.key});

  @override
  ConsumerState<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends ConsumerState<RecipesScreen> {
  static const int _pageSize = 24;

  final _searchCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  Timer? _debounce;
  int _visibleCount = _pageSize;

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollCtrl.hasClients) return;
    if (_scrollCtrl.position.extentAfter < 360) {
      setState(() => _visibleCount += _pageSize);
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      _visibleCount = _pageSize;
      ref
          .read(recipeFilterProvider.notifier)
          .update((s) => s.copyWith(query: value));
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(recipeFilterProvider);
    final recipesAsync = ref.watch(filteredRecipeSummariesProvider);
    final costsMap = ref.watch(recipeCostsMapProvider).asData?.value ??
        const <String, RecipeCostBreakdown>{};
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: recipesAsync.maybeWhen(
          data: (list) => Text('Rețete (${list.length})'),
          orElse: () => const Text('Rețete'),
        ),
        actions: [
          PopupMenuButton<RecipeSortOption>(
            tooltip: 'Sortează',
            icon: const Icon(Icons.sort_rounded),
            initialValue: filter.sortBy,
            onSelected: (opt) {
              setState(() => _visibleCount = _pageSize);
              ref
                  .read(recipeFilterProvider.notifier)
                  .update((s) => s.copyWith(sortBy: opt));
            },
            itemBuilder: (_) => RecipeSortOption.values
                .map(
                  (opt) => PopupMenuItem(
                    value: opt,
                    child: Row(
                      children: [
                        Icon(
                          opt == filter.sortBy
                              ? Icons.check_rounded
                              : Icons.circle_outlined,
                          size: 18,
                          color: opt == filter.sortBy ? scheme.primary : null,
                        ),
                        const SizedBox(width: 10),
                        Text(opt.label),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          IconButton(
            tooltip: 'Filtre avansate',
            onPressed: () => _openFilterSheet(context),
            icon: Badge(
              isLabelVisible: filter.activeFilterCount > 0,
              label: Text('${filter.activeFilterCount}'),
              child: const Icon(Icons.tune_rounded),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddMenu(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Adaugă'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: 'Caută rețetă, bucătărie sau ingredient...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchCtrl.text.isNotEmpty || filter.query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Șterge căutarea',
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _debounce?.cancel();
                          _searchCtrl.clear();
                          setState(() => _visibleCount = _pageSize);
                          ref
                              .read(recipeFilterProvider.notifier)
                              .update((s) => s.copyWith(query: ''));
                        },
                      )
                    : null,
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      Icons.savings_outlined,
                      size: 16,
                      color: filter.onlyBudgetFriendly ? AppColors.primary : null,
                    ),
                    label: const Text('Ieftine'),
                    selected: filter.onlyBudgetFriendly,
                    onSelected: (v) {
                      HapticFeedback.selectionClick();
                      setState(() => _visibleCount = _pageSize);
                      ref
                          .read(recipeFilterProvider.notifier)
                          .update((s) => s.copyWith(onlyBudgetFriendly: v));
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      filter.onlyFavorites
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 16,
                      color: filter.onlyFavorites ? AppColors.secondary : null,
                    ),
                    label: const Text('Favorite'),
                    selected: filter.onlyFavorites,
                    onSelected: (v) {
                      HapticFeedback.selectionClick();
                      setState(() => _visibleCount = _pageSize);
                      ref
                          .read(recipeFilterProvider.notifier)
                          .update((s) => s.copyWith(onlyFavorites: v));
                    },
                  ),
                ),
                ...[
                  ('gym_budget', 'Sală ieftine'),
                  ('high_protein', 'High protein'),
                  ('meal_prep', 'Meal prep'),
                  ('post_antrenament', 'Post-antrenament'),
                  ('bulk', 'Bulk'),
                  ('cut', 'Cut'),
                ].map((opt) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(opt.$2),
                      selected: filter.fitnessTagKey == opt.$1,
                      onSelected: (v) {
                        setState(() => _visibleCount = _pageSize);
                        ref.read(recipeFilterProvider.notifier).update(
                              (s) => s.copyWith(
                                fitnessTagKey: () => v ? opt.$1 : null,
                              ),
                            );
                      },
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('≤ 20 min'),
                    selected: filter.maxMinutes == 20,
                    onSelected: (v) {
                      setState(() => _visibleCount = _pageSize);
                      ref.read(recipeFilterProvider.notifier).update(
                            (s) => s.copyWith(maxMinutes: () => v ? 20 : null),
                          );
                    },
                  ),
                ),
                ...MealType.values.map((m) {
                  final selected = filter.mealTypeKey == m.key;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(m.label),
                      selected: selected,
                      onSelected: (v) {
                        setState(() => _visibleCount = _pageSize);
                        ref.read(recipeFilterProvider.notifier).update(
                              (s) => s.copyWith(
                                mealTypeKey: () => v ? m.key : null,
                              ),
                            );
                      },
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('Rețetele mele'),
                    selected: filter.onlyCustom,
                    onSelected: (v) {
                      setState(() => _visibleCount = _pageSize);
                      ref
                          .read(recipeFilterProvider.notifier)
                          .update((s) => s.copyWith(onlyCustom: v));
                    },
                  ),
                ),
                if (filter.activeFilterCount > 0 || filter.query.isNotEmpty)
                  ActionChip(
                    avatar: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Resetează'),
                    onPressed: () {
                      _debounce?.cancel();
                      _searchCtrl.clear();
                      setState(() => _visibleCount = _pageSize);
                      ref.read(recipeFilterProvider.notifier).reset();
                    },
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: recipesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Eroare: $e')),
              data: (recipes) {
                if (recipes.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'Nicio rețetă găsită',
                    subtitle:
                        'Încearcă să elimini unele filtre sau adaugă propria ta rețetă.',
                    actionLabel: 'Resetează filtrele',
                    onAction: () {
                      _debounce?.cancel();
                      _searchCtrl.clear();
                      setState(() => _visibleCount = _pageSize);
                      ref.read(recipeFilterProvider.notifier).reset();
                    },
                  );
                }

                final displayCount = recipes.length < _visibleCount
                    ? recipes.length
                    : _visibleCount;
                final hasMore = displayCount < recipes.length;

                return ListView.builder(
                  controller: _scrollCtrl,
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
                  itemCount: displayCount + (hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= displayCount) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Center(
                          child: OutlinedButton(
                            onPressed: () =>
                                setState(() => _visibleCount += _pageSize),
                            child: Text(
                              'Încarcă mai multe (${recipes.length - displayCount} rămase)',
                            ),
                          ),
                        ),
                      );
                    }
                    final recipe = recipes[index];
                    return RepaintBoundary(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _RecipeCard(
                          recipe: recipe,
                          cost: costsMap[recipe.id],
                          onTap: () => context.push('/recipes/${recipe.id}'),
                          onToggleFav: () {
                            HapticFeedback.lightImpact();
                            ref.read(recipeRepositoryProvider).toggleFavorite(
                                  recipe.id,
                                  recipe.isFavorite,
                                );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openAddMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.edit_note_rounded),
              ),
              title: const Text('Creează rețetă proprie'),
              subtitle: const Text('Adaugă manual ingrediente, pași și poză'),
              onTap: () {
                Navigator.pop(ctx);
                context.push('/recipes/new');
              },
            ),
            ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.link_rounded),
              ),
              title: const Text('Importă dintr-un URL'),
              subtitle: const Text('Extrage automat rețeta (schema.org/Recipe)'),
              onTap: () {
                Navigator.pop(ctx);
                context.push('/recipes/import?tab=url');
              },
            ),
            ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.content_paste_rounded),
              ),
              title: const Text('Importă din text lipit'),
              subtitle: const Text('Lipește rețeta din WhatsApp, notițe sau blog'),
              onTap: () {
                Navigator.pop(ctx);
                context.push('/recipes/import?tab=text');
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _openFilterSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => const _RecipeFilterSheet(),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({
    required this.recipe,
    required this.cost,
    required this.onTap,
    required this.onToggleFav,
  });

  final RecipeSummary recipe;
  final RecipeCostBreakdown? cost;
  final VoidCallback onTap;
  final VoidCallback onToggleFav;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final diff = RecipeDifficulty.fromKey(recipe.difficulty);

    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                RecipeImageCard(
                  category: recipe.imageCategory,
                  imagePath: recipe.imagePath,
                  height: 128,
                  borderRadius: 0,
                  badge: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0x99000000),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.schedule_rounded,
                            size: 13,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${recipe.totalMinutes} min • ${recipe.cuisine}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Color(0x73000000),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: recipe.isFavorite
                          ? 'Scoate de la favorite'
                          : 'Adaugă la favorite',
                      icon: Icon(
                        recipe.isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: recipe.isFavorite
                            ? const Color(0xFFFF6B6B)
                            : Colors.white,
                      ),
                      onPressed: onToggleFav,
                    ),
                  ),
                ),
                if (recipe.isCustom)
                  Positioned(
                    bottom: 8,
                    left: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        child: Text(
                          'Rețeta mea',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          recipe.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (recipe.rating > 0) ...[
                        const SizedBox(width: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: Color(0xFFF59E0B),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '${recipe.rating}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                  if (recipe.description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${recipe.kcalPerServing} kcal • P ${recipe.proteinPerServing.round()}g'
                          '${cost != null && cost!.costPerServing > 0 ? ' • ${cost!.hasUnconfirmedPrices ? '~' : ''}${cost!.costPerServing.toStringAsFixed(2)} lei/porție' : ''}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${diff.label} • ${recipe.defaultServings} porții',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecipeFilterSheet extends ConsumerStatefulWidget {
  const _RecipeFilterSheet();

  @override
  ConsumerState<_RecipeFilterSheet> createState() => _RecipeFilterSheetState();
}

class _RecipeFilterSheetState extends ConsumerState<_RecipeFilterSheet> {
  late final TextEditingController _ingCtrl;
  Timer? _ingDebounce;

  @override
  void initState() {
    super.initState();
    _ingCtrl = TextEditingController(
      text: ref.read(recipeFilterProvider).ingredientQuery,
    );
  }

  @override
  void dispose() {
    _ingDebounce?.cancel();
    _ingCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(recipeFilterProvider);
    final notifier = ref.read(recipeFilterProvider.notifier);
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      maxChildSize: 0.92,
      builder: (context, scrollCtrl) {
        return ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          children: [
            Row(
              children: [
                Text(
                  'Filtrează rețetele',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    _ingCtrl.clear();
                    notifier.reset();
                  },
                  child: const Text('Resetează'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'După ingredient',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _ingCtrl,
              decoration: const InputDecoration(
                hintText: 'Ex: piept de pui, ciuperci, orez...',
                prefixIcon: Icon(Icons.egg_outlined),
              ),
              onChanged: (v) {
                _ingDebounce?.cancel();
                _ingDebounce = Timer(const Duration(milliseconds: 300), () {
                  if (mounted) {
                    notifier.update((s) => s.copyWith(ingredientQuery: v));
                  }
                });
              },
            ),
            const SizedBox(height: 18),
            Text(
              'Obiectiv sală & stil',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                ('gym_budget', 'Sală ieftine'),
                ('high_protein', 'High protein'),
                ('meal_prep', 'Meal prep'),
                ('post_antrenament', 'Post-antrenament'),
                ('bulk', 'Bulk'),
                ('cut', 'Cut'),
                ('rapid', 'Rapid'),
              ].map((opt) {
                return ChoiceChip(
                  label: Text(opt.$2),
                  selected: filter.fitnessTagKey == opt.$1,
                  onSelected: (v) => notifier.update(
                    (s) => s.copyWith(
                      fitnessTagKey: () => v ? opt.$1 : null,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            Text(
              'Dietă',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: DietType.values.map((d) {
                return ChoiceChip(
                  label: Text(d.label),
                  selected: filter.dietKey == d.key,
                  onSelected: (v) => notifier.update(
                    (s) => s.copyWith(dietKey: () => v ? d.key : null),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            Text(
              'Tip de masă',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MealType.values.map((m) {
                return ChoiceChip(
                  label: Text(m.label),
                  selected: filter.mealTypeKey == m.key,
                  onSelected: (v) => notifier.update(
                    (s) => s.copyWith(mealTypeKey: () => v ? m.key : null),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            Text(
              'Timp maxim total',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [15, 20, 30, 45, 60].map((min) {
                return ChoiceChip(
                  label: Text('≤ $min min'),
                  selected: filter.maxMinutes == min,
                  onSelected: (v) => notifier.update(
                    (s) => s.copyWith(maxMinutes: () => v ? min : null),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            Text(
              'Bucătărie',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: kAvailableCuisines.map((c) {
                return ChoiceChip(
                  label: Text(c),
                  selected: filter.cuisine == c,
                  onSelected: (v) => notifier.update(
                    (s) => s.copyWith(cuisine: () => v ? c : null),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Doar rețete ieftine (≤ 9 lei/porție)'),
              value: filter.onlyBudgetFriendly,
              onChanged: (v) =>
                  notifier.update((s) => s.copyWith(onlyBudgetFriendly: v)),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Doar favorite'),
              value: filter.onlyFavorites,
              onChanged: (v) =>
                  notifier.update((s) => s.copyWith(onlyFavorites: v)),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Doar rețetele mele proprii'),
              value: filter.onlyCustom,
              onChanged: (v) =>
                  notifier.update((s) => s.copyWith(onlyCustom: v)),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aplică filtrele'),
            ),
          ],
        );
      },
    );
  }
}
