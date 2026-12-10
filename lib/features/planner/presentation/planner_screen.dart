import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/widgets/empty_state_view.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/presentation/planner_sheets.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/shopping/providers/shopping_providers.dart';

class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  bool _generating = false;

  @override
  Widget build(BuildContext context) {
    final weekStart = ref.watch(selectedWeekStartProvider);
    final viewMode = ref.watch(plannerViewModeProvider);
    final selectedDay = ref.watch(selectedDayProvider);
    final prefsAsync = ref.watch(userPreferencesProvider);
    final mealsAsync = ref.watch(weekPlannedMealsProvider);

    final isCurrentWeek = isSameDay(weekStart, startOfWeek(DateTime.now()));
    final days = daysOfWeek(weekStart);
    final activeDay = days.any((d) => isSameDay(d, selectedDay))
        ? selectedDay
        : days.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan săptămânal'),
        actions: [
          if (!isCurrentWeek)
            TextButton(
              onPressed: () {
                ref.read(selectedWeekStartProvider.notifier).goToCurrentWeek();
                ref.read(selectedDayProvider.notifier).setDay(DateTime.now());
              },
              child: const Text('Azi'),
            ),
          IconButton(
            tooltip: 'Nutriție (calorii & macro)',
            icon: const Icon(Icons.pie_chart_outline_rounded),
            onPressed: () => context.push('/planner/nutrition'),
          ),
          IconButton(
            tooltip: 'Istoric & rețete blocate',
            icon: const Icon(Icons.history_rounded),
            onPressed: () => context.push('/planner/history'),
          ),
          IconButton(
            tooltip: 'Copiază planul între săptămâni',
            icon: const Icon(Icons.copy_all_rounded),
            onPressed: () => showCopyWeekSheet(
              context,
              ref,
              currentWeekStart: weekStart,
            ),
          ),
        ],
      ),
      body: prefsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Eroare: $e')),
        data: (prefs) {
          final enabledMeals = prefs.enabledMealTypes.isEmpty
              ? ['mic_dejun', 'pranz', 'cina']
              : (prefs.enabledMealTypes.toList()
                ..sort(
                  (a, b) => MealType.fromKey(a)
                      .sortOrder
                      .compareTo(MealType.fromKey(b).sortOrder),
                ));

          return mealsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Eroare: $e')),
            data: (meals) {
              final mealLookup = <String, PlannedMealWithRecipe>{};
              for (final item in meals) {
                mealLookup[_mealSlotKey(item.meal.date, item.meal.mealType)] =
                    item;
              }
              final lockedCount = meals.where((m) => m.meal.isLocked).length;

              return Column(
                children: [
                  _WeekHeaderBar(
                    weekStart: weekStart,
                    viewMode: viewMode,
                    generating: _generating,
                    hasMeals: meals.isNotEmpty,
                    onPrevWeek: () => ref
                        .read(selectedWeekStartProvider.notifier)
                        .previousWeek(),
                    onNextWeek: () => ref
                        .read(selectedWeekStartProvider.notifier)
                        .nextWeek(),
                    onViewModeChanged: (m) =>
                        ref.read(plannerViewModeProvider.notifier).setMode(m),
                    onGenerate: () =>
                        _triggerGenerate(weekStart, lockedCount: lockedCount),
                  ),
                  if (meals.isNotEmpty) _WeekQuickStatsStrip(meals: meals),
                  Expanded(
                    child: meals.isEmpty
                        ? EmptyStateView(
                            icon: Icons.calendar_month_rounded,
                            title: 'Niciun plan pentru această săptămână',
                            subtitle:
                                'Apasă „Generează planul” și creăm instant un meniu de 7 zile fără repetiții, adaptat preferințelor tale (${prefs.householdSize} pers.).',
                            actionLabel: 'Generează planul',
                            onAction: () => _triggerGenerate(
                              weekStart,
                              lockedCount: 0,
                            ),
                          )
                        : (viewMode == PlannerViewMode.week
                            ? _WeeklyCalendarList(
                                weekStart: weekStart,
                                days: days,
                                enabledMeals: enabledMeals,
                                mealLookup: mealLookup,
                              )
                            : _DailyPlannerView(
                                weekStart: weekStart,
                                days: days,
                                activeDay: activeDay,
                                enabledMeals: enabledMeals,
                                mealLookup: mealLookup,
                                onSelectDay: (d) => ref
                                    .read(selectedDayProvider.notifier)
                                    .setDay(d),
                              )),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _triggerGenerate(
    DateTime weekStart, {
    required int lockedCount,
  }) async {
    final opts = await showGeneratePlanSheet(
      context,
      lockedCount: lockedCount,
    );
    if (opts == null || !mounted) return;

    setState(() => _generating = true);
    await Future<void>.delayed(Duration.zero);
    try {
      final count = await ref
          .read(plannerRepositoryProvider)
          .generateAndSaveWeek(weekStart: weekStart, options: opts);
      if (count > 0) {
        await ref
            .read(shoppingRepositoryProvider)
            .regenerateFromPlan(weekStart: weekStart);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            count > 0
                ? 'Plan generat cu succes ($count mese planificate)!'
                : 'Nu am găsit suficiente rețete pentru filtrele tale actuale. Verifică preferințele din Setări.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }
}

String _mealSlotKey(DateTime date, String mealType) =>
    '${date.year}-${date.month}-${date.day}_$mealType';

class _WeekHeaderBar extends StatelessWidget {
  const _WeekHeaderBar({
    required this.weekStart,
    required this.viewMode,
    required this.generating,
    required this.hasMeals,
    required this.onPrevWeek,
    required this.onNextWeek,
    required this.onViewModeChanged,
    required this.onGenerate,
  });

  final DateTime weekStart;
  final PlannerViewMode viewMode;
  final bool generating;
  final bool hasMeals;
  final VoidCallback onPrevWeek;
  final VoidCallback onNextWeek;
  final ValueChanged<PlannerViewMode> onViewModeChanged;
  final VoidCallback onGenerate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Column(
        children: [
          Row(
            children: [
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                tooltip: 'Săptămâna anterioară',
                onPressed: onPrevWeek,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Text(
                  formatWeekRangeRo(weekStart),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                tooltip: 'Săptămâna următoare',
                onPressed: onNextWeek,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              SegmentedButton<PlannerViewMode>(
                showSelectedIcon: false,
                style: const ButtonStyle(
                  visualDensity: VisualDensity.compact,
                ),
                segments: const [
                  ButtonSegment(
                    value: PlannerViewMode.week,
                    label: Text('Săptămână'),
                  ),
                  ButtonSegment(
                    value: PlannerViewMode.day,
                    label: Text('Pe zi'),
                  ),
                ],
                selected: {viewMode},
                onSelectionChanged: (sel) => onViewModeChanged(sel.first),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: generating ? null : onGenerate,
                style: FilledButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                ),
                icon: generating
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.auto_awesome_rounded, size: 18),
                label: Text(hasMeals ? 'Regenerează' : 'Generează planul'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeekQuickStatsStrip extends StatelessWidget {
  const _WeekQuickStatsStrip({required this.meals});

  final List<PlannedMealWithRecipe> meals;

  @override
  Widget build(BuildContext context) {
    final withRecipe = meals.where((m) => m.recipe != null).toList();
    if (withRecipe.isEmpty) return const SizedBox.shrink();

    final totalKcal =
        withRecipe.fold<int>(0, (sum, m) => sum + m.recipe!.kcalPerServing);
    final totalProtein = withRecipe.fold<double>(
      0,
      (sum, m) => sum + m.recipe!.proteinPerServing,
    );
    final avgKcal = (totalKcal / 7).round();
    final avgProtein = (totalProtein / 7).round();
    final leftoverCount = meals.where((m) => m.meal.isLeftover).length;

    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () => context.push('/planner/nutrition'),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: scheme.primary.withValues(alpha: 0.09),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.insights_rounded, size: 16, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Medie/zi: ~$avgKcal kcal • ${avgProtein}g proteine'
                '${leftoverCount > 0 ? ' • $leftoverCount resturi' : ''}',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: scheme.primary),
          ],
        ),
      ),
    );
  }
}

class _WeeklyCalendarList extends ConsumerWidget {
  const _WeeklyCalendarList({
    required this.weekStart,
    required this.days,
    required this.enabledMeals,
    required this.mealLookup,
  });

  final DateTime weekStart;
  final List<DateTime> days;
  final List<String> enabledMeals;
  final Map<String, PlannedMealWithRecipe> mealLookup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = dateOnly(DateTime.now());
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      itemCount: days.length,
      itemBuilder: (context, dayIdx) {
        final day = days[dayIdx];
        final isToday = isSameDay(day, today);
        final dayKcal = enabledMeals.fold<int>(0, (sum, mt) {
          final slot = mealLookup[_mealSlotKey(day, mt)];
          return sum + (slot?.recipe?.kcalPerServing ?? 0);
        });

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: isToday
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).dividerColor.withValues(alpha: 0.18),
                width: isToday ? 1.8 : 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${kWeekdayFullRo[day.weekday]}, ${day.day}',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      if (isToday) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'AZI',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                      const Spacer(),
                      if (dayKcal > 0)
                        Text(
                          '$dayKcal kcal',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...enabledMeals.map((mealType) {
                    final slot =
                        mealLookup[_mealSlotKey(day, mealType)];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: _DraggableMealSlot(
                        weekStart: weekStart,
                        date: day,
                        mealType: mealType,
                        enabledMeals: enabledMeals,
                        item: slot,
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DailyPlannerView extends ConsumerWidget {
  const _DailyPlannerView({
    required this.weekStart,
    required this.days,
    required this.activeDay,
    required this.enabledMeals,
    required this.mealLookup,
    required this.onSelectDay,
  });

  final DateTime weekStart;
  final List<DateTime> days;
  final DateTime activeDay;
  final List<String> enabledMeals;
  final Map<String, PlannedMealWithRecipe> mealLookup;
  final ValueChanged<DateTime> onSelectDay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = dateOnly(DateTime.now());
    final scheme = Theme.of(context).colorScheme;

    var kcal = 0;
    var prot = 0.0;
    var carbs = 0.0;
    var fat = 0.0;
    for (final mt in enabledMeals) {
      final r = mealLookup[_mealSlotKey(activeDay, mt)]?.recipe;
      if (r != null) {
        kcal += r.kcalPerServing;
        prot += r.proteinPerServing;
        carbs += r.carbsPerServing;
        fat += r.fatPerServing;
      }
    }

    return Column(
      children: [
        SizedBox(
          height: 68,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (ctx, idx) {
              final d = days[idx];
              final sel = isSameDay(d, activeDay);
              final isToday = isSameDay(d, today);
              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  HapticFeedback.selectionClick();
                  onSelectDay(d);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 54,
                  decoration: BoxDecoration(
                    color: sel ? scheme.primary : scheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(14),
                    border: isToday && !sel
                        ? Border.all(color: scheme.primary, width: 1.5)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        kWeekdayShortRo[d.weekday] ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: sel ? Colors.white : scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${d.day}',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: sel ? Colors.white : scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
            children: [
              if (kcal > 0)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _MiniMacro('$kcal', 'kcal', AppColors.secondary),
                        _MiniMacro('${prot.round()}g', 'Proteine', AppColors.primary),
                        _MiniMacro(
                          '${carbs.round()}g',
                          'Carbohidrați',
                          const Color(0xFF1E88E5),
                        ),
                        _MiniMacro(
                          '${fat.round()}g',
                          'Grăsimi',
                          const Color(0xFFD97706),
                        ),
                      ],
                    ),
                  ),
                ),
              ...enabledMeals.map((mealType) {
                final slot =
                    mealLookup[_mealSlotKey(activeDay, mealType)];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _DraggableMealSlot(
                    weekStart: weekStart,
                    date: activeDay,
                    mealType: mealType,
                    enabledMeals: enabledMeals,
                    item: slot,
                    expanded: true,
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class _DraggableMealSlot extends ConsumerWidget {
  const _DraggableMealSlot({
    required this.weekStart,
    required this.date,
    required this.mealType,
    required this.enabledMeals,
    required this.item,
    this.expanded = false,
  });

  final DateTime weekStart;
  final DateTime date;
  final String mealType;
  final List<String> enabledMeals;
  final PlannedMealWithRecipe? item;
  final bool expanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final mealMeta = MealType.fromKey(mealType);

    return DragTarget<String>(
      onWillAcceptWithDetails: (details) => details.data != item?.meal.id,
      onAcceptWithDetails: (details) async {
        HapticFeedback.mediumImpact();
        await ref.read(plannerRepositoryProvider).moveOrSwapMeal(
              draggedMealId: details.data,
              targetDate: date,
              targetMealType: mealType,
            );
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;
        if (item == null) {
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => showAddMealSheet(
              context,
              ref,
              date: date,
              mealType: mealType,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: expanded ? 18 : 10,
              ),
              decoration: BoxDecoration(
                color: isHovering
                    ? scheme.primary.withValues(alpha: 0.14)
                    : scheme.surfaceContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isHovering
                      ? scheme.primary
                      : scheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  Icon(mealMeta.icon, size: 16, color: scheme.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text(
                    mealMeta.label,
                    style: TextStyle(
                      fontSize: 13,
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.add_rounded, size: 18, color: scheme.primary),
                  const SizedBox(width: 4),
                  Text(
                    'Adaugă',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final mealItem = item!;
        final cardContent = _MealTileContent(
          weekStart: weekStart,
          mealMeta: mealMeta,
          item: mealItem,
          enabledMeals: enabledMeals,
          expanded: expanded,
          highlighted: isHovering,
        );

        return LongPressDraggable<String>(
          data: mealItem.meal.id,
          onDragStarted: () => HapticFeedback.mediumImpact(),
          feedback: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              width: 280,
              child: cardContent,
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.35, child: cardContent),
          child: cardContent,
        );
      },
    );
  }
}

class _MealTileContent extends ConsumerWidget {
  const _MealTileContent({
    required this.weekStart,
    required this.mealMeta,
    required this.item,
    required this.enabledMeals,
    required this.expanded,
    required this.highlighted,
  });

  final DateTime weekStart;
  final MealType mealMeta;
  final PlannedMealWithRecipe item;
  final List<String> enabledMeals;
  final bool expanded;
  final bool highlighted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final repo = ref.read(plannerRepositoryProvider);
    final m = item.meal;
    final r = item.recipe;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: r != null
          ? () => context.push('/recipes/${r.id}?servings=${m.servings}')
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: EdgeInsets.all(expanded ? 14 : 10),
        decoration: BoxDecoration(
          color: highlighted
              ? scheme.primary.withValues(alpha: 0.16)
              : (m.isCooked
                  ? scheme.primary.withValues(alpha: 0.08)
                  : scheme.surfaceContainer.withValues(alpha: 0.55)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: highlighted
                ? scheme.primary
                : (m.isLocked
                    ? AppColors.secondary.withValues(alpha: 0.65)
                    : Colors.transparent),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  item.isDiningOut
                      ? Icons.storefront_rounded
                      : mealMeta.icon,
                  size: 16,
                  color: item.isDiningOut
                      ? AppColors.secondary
                      : scheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  mealMeta.label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                if (m.isLeftover) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Resturi • 0 min',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ],
                if (m.isCooked) ...[
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 14,
                    color: AppColors.success,
                  ),
                ],
                const Spacer(),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 30, minHeight: 28),
                  tooltip: m.isLocked
                      ? 'Deblochează masa'
                      : 'Blochează masa (păstrată la regenerare)',
                  icon: Icon(
                    m.isLocked
                        ? Icons.lock_rounded
                        : Icons.lock_open_rounded,
                    size: 17,
                    color: m.isLocked
                        ? AppColors.secondary
                        : scheme.onSurfaceVariant,
                  ),
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    repo.toggleLock(m.id, m.isLocked);
                  },
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 30, minHeight: 28),
                  tooltip: 'Schimbă rețeta (Swap)',
                  icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                  onPressed: () => showSwapRecipeSheet(
                    context,
                    ref,
                    weekStart: weekStart,
                    item: item,
                  ),
                ),
                PopupMenuButton<String>(
                  padding: EdgeInsets.zero,
                  iconSize: 18,
                  onSelected: (action) async {
                    if (action == 'cook' && r != null) {
                      context.push('/recipes/${r.id}/cook?servings=${m.servings}');
                    } else if (action == 'cooked') {
                      await repo.markCooked(m);
                    } else if (action == 'leftover') {
                      await repo.addLeftoverForNextDay(m);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Am dublat porțiile și am adăugat resturile pentru ziua următoare.',
                            ),
                          ),
                        );
                      }
                    } else if (action == 'move') {
                      await showMoveMealSheet(
                        context,
                        ref,
                        weekStart: weekStart,
                        item: item,
                        enabledMeals: enabledMeals,
                      );
                    } else if (action == 'delete') {
                      await repo.deletePlannedMeal(m.id);
                    }
                  },
                  itemBuilder: (_) => [
                    if (r != null)
                      const PopupMenuItem(
                        value: 'cook',
                        child: Text('Mod „Gătește”'),
                      ),
                    PopupMenuItem(
                      value: 'cooked',
                      child: Text(
                        m.isCooked
                            ? 'Demarchează ca gătit'
                            : 'Marchează ca gătit',
                      ),
                    ),
                    if (r != null && !m.isLeftover)
                      const PopupMenuItem(
                        value: 'leftover',
                        child: Text('Meal prep: resturi mâine'),
                      ),
                    const PopupMenuItem(
                      value: 'move',
                      child: Text('Mută în altă zi/masă'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Șterge din plan',
                        style: TextStyle(color: AppColors.danger),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              item.displayTitle,
              style: TextStyle(
                fontSize: expanded ? 16 : 14.5,
                fontWeight: FontWeight.w700,
                decoration: m.isCooked ? TextDecoration.lineThrough : null,
              ),
            ),
            if (r != null) ...[
              const SizedBox(height: 4),
              Text(
                '${m.isLeftover ? 'Reîncălzire' : '${r.totalMinutes} min'} • ${m.servings} porții • ${r.kcalPerServing} kcal • ${r.cuisine}',
                style: TextStyle(
                  fontSize: 12,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            if (expanded && r != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  FilledButton.tonalIcon(
                    onPressed: () => context
                        .push('/recipes/${r.id}/cook?servings=${m.servings}'),
                    icon: const Icon(Icons.play_arrow_rounded, size: 18),
                    label: const Text('Gătește'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () => context
                        .push('/recipes/${r.id}?servings=${m.servings}'),
                    child: const Text('Detalii'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MiniMacro extends StatelessWidget {
  const _MiniMacro(this.value, this.label, this.color);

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
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
