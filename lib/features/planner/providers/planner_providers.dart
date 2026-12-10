import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';

enum PlannerViewMode { week, day }

final plannerRepositoryProvider = Provider<PlannerRepository>((ref) {
  return PlannerRepository(ref.watch(appDatabaseProvider));
});

class SelectedWeekNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => startOfWeek(DateTime.now());

  void previousWeek() => state = state.subtract(const Duration(days: 7));
  void nextWeek() => state = state.add(const Duration(days: 7));
  void goToCurrentWeek() => state = startOfWeek(DateTime.now());
  void setWeek(DateTime date) => state = startOfWeek(date);
}

final selectedWeekStartProvider =
    NotifierProvider<SelectedWeekNotifier, DateTime>(SelectedWeekNotifier.new);

class SelectedDayNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => dateOnly(DateTime.now());

  void setDay(DateTime day) => state = dateOnly(day);
}

final selectedDayProvider =
    NotifierProvider<SelectedDayNotifier, DateTime>(SelectedDayNotifier.new);

class PlannerViewModeNotifier extends Notifier<PlannerViewMode> {
  @override
  PlannerViewMode build() => PlannerViewMode.week;

  void setMode(PlannerViewMode mode) => state = mode;
}

final plannerViewModeProvider =
    NotifierProvider<PlannerViewModeNotifier, PlannerViewMode>(
  PlannerViewModeNotifier.new,
);

final weekPlannedMealsProvider =
    StreamProvider<List<PlannedMealWithRecipe>>((ref) {
  final weekStart = ref.watch(selectedWeekStartProvider);
  return ref.watch(plannerRepositoryProvider).watchMealsForWeek(weekStart);
});
