import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/widgets/recipe_category_visual.dart';
import 'package:masamea/features/planner/presentation/planner_sheets.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';

class RecipeDetailScreen extends ConsumerStatefulWidget {
  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
    this.initialServings,
  });

  final String recipeId;
  final int? initialServings;

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  int? _servings;

  @override
  Widget build(BuildContext context) {
    final recipeAsync = ref.watch(recipeByIdStreamProvider(widget.recipeId));
    final ingsAsync =
        ref.watch(recipeIngredientsStreamProvider(widget.recipeId));
    final householdSize =
        ref.watch(userPreferencesProvider).asData?.value.householdSize ?? 2;

    return recipeAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Eroare: $e')),
      ),
      data: (recipe) {
        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Rețeta nu a fost găsită.')),
          );
        }

        final servings = _servings ?? widget.initialServings ?? householdSize;
        final scale = servings /
            (recipe.defaultServings > 0 ? recipe.defaultServings : 1);
        final steps = recipe.steps;
        final diff = RecipeDifficulty.fromKey(recipe.difficulty);
        final theme = Theme.of(context);

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 230,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: RecipeImageCard(
                    category: recipe.imageCategory,
                    imagePath: recipe.imagePath,
                    height: 260,
                    borderRadius: 0,
                  ),
                ),
                actions: [
                  IconButton(
                    tooltip: recipe.isFavorite
                        ? 'Scoate de la favorite'
                        : 'Adaugă la favorite',
                    icon: Icon(
                      recipe.isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color:
                          recipe.isFavorite ? const Color(0xFFFF6B6B) : null,
                    ),
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      ref
                          .read(recipeRepositoryProvider)
                          .toggleFavorite(recipe.id, recipe.isFavorite);
                    },
                  ),
                  PopupMenuButton<String>(
                    onSelected: (action) =>
                        _handleMenuAction(context, recipe, action),
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.edit_outlined),
                          title: Text('Editează rețeta'),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'block',
                        child: ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            recipe.isBlocked
                                ? Icons.restore_rounded
                                : Icons.block_rounded,
                          ),
                          title: Text(
                            recipe.isBlocked
                                ? 'Permite din nou în plan'
                                : 'Nu mai vreau aceasta',
                          ),
                        ),
                      ),
                      if (recipe.isCustom)
                        const PopupMenuItem(
                          value: 'delete',
                          child: ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.delete_outline_rounded,
                              color: AppColors.danger,
                            ),
                            title: Text(
                              'Șterge rețeta',
                              style: TextStyle(color: AppColors.danger),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 110),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (recipe.isBlocked)
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.danger.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.block_rounded,
                                color: AppColors.danger,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Marcată „Nu mai vreau” — exclusă din planul automat.',
                                ),
                              ),
                              TextButton(
                                onPressed: () => ref
                                    .read(recipeRepositoryProvider)
                                    .setBlocked(recipe.id, false),
                                child: const Text('Deblochează'),
                              ),
                            ],
                          ),
                        ),
                      Text(
                        recipe.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (recipe.description.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          recipe.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _MetaPill(
                            icon: Icons.timer_outlined,
                            label: 'Preg. ${recipe.prepMinutes}m',
                          ),
                          const SizedBox(width: 8),
                          _MetaPill(
                            icon: Icons.local_fire_department_outlined,
                            label: 'Gătit ${recipe.cookMinutes}m',
                          ),
                          const SizedBox(width: 8),
                          _MetaPill(
                            icon: Icons.signal_cellular_alt_rounded,
                            label: diff.label,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(recipe.cuisine),
                          ),
                          ...recipe.mealTypes.map(
                            (m) => Chip(
                              visualDensity: VisualDensity.compact,
                              label: Text(MealType.fromKey(m).label),
                            ),
                          ),
                          ...recipe.dietTags
                              .where((d) => d != 'omnivor')
                              .map((d) {
                            final diet = DietType.fromKey(d);
                            return Chip(
                              visualDensity: VisualDensity.compact,
                              label: Text(diet?.label ?? d),
                            );
                          }),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Rating personal 1–5 stele
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              const Text(
                                'Nota ta:',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(width: 8),
                              ...List.generate(5, (i) {
                                final star = i + 1;
                                final filled = star <= recipe.rating;
                                return IconButton(
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                    minWidth: 34,
                                    minHeight: 34,
                                  ),
                                  tooltip: '$star stele',
                                  icon: Icon(
                                    filled
                                        ? Icons.star_rounded
                                        : Icons.star_border_rounded,
                                    color: const Color(0xFFF59E0B),
                                    size: 26,
                                  ),
                                  onPressed: () {
                                    HapticFeedback.selectionClick();
                                    ref
                                        .read(recipeRepositoryProvider)
                                        .setRating(
                                          recipe.id,
                                          recipe.rating == star ? 0 : star,
                                        );
                                  },
                                );
                              }),
                              const Spacer(),
                              if (recipe.timesCooked > 0)
                                Text(
                                  'Gătită de ${recipe.timesCooked}×',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      // Valori nutriționale pe porție
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Valori nutriționale aproximative / porție',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  _MacroBox(
                                    value: '${recipe.kcalPerServing}',
                                    label: 'kcal',
                                    color: AppColors.secondary,
                                  ),
                                  _MacroBox(
                                    value: '${recipe.proteinPerServing.round()}g',
                                    label: 'Proteine',
                                    color: AppColors.primary,
                                  ),
                                  _MacroBox(
                                    value: '${recipe.carbsPerServing.round()}g',
                                    label: 'Carbohidrați',
                                    color: const Color(0xFF1E88E5),
                                  ),
                                  _MacroBox(
                                    value: '${recipe.fatPerServing.round()}g',
                                    label: 'Grăsimi',
                                    color: const Color(0xFFD97706),
                                  ),
                                ],
                              ),
                              Builder(
                                builder: (_) {
                                  final items = ingsAsync.asData?.value ?? const [];
                                  final costPer100P = _estimateRecipeCostPer100gProtein(
                                    recipe: recipe,
                                    ingredients: items,
                                  );
                                  if (costPer100P == null) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Text(
                                      'Cost estimat / 100g proteine (din prețurile tale): ~${costPer100P.toStringAsFixed(2)} lei • Densitate: ${recipe.proteinPer100Kcal.toStringAsFixed(1)}g P / 100 kcal',
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: AppColors.secondary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      // Ingrediente + scalare porții
                      Row(
                        children: [
                          Text(
                            'Ingrediente',
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          Container(
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: 'Mai puține porții',
                                  onPressed: servings > 1
                                      ? () {
                                          HapticFeedback.selectionClick();
                                          setState(() => _servings = servings - 1);
                                        }
                                      : null,
                                  icon: const Icon(Icons.remove_rounded),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  child: Text(
                                    '$servings ${servings == 1 ? 'porție' : 'porții'}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: 'Mai multe porții',
                                  onPressed: servings < 16
                                      ? () {
                                          HapticFeedback.selectionClick();
                                          setState(() => _servings = servings + 1);
                                        }
                                      : null,
                                  icon: const Icon(Icons.add_rounded),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ingsAsync.when(
                        loading: () => const LinearProgressIndicator(),
                        error: (e, _) => Text('Eroare: $e'),
                        data: (items) {
                          if (items.isEmpty) {
                            return const Text('Niciun ingredient adăugat.');
                          }
                          return Card(
                            child: Column(
                              children: [
                                for (var i = 0; i < items.length; i++) ...[
                                  _IngredientRow(
                                    item: items[i],
                                    scale: scale,
                                  ),
                                  if (i < items.length - 1)
                                    const Divider(height: 1, indent: 16),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Mod de preparare',
                        style: theme.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      if (steps.isEmpty)
                        const Text('Nu sunt pași definiți pentru această rețetă.')
                      else
                        ...List.generate(steps.length, (idx) {
                          final step = steps[idx];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 14,
                                      backgroundColor: theme.colorScheme.primary,
                                      foregroundColor: Colors.white,
                                      child: Text(
                                        '${idx + 1}',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            step.text,
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(height: 1.45),
                                          ),
                                          if (step.timerSeconds != null &&
                                              step.timerSeconds! > 0) ...[
                                            const SizedBox(height: 6),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.timer_outlined,
                                                  size: 15,
                                                  color: theme
                                                      .colorScheme.secondary,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  'Cronometru: ${_formatDuration(step.timerSeconds!)}',
                                                  style: theme
                                                      .textTheme.labelSmall
                                                      ?.copyWith(
                                                    color: theme
                                                        .colorScheme.secondary,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomSheet: SafeArea(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                border: Border(
                  top: BorderSide(
                    color: theme.dividerColor.withValues(alpha: 0.25),
                  ),
                ),
              ),
              child: Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () => showAddRecipeToPlanDialog(
                      context,
                      ref,
                      recipe: recipe,
                      servings: servings,
                    ),
                    icon: const Icon(Icons.calendar_month_outlined, size: 18),
                    label: const Text('În plan'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => context.push(
                        '/recipes/${recipe.id}/cook?servings=$servings',
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Mod Gătește'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleMenuAction(
    BuildContext context,
    Recipe recipe,
    String action,
  ) async {
    final repo = ref.read(recipeRepositoryProvider);
    if (action == 'edit') {
      context.push('/recipes/${recipe.id}/edit');
    } else if (action == 'block') {
      await repo.setBlocked(recipe.id, !recipe.isBlocked);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            recipe.isBlocked
                ? 'Rețeta poate apărea din nou în plan.'
                : 'Rețeta nu va mai fi inclusă în planul generat.',
          ),
        ),
      );
    } else if (action == 'delete') {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Ștergi rețeta?'),
          content: Text(
            'Rețeta „${recipe.title}” va fi ștearsă definitiv din bibliotecă.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Anulează'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Șterge'),
            ),
          ],
        ),
      );
      if (confirm == true) {
        await repo.deleteRecipe(recipe.id);
        if (context.mounted) context.pop();
      }
    }
  }

  static double? _estimateRecipeCostPer100gProtein({
    required Recipe recipe,
    required List<RecipeIngredientWithDetails> ingredients,
  }) {
    if (recipe.proteinPerServing <= 0 || ingredients.isEmpty) return null;
    var totalRecipeCost = 0.0;
    var pricedCount = 0;
    for (final item in ingredients) {
      final ing = item.ingredient;
      if (ing.estimatedPrice == null || ing.estimatedPrice! <= 0) continue;
      pricedCount++;
      if (ing.priceReferenceQty != null &&
          ing.priceReferenceQty! > 0 &&
          ing.priceReferenceUnit != null) {
        final conv = UnitsCatalog.convert(
          item.recipeIngredient.quantity,
          item.recipeIngredient.unit,
          ing.priceReferenceUnit!,
        );
        if (conv != null) {
          totalRecipeCost += ing.estimatedPrice! * (conv / ing.priceReferenceQty!);
          continue;
        }
      }
      totalRecipeCost += ing.estimatedPrice!;
    }
    if (pricedCount == 0 || totalRecipeCost <= 0) return null;
    final totalProtein = recipe.proteinPerServing *
        (recipe.defaultServings > 0 ? recipe.defaultServings : 1);
    return (totalRecipeCost / totalProtein) * 100.0;
  }

  static String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m > 0 && s == 0) return '$m min';
    if (m > 0) return '$m min ${s}s';
    return '$s sec';
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: scheme.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _MacroBox extends StatelessWidget {
  const _MacroBox({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({required this.item, required this.scale});

  final RecipeIngredientWithDetails item;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final scaledQty = item.recipeIngredient.quantity * scale;
    final unit = UnitsCatalog.resolve(item.recipeIngredient.unit);
    final display = (unit.dimension == UnitDimension.mass ||
            unit.dimension == UnitDimension.volume)
        ? UnitsCatalog.normalizeDisplay(
            scaledQty * unit.toBaseFactor,
            unit.dimension,
            preferredUnit: unit.key,
          )
        : (quantity: scaledQty, unit: unit.key);

    final aisle = LidlAisle.fromKey(item.ingredient.defaultLidlAisle);

    return ListTile(
      dense: true,
      leading: Icon(aisle.icon, size: 18, color: aisle.color),
      title: Text(
        item.recipeIngredient.displayName,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        aisle.shortLabel,
        style: Theme.of(context).textTheme.labelSmall,
      ),
      trailing: Text(
        UnitsCatalog.formatQuantity(display.quantity, display.unit),
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
