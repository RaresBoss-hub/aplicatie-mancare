import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';

/// Provider reactiv pentru mesele planificate azi (folosit în cardul „Masa de azi”
/// și pregătit pentru sincronizare cu WidgetKit pe iOS).
final todayMealsProvider = StreamProvider<List<PlannedMealWithRecipe>>((ref) {
  final today = dateOnly(DateTime.now());
  return ref
      .watch(plannerRepositoryProvider)
      .watchMealsForWeek(startOfWeek(today))
      .map(
        (weekMeals) =>
            weekMeals.where((m) => isSameDay(m.meal.date, today)).toList(),
      );
});

/// Widget compact „Masa de azi” (preview identic cu cel pentru Home Screen Widget).
class TodayMealsWidgetCard extends ConsumerWidget {
  const TodayMealsWidgetCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayAsync = ref.watch(todayMealsProvider);
    final theme = Theme.of(context);
    final today = DateTime.now();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.widgets_outlined,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Masa de azi (${kWeekdayFullRo[today.weekday]})',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            todayAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Eroare: $e'),
              data: (meals) {
                if (meals.isEmpty) {
                  return Text(
                    'Nicio masă planificată pentru azi. Generează planul din tab-ul Plan!',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  );
                }
                return Column(
                  children: meals.map((m) {
                    final mt = MealType.fromKey(m.meal.mealType);
                    return InkWell(
                      onTap: m.recipe != null
                          ? () => context.push(
                                '/recipes/${m.recipe!.id}?servings=${m.meal.servings}',
                              )
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Icon(
                              mt.icon,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 72,
                              child: Text(
                                mt.label,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                m.displayTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
