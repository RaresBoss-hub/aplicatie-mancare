import 'package:drift/drift.dart' as drift;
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
import 'package:masamea/features/planner/domain/meal_plan_generator.dart';
import 'package:masamea/features/planner/presentation/planner_sheets.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';
import 'package:masamea/features/shopping/domain/cost_calculator.dart';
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
            tooltip: 'Necesarul meu zilnic',
            icon: const Icon(Icons.calculate_outlined),
            onPressed: () => context.push('/profile/needs'),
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
          final targets = NutritionCalculator.resolveEffectiveTargets(prefs);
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
              final shoppingItems =
                  ref.watch(currentWeekShoppingItemsProvider).asData?.value ??
                      const <ShoppingItem>[];
              final recipeCosts =
                  ref.watch(recipeCostsMapProvider).asData?.value ??
                      const <String, RecipeCostBreakdown>{};

              final activeShopItems = shoppingItems
                  .where((i) => !(i.isPantryStaple && i.haveAtHome))
                  .toList();
              final weeklyPackageCost = activeShopItems.fold<double>(
                0,
                (sum, i) => sum + (i.estimatedPrice ?? 0),
              );
              final unconfirmedShopCount =
                  activeShopItems.where((i) => !i.isPriceConfirmed).length;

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
                    onGenerate: () => _triggerGenerate(
                      weekStart,
                      lockedCount: lockedCount,
                      defaultGymMode: prefs.eatingStyle == 'omnivor_gym',
                    ),
                  ),
                  _WeekQuickStatsStrip(
                    prefs: prefs,
                    meals: meals,
                    targets: targets,
                    weeklyPackageCost: weeklyPackageCost,
                    unconfirmedPricesCount: unconfirmedShopCount,
                    optimizing: _generating,
                    onOptimizeCost: meals.isEmpty || _generating
                        ? null
                        : () => _optimizeCost(weekStart, prefs: prefs),
                    onFixHousehold: () async {
                      await ref.read(appDatabaseProvider).savePreferences(
                            const UserPreferencesTableCompanion(
                              householdSize: drift.Value(1),
                            ),
                          );
                    },
                  ),
                  Expanded(
                    child: meals.isEmpty
                        ? EmptyStateView(
                            icon: Icons.calendar_month_rounded,
                            title: 'Niciun plan pentru această săptămână',
                            subtitle:
                                'Ținta activă (${prefs.householdSize} pers.): ${targets.targetKcal} kcal • ${targets.proteinGrams}g proteine/zi. Apasă „Generează planul” pentru un meniu de 7 zile calibrat pe obiectivele și bugetul tău.',
                            actionLabel: 'Generează planul',
                            onAction: () => _triggerGenerate(
                              weekStart,
                              lockedCount: 0,
                              defaultGymMode: prefs.eatingStyle == 'omnivor_gym',
                            ),
                          )
                        : (viewMode == PlannerViewMode.week
                            ? _WeeklyCalendarList(
                                weekStart: weekStart,
                                days: days,
                                enabledMeals: enabledMeals,
                                mealLookup: mealLookup,
                                targets: targets,
                                recipeCosts: recipeCosts,
                                householdSize: prefs.householdSize,
                              )
                            : _DailyPlannerView(
                                weekStart: weekStart,
                                days: days,
                                activeDay: activeDay,
                                enabledMeals: enabledMeals,
                                mealLookup: mealLookup,
                                targets: targets,
                                recipeCosts: recipeCosts,
                                householdSize: prefs.householdSize,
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
    bool defaultGymMode = false,
  }) async {
    final opts = await showGeneratePlanSheet(
      context,
      lockedCount: lockedCount,
      defaultGymMode: defaultGymMode,
    );
    if (opts == null || !mounted) return;
    await _runGeneration(weekStart, options: opts);
  }

  Future<void> _optimizeCost(
    DateTime weekStart, {
    required UserPreferencesTableData prefs,
  }) async {
    await _runGeneration(
      weekStart,
      options: PlanGenerationOptions(
        enableMealPrep: true,
        mealPrepExtraDays: 2,
        optimizeForBudget: true,
        onlyGymRecipes: prefs.eatingStyle == 'omnivor_gym',
      ),
    );
  }

  Future<void> _runGeneration(
    DateTime weekStart, {
    required PlanGenerationOptions options,
    bool allowBudgetDialog = true,
  }) async {
    setState(() => _generating = true);
    await Future<void>.delayed(Duration.zero);
    try {
      final report = await ref
          .read(plannerRepositoryProvider)
          .generateAndSaveWeekWithReport(weekStart: weekStart, options: options);
      final count = report.slots.length;
      if (count > 0) {
        await ref
            .read(shoppingRepositoryProvider)
            .regenerateFromPlan(weekStart: weekStart);
      }
      if (!mounted) return;

      if (count == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Nu am găsit suficiente rețete pentru filtrele tale actuale. Verifică preferințele din Profil.',
            ),
          ),
        );
        return;
      }

      if (allowBudgetDialog &&
          report.budgetExceeded &&
          report.minimumEstimatedCost != null) {
        await _showBudgetExceededDialog(
          weekStart: weekStart,
          minCost: report.minimumEstimatedCost!,
          budget: report.budgetRon ?? 0,
          previousOptions: options,
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            report.budgetExceeded
                ? 'Plan regenerat ($count mese) • minim estimat ~${report.estimatedListCost.toStringAsFixed(0)} lei/săpt. (${report.dailyEstimatedCost.toStringAsFixed(1)} lei/zi).'
                : 'Plan generat ($count mese) • ~${report.estimatedListCost.toStringAsFixed(0)} lei/săpt. (${report.dailyEstimatedCost.toStringAsFixed(1)} lei/zi) • ${report.uniqueNonStapleIngredients} ingrediente!',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  Future<void> _showBudgetExceededDialog({
    required DateTime weekStart,
    required double minCost,
    required double budget,
    required PlanGenerationOptions previousOptions,
  }) async {
    final prefs = await ref.read(appDatabaseProvider).getPreferences();
    if (!mounted) return;
    final suggestedBudget = ((minCost / 10).ceil() * 10).toDouble();
    final currentTargets = NutritionCalculator.resolveEffectiveTargets(prefs);
    final floorProtein = (prefs.weightKg * 1.5).round().clamp(70, 160);
    final lowerProtein = (currentTargets.proteinGrams - 15)
        .clamp(floorProtein, currentTargets.proteinGrams);
    final canLowerProtein = lowerProtein <= currentTargets.proteinGrams - 5;

    final choice = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Bugetul nu poate fi atins fără compromis'),
        content: Text(
          'Pentru ținta ta (${prefs.householdSize} pers., ${currentTargets.targetKcal} kcal, ${currentTargets.proteinGrams}g proteine/zi), '
          'costul minim estimat e ${minCost.toStringAsFixed(0)} lei/săptămână (~${(minCost / 7).toStringAsFixed(1)} lei/zi), '
          'față de bugetul tău de ${budget.toStringAsFixed(0)} lei/săptămână.'
          '${prefs.householdSize > 1 ? '\n\nNotă: planul este setat pe ${prefs.householdSize} persoane!' : ''}'
          '\n\nAlege cum vrei să continuăm:',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'accept'),
            child: const Text('Acceptă depășirea'),
          ),
          if (canLowerProtein)
            OutlinedButton(
              onPressed: () => Navigator.pop(ctx, 'lower_protein'),
              child: Text('Scade proteinele la ${lowerProtein}g'),
            ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, 'raise_budget'),
            child: Text('Crește bugetul la ${suggestedBudget.round()} lei'),
          ),
        ],
      ),
    );

    if (!mounted || choice == null || choice == 'accept') return;

    if (choice == 'raise_budget') {
      await ref.read(appDatabaseProvider).savePreferences(
            UserPreferencesTableCompanion(
              weeklyBudgetRon: drift.Value(suggestedBudget),
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Bugetul săptămânal a fost actualizat la ${suggestedBudget.round()} lei.',
          ),
        ),
      );
    } else if (choice == 'lower_protein') {
      await ref.read(appDatabaseProvider).savePreferences(
            UserPreferencesTableCompanion(
              macroOverrideEnabled: const drift.Value(true),
              targetDailyKcal: drift.Value(currentTargets.targetKcal),
              targetDailyProtein: drift.Value(lowerProtein),
              targetDailyFat: drift.Value(currentTargets.fatGrams),
              targetDailyCarbs: drift.Value(
                ((currentTargets.targetKcal -
                            lowerProtein * 4 -
                            currentTargets.fatGrams * 9) /
                        4)
                    .round()
                    .clamp(50, 700),
              ),
            ),
          );
      if (!mounted) return;
      // allowBudgetDialog: false previne orice buclă infinită!
      await _runGeneration(
        weekStart,
        options: PlanGenerationOptions(
          enableMealPrep: true,
          mealPrepExtraDays: 2,
          optimizeForBudget: true,
          onlyGymRecipes: previousOptions.onlyGymRecipes,
        ),
        allowBudgetDialog: false,
      );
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
  const _WeekQuickStatsStrip({
    required this.prefs,
    required this.meals,
    required this.targets,
    required this.weeklyPackageCost,
    required this.unconfirmedPricesCount,
    required this.optimizing,
    required this.onOptimizeCost,
    required this.onFixHousehold,
  });

  final UserPreferencesTableData prefs;
  final List<PlannedMealWithRecipe> meals;
  final NutritionTargets targets;
  final double weeklyPackageCost;
  final int unconfirmedPricesCount;
  final bool optimizing;
  final VoidCallback? onOptimizeCost;
  final VoidCallback onFixHousehold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final withRecipe = meals.where((m) => m.recipe != null).toList();
    final totalKcal = withRecipe.fold<int>(0, (sum, m) => sum + m.effectiveKcal);
    final totalProtein =
        withRecipe.fold<double>(0, (sum, m) => sum + m.effectiveProtein);
    final avgKcal = withRecipe.isEmpty ? 0 : (totalKcal / 7).round();
    final avgProtein = withRecipe.isEmpty ? 0 : (totalProtein / 7).round();

    final protPerKg =
        prefs.weightKg > 0 ? targets.proteinGrams / prefs.weightKg : 0.0;
    final highProtTargetWarning = protPerKg > 2.2;
    final multiPersonWarning = prefs.householdSize > 1;

    final budget = prefs.weeklyBudgetRon;
    final hasBudget = budget != null && budget > 0;
    final costPerDay = weeklyPackageCost / 7.0;
    final budgetRatio = hasBudget ? weeklyPackageCost / budget : null;
    final overBudget = hasBudget && weeklyPackageCost > budget + 0.01;
    final costColor = overBudget
        ? AppColors.danger
        : (budgetRatio != null && budgetRatio >= 0.88
            ? AppColors.warning
            : AppColors.primary);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        children: [
          // 1. Profil, persoane & ținte vs. real
          InkWell(
            onTap: () => context.push('/profile/needs'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.fitness_center_rounded,
                      size: 16, color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${prefs.householdSize} pers. • Țintă/zi: ${targets.targetKcal} kcal • ${targets.proteinGrams}g prot. (${protPerKg.toStringAsFixed(1)} g/kg)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: scheme.primary,
                          ),
                        ),
                        if (withRecipe.isNotEmpty)
                          Text(
                            'Real (medie/zi): $avgKcal kcal • ${avgProtein}g prot.',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: avgProtein > targets.proteinGrams * 1.10
                                  ? AppColors.danger
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded,
                      size: 18, color: scheme.primary),
                ],
              ),
            ),
          ),

          // 2. Atenționări dacă nr. persoane > 1 sau proteine > 2.2 g/kg
          if (multiPersonWarning)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: InkWell(
                onTap: onFixHousehold,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.group_outlined,
                          size: 16, color: AppColors.warning),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Planul e setat pe ${prefs.householdSize} persoane (lista și costul sunt pt. ${prefs.householdSize}). Apasă pt. 1 pers.',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.warning,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (highProtTargetWarning)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: InkWell(
                onTap: () => context.push('/profile/needs'),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded,
                          size: 16, color: AppColors.danger),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Ținta de proteine (${protPerKg.toStringAsFixed(1)} g/kg la ${prefs.weightKg.round()} kg) depășește 2,2 g/kg.',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.danger,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // 3. Bară „Cost estimat vs. buget” + buton „Optimizează costul”
          if (withRecipe.isNotEmpty) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 8, 10, 8),
              decoration: BoxDecoration(
                color: costColor.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: costColor.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.savings_outlined, size: 16, color: costColor),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              weeklyPackageCost > 0
                                  ? 'Cost estimat: ~${weeklyPackageCost.toStringAsFixed(0)} lei'
                                      '${hasBudget ? ' / ${budget.round()} lei' : '/săpt.'}'
                                      ' (~${costPerDay.toStringAsFixed(1)} lei/zi)'
                                  : 'Apasă „Optimizează costul” sau sincronizează lista',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: costColor,
                              ),
                            ),
                            if (unconfirmedPricesCount > 0)
                              Text(
                                '$unconfirmedPricesCount produse au preț estimat (neconfirmat)',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      FilledButton.tonalIcon(
                        onPressed: onOptimizeCost,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                        icon: optimizing
                            ? const SizedBox(
                                width: 13,
                                height: 13,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.tune_rounded, size: 15),
                        label: const Text(
                          'Optimizează costul',
                          style: TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ],
                  ),
                  if (budgetRatio != null && weeklyPackageCost > 0) ...[
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: LinearProgressIndicator(
                        value: budgetRatio.clamp(0.0, 1.0),
                        minHeight: 5,
                        color: costColor,
                        backgroundColor: costColor.withValues(alpha: 0.16),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 4 bare compacte de progres zilnic (kcal, proteine, carbohidrați, grăsimi vs. țintă).
class _DailyMacroBars extends StatelessWidget {
  const _DailyMacroBars({
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.targets,
  });

  final int kcal;
  final double protein;
  final double carbs;
  final double fat;
  final NutritionTargets targets;

  @override
  Widget build(BuildContext context) {
    final kcalRatio =
        targets.targetKcal > 0 ? kcal / targets.targetKcal : 0.0;
    final protRatio =
        targets.proteinGrams > 0 ? protein / targets.proteinGrams : 0.0;
    final carbsRatio =
        targets.carbsGrams > 0 ? carbs / targets.carbsGrams : 0.0;
    final fatRatio = targets.fatGrams > 0 ? fat / targets.fatGrams : 0.0;

    final kcalOnTarget = kcalRatio >= 0.95 && kcalRatio <= 1.05;
    final protOnTarget = protRatio >= 0.90 && protRatio <= 1.10;
    final protTooHigh = protRatio > 1.10;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surfaceContainer
            .withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _MacroMiniBar(
              label: 'Kcal',
              text: '$kcal/${targets.targetKcal}',
              ratio: kcalRatio,
              color: kcalOnTarget ? AppColors.success : AppColors.secondary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _MacroMiniBar(
              label: 'Prot',
              text: '${protein.round()}/${targets.proteinGrams}g',
              ratio: protRatio,
              color: protOnTarget
                  ? AppColors.primary
                  : (protTooHigh ? AppColors.danger : AppColors.warning),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _MacroMiniBar(
              label: 'Carb',
              text: '${carbs.round()}/${targets.carbsGrams}g',
              ratio: carbsRatio,
              color: const Color(0xFF1E88E5),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _MacroMiniBar(
              label: 'Grăs',
              text: '${fat.round()}/${targets.fatGrams}g',
              ratio: fatRatio,
              color: const Color(0xFFD97706),
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroMiniBar extends StatelessWidget {
  const _MacroMiniBar({
    required this.label,
    required this.text,
    required this.ratio,
    required this.color,
  });

  final String label;
  final String text;
  final double ratio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 3),
        LinearProgressIndicator(
          value: ratio.clamp(0.0, 1.0),
          minHeight: 4,
          color: color,
          backgroundColor: color.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}

class _WeeklyCalendarList extends ConsumerWidget {
  const _WeeklyCalendarList({
    required this.weekStart,
    required this.days,
    required this.enabledMeals,
    required this.mealLookup,
    required this.targets,
    required this.recipeCosts,
    required this.householdSize,
  });

  final DateTime weekStart;
  final List<DateTime> days;
  final List<String> enabledMeals;
  final Map<String, PlannedMealWithRecipe> mealLookup;
  final NutritionTargets targets;
  final Map<String, RecipeCostBreakdown> recipeCosts;
  final int householdSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = dateOnly(DateTime.now());
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      itemCount: days.length,
      itemBuilder: (context, dayIdx) {
        final day = days[dayIdx];
        final isToday = isSameDay(day, today);
        var dayKcal = 0;
        var dayProt = 0.0;
        var dayCarbs = 0.0;
        var dayFat = 0.0;
        var dayCost = 0.0;

        for (final mt in enabledMeals) {
          final slot = mealLookup[_mealSlotKey(day, mt)];
          if (slot != null) {
            dayKcal += slot.effectiveKcal;
            dayProt += slot.effectiveProtein;
            dayCarbs += slot.effectiveCarbs;
            dayFat += slot.effectiveFat;
            if (slot.recipe != null) {
              final c = recipeCosts[slot.recipe!.id]?.costPerServing ?? 0.0;
              dayCost += c * slot.meal.servingsScale * householdSize;
            }
          }
        }

        return RepaintBoundary(
          child: Padding(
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
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              child: Text(
                                'AZI',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                        const Spacer(),
                        if (dayCost > 0)
                          Text(
                            '~${dayCost.toStringAsFixed(0)} lei/zi',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                    if (dayKcal > 0) ...[
                      const SizedBox(height: 8),
                      _DailyMacroBars(
                        kcal: dayKcal,
                        protein: dayProt,
                        carbs: dayCarbs,
                        fat: dayFat,
                        targets: targets,
                      ),
                    ],
                    const SizedBox(height: 8),
                    ...enabledMeals.map((mealType) {
                      final slot = mealLookup[_mealSlotKey(day, mealType)];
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
    required this.targets,
    required this.recipeCosts,
    required this.householdSize,
    required this.onSelectDay,
  });

  final DateTime weekStart;
  final List<DateTime> days;
  final DateTime activeDay;
  final List<String> enabledMeals;
  final Map<String, PlannedMealWithRecipe> mealLookup;
  final NutritionTargets targets;
  final Map<String, RecipeCostBreakdown> recipeCosts;
  final int householdSize;
  final ValueChanged<DateTime> onSelectDay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = dateOnly(DateTime.now());
    final scheme = Theme.of(context).colorScheme;

    var kcal = 0;
    var prot = 0.0;
    var carbs = 0.0;
    var fat = 0.0;
    var dayCost = 0.0;
    for (final mt in enabledMeals) {
      final slot = mealLookup[_mealSlotKey(activeDay, mt)];
      if (slot != null) {
        kcal += slot.effectiveKcal;
        prot += slot.effectiveProtein;
        carbs += slot.effectiveCarbs;
        fat += slot.effectiveFat;
        if (slot.recipe != null) {
          dayCost += (recipeCosts[slot.recipe!.id]?.costPerServing ?? 0.0) *
              slot.meal.servingsScale *
              householdSize;
        }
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
                child: Container(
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
              if (kcal > 0) ...[
                _DailyMacroBars(
                  kcal: kcal,
                  protein: prot,
                  carbs: carbs,
                  fat: fat,
                  targets: targets,
                ),
                if (dayCost > 0) ...[
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Cost estimat zi: ~${dayCost.toStringAsFixed(1)} lei',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
              ],
              ...enabledMeals.map((mealType) {
                final slot = mealLookup[_mealSlotKey(activeDay, mealType)];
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
            child: Container(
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
            child: SizedBox(width: 280, child: cardContent),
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
    final hasCustomScale = (m.servingsScale - 1.0).abs() >= 0.04;
    final scaleStr =
        m.servingsScale.toStringAsFixed(2).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '').replaceAll('.', ',');

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: r != null
          ? () => context.push(
                '/recipes/${r.id}?servings=${(m.servings * m.servingsScale).round().clamp(1, 20)}',
              )
          : null,
      child: Container(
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
                  item.isDiningOut ? Icons.storefront_rounded : mealMeta.icon,
                  size: 16,
                  color: item.isDiningOut ? AppColors.secondary : scheme.primary,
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
                if (hasCustomScale && r != null) ...[
                  const SizedBox(width: 6),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      child: Text(
                        '${scaleStr}×',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: scheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
                if (m.isLeftover) ...[
                  const SizedBox(width: 6),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      child: Text(
                        'Resturi',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary,
                        ),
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
                if (r != null) ...[
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 28, minHeight: 28),
                    tooltip: 'Mai multe ca aceasta',
                    icon: const Icon(
                      Icons.thumb_up_outlined,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    onPressed: () async {
                      HapticFeedback.lightImpact();
                      await repo.feedbackMoreLikeThis(r);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Am reținut! Vei primi mai multe rețete ca „${r.title}”.',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 28, minHeight: 28),
                    tooltip: 'Nu mai vreau rețete ca aceasta',
                    icon: const Icon(
                      Icons.thumb_down_outlined,
                      size: 16,
                      color: AppColors.danger,
                    ),
                    onPressed: () => _showLessLikeThisSheet(
                      context,
                      ref,
                      recipe: r,
                      mealItem: item,
                    ),
                  ),
                ],
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 28, minHeight: 28),
                  tooltip: m.isLocked
                      ? 'Deblochează masa'
                      : 'Blochează masa',
                  icon: Icon(
                    m.isLocked ? Icons.lock_rounded : Icons.lock_open_rounded,
                    size: 16,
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
                      const BoxConstraints(minWidth: 28, minHeight: 28),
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
                '${item.effectiveKcal} kcal • P ${item.effectiveProtein.round()}g • C ${item.effectiveCarbs.round()}g • G ${item.effectiveFat.round()}g • ${m.isLeftover ? '0 min' : '${r.totalMinutes} min'}',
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

  Future<void> _showLessLikeThisSheet(
    BuildContext context,
    WidgetRef ref, {
    required Recipe recipe,
    required PlannedMealWithRecipe mealItem,
  }) async {
    final repo = ref.read(plannerRepositoryProvider);
    final cls = RecipeGymClassifier.classify(recipe, const []);
    final detectedCat =
        cls.dislikedTags.isNotEmpty ? cls.dislikedTags.first : null;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.block_rounded, color: AppColors.danger),
              title: Text('Blochează doar „${recipe.title}”'),
              subtitle: const Text(
                'Nu va mai apărea și o înlocuim imediat din plan',
              ),
              onTap: () async {
                await repo.feedbackLessLikeThis(recipe: recipe);
                final alts = await repo.getSwapSuggestions(
                  weekStart: weekStart,
                  mealType: mealItem.meal.mealType,
                  currentRecipeId: recipe.id,
                );
                if (alts.isNotEmpty) {
                  await repo.swapRecipe(mealItem.meal.id, alts.first.id);
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.thumb_down_rounded, color: AppColors.warning),
              title: Text(
                detectedCat != null
                    ? 'Nu mai vreau rețete de tip „$detectedCat”'
                    : 'Mai puține rețete de tip ${recipe.imageCategory} / ${recipe.proteinSource}',
              ),
              subtitle: const Text(
                'Blochează rețeta și penalizează/exclude stilul ei pe viitor',
              ),
              onTap: () async {
                await repo.feedbackLessLikeThis(
                  recipe: recipe,
                  penalizeTag: 'cat:${recipe.imageCategory}',
                  addDislikedCategory: detectedCat,
                );
                final alts = await repo.getSwapSuggestions(
                  weekStart: weekStart,
                  mealType: mealItem.meal.mealType,
                  currentRecipeId: recipe.id,
                );
                if (alts.isNotEmpty) {
                  await repo.swapRecipe(mealItem.meal.id, alts.first.id);
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
