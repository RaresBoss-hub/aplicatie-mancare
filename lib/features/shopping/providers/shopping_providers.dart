import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/shopping/data/shopping_repository.dart';

final shoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  return ShoppingRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(plannerRepositoryProvider),
  );
});

final currentWeekPlanIdProvider = FutureProvider<String>((ref) async {
  final weekStart = ref.watch(selectedWeekStartProvider);
  final plan =
      await ref.watch(plannerRepositoryProvider).getOrCreatePlanForWeek(weekStart);
  return plan.id;
});

final currentWeekShoppingItemsProvider =
    StreamProvider<List<ShoppingItem>>((ref) async* {
  final planId = await ref.watch(currentWeekPlanIdProvider.future);
  yield* ref.watch(shoppingRepositoryProvider).watchItemsForPlan(planId);
});

class ShoppingModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
  void set(bool value) => state = value;
}

final shoppingBigFontModeProvider =
    NotifierProvider<ShoppingModeNotifier, bool>(ShoppingModeNotifier.new);
