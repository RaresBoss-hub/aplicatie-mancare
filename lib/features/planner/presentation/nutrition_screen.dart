import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';

class DayNutritionSummary {
  const DayNutritionSummary({
    required this.date,
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.mealCount,
  });

  final DateTime date;
  final int kcal;
  final double protein;
  final double carbs;
  final double fat;
  final int mealCount;
}

List<DayNutritionSummary> computeWeeklyNutrition(
  DateTime weekStart,
  List<PlannedMealWithRecipe> meals,
) {
  final days = daysOfWeek(weekStart);
  return days.map((day) {
    var kcal = 0;
    var prot = 0.0;
    var carbs = 0.0;
    var fat = 0.0;
    var count = 0;

    for (final m in meals) {
      if (isSameDay(m.meal.date, day) && m.recipe != null) {
        kcal += m.recipe!.kcalPerServing;
        prot += m.recipe!.proteinPerServing;
        carbs += m.recipe!.carbsPerServing;
        fat += m.recipe!.fatPerServing;
        count++;
      }
    }

    return DayNutritionSummary(
      date: day,
      kcal: kcal,
      protein: prot,
      carbs: carbs,
      fat: fat,
      mealCount: count,
    );
  }).toList();
}

class NutritionScreen extends ConsumerWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weekStart = ref.watch(selectedWeekStartProvider);
    final mealsAsync = ref.watch(weekPlannedMealsProvider);
    final prefs = ref.watch(userPreferencesProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutriție'),
        actions: [
          TextButton.icon(
            onPressed: () => _showGoalsDialog(context, ref, prefs),
            icon: const Icon(Icons.flag_outlined, size: 18),
            label: const Text('Obiective'),
          ),
        ],
      ),
      body: mealsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Eroare: $e')),
        data: (meals) {
          final daily = computeWeeklyNutrition(weekStart, meals);
          final plannedDays = daily.where((d) => d.mealCount > 0).length;
          final divisor = plannedDays > 0 ? plannedDays : 1;

          final totalKcal = daily.fold<int>(0, (s, d) => s + d.kcal);
          final totalProt = daily.fold<double>(0, (s, d) => s + d.protein);
          final totalCarbs = daily.fold<double>(0, (s, d) => s + d.carbs);
          final totalFat = daily.fold<double>(0, (s, d) => s + d.fat);

          final avgKcal = (totalKcal / divisor).round();
          final avgProt = (totalProt / divisor).round();
          final avgCarbs = (totalCarbs / divisor).round();
          final avgFat = (totalFat / divisor).round();

          final targetKcal = prefs?.targetDailyKcal;
          final targetProtein = prefs?.targetDailyProtein;

          final maxChartKcal = [
            ...daily.map((d) => d.kcal),
            if (targetKcal != null) targetKcal,
            1800,
          ].reduce((a, b) => a > b ? a : b);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Săptămâna ${formatWeekRangeRo(weekStart)}',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Medie zilnică (per porție)',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _NutrientMetric(
                            value: '$avgKcal',
                            unit: targetKcal != null
                                ? '/ $targetKcal kcal'
                                : 'kcal/zi',
                            color: AppColors.secondary,
                          ),
                          _NutrientMetric(
                            value: '${avgProt}g',
                            unit: targetProtein != null
                                ? '/ ${targetProtein}g prot.'
                                : 'Proteine',
                            color: AppColors.primary,
                          ),
                          _NutrientMetric(
                            value: '${avgCarbs}g',
                            unit: 'Carbohidrați',
                            color: const Color(0xFF1E88E5),
                          ),
                          _NutrientMetric(
                            value: '${avgFat}g',
                            unit: 'Grăsimi',
                            color: const Color(0xFFD97706),
                          ),
                        ],
                      ),
                      if (targetKcal != null && targetKcal > 0) ...[
                        const SizedBox(height: 14),
                        _GoalProgressRow(
                          label: 'Obiectiv calorii ($avgKcal / $targetKcal kcal)',
                          ratio: avgKcal / targetKcal,
                          color: AppColors.secondary,
                        ),
                      ],
                      if (targetProtein != null && targetProtein > 0) ...[
                        const SizedBox(height: 10),
                        _GoalProgressRow(
                          label: 'Obiectiv proteine (${avgProt}g / ${targetProtein}g)',
                          ratio: avgProt / targetProtein,
                          color: AppColors.primary,
                        ),
                      ],
                      const Divider(height: 24),
                      Text(
                        'Total săptămână: $totalKcal kcal • P ${totalProt.round()}g • C ${totalCarbs.round()}g • G ${totalFat.round()}g',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Calorii pe zile (Lun–Dum)',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 150,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: daily.map((d) {
                            final hFactor =
                                (d.kcal / maxChartKcal).clamp(0.05, 1.0);
                            final overGoal = targetKcal != null &&
                                d.kcal > (targetKcal * 1.1);
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  d.kcal > 0 ? '${d.kcal}' : '-',
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  width: 24,
                                  height: 102 * hFactor,
                                  decoration: BoxDecoration(
                                    color: d.kcal == 0
                                        ? Theme.of(context)
                                            .colorScheme
                                            .surfaceContainer
                                        : (overGoal
                                            ? AppColors.warning
                                            : AppColors.primary),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  kWeekdayShortRo[d.date.weekday] ?? '',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Detaliu pe fiecare zi',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...daily.map((d) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      title: Text(
                        '${kWeekdayFullRo[d.date.weekday]}, ${d.date.day}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        d.mealCount == 0
                            ? 'Nicio masă planificată'
                            : '${d.mealCount} mese • P ${d.protein.round()}g • C ${d.carbs.round()}g • G ${d.fat.round()}g',
                      ),
                      trailing: Text(
                        '${d.kcal} kcal',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showGoalsDialog(
    BuildContext context,
    WidgetRef ref,
    UserPreferencesTableData? prefs,
  ) async {
    final kcalCtrl = TextEditingController(
      text: prefs?.targetDailyKcal?.toString() ?? '',
    );
    final protCtrl = TextEditingController(
      text: prefs?.targetDailyProtein?.toString() ?? '',
    );

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Obiective nutriționale (opționale)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: kcalCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Calorii / zi',
                hintText: 'Ex: 2000',
                suffixText: 'kcal',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: protCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Proteine / zi',
                hintText: 'Ex: 110',
                suffixText: 'g',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Anulează'),
          ),
          FilledButton(
            onPressed: () async {
              final kcal = int.tryParse(kcalCtrl.text.trim());
              final prot = int.tryParse(protCtrl.text.trim());
              await ref.read(appDatabaseProvider).savePreferences(
                    UserPreferencesTableCompanion(
                      targetDailyKcal: drift.Value(
                        kcal != null && kcal > 0 ? kcal : null,
                      ),
                      targetDailyProtein: drift.Value(
                        prot != null && prot > 0 ? prot : null,
                      ),
                    ),
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Salvează'),
          ),
        ],
      ),
    );

    kcalCtrl.dispose();
    protCtrl.dispose();
  }
}

class _NutrientMetric extends StatelessWidget {
  const _NutrientMetric({
    required this.value,
    required this.unit,
    required this.color,
  });

  final String value;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          unit,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}

class _GoalProgressRow extends StatelessWidget {
  const _GoalProgressRow({
    required this.label,
    required this.ratio,
    required this.color,
  });

  final String label;
  final double ratio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: LinearProgressIndicator(
            value: ratio.clamp(0.0, 1.0),
            minHeight: 7,
            color: color,
            backgroundColor: color.withValues(alpha: 0.16),
          ),
        ),
      ],
    );
  }
}
