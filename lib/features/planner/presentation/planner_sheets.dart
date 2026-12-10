import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/data/planner_repository.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/domain/meal_plan_generator.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';

/// Bottom sheet pentru generarea planului săptămânal (cu opțiuni Rețete de sală & Meal Prep).
Future<PlanGenerationOptions?> showGeneratePlanSheet(
  BuildContext context, {
  required int lockedCount,
  bool defaultGymMode = false,
}) {
  var enableMealPrep = false;
  var extraDays = 1;
  var onlyGymRecipes = defaultGymMode;

  return showModalBottomSheet<PlanGenerationOptions>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        final theme = Theme.of(ctx);
        final maxH = MediaQuery.sizeOf(ctx).height * 0.85;
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxH),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Generează planul săptămânii',
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            lockedCount > 0
                                ? 'Respectă dieta, alergenii și timpul tău. Cele $lockedCount mese blocate vor rămâne neschimbate.'
                                : 'Generează 7 zile echilibrate pe calorii, proteine (≤ +10%) și buget.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Card(
                            child: SwitchListTile(
                              dense: true,
                              secondary:
                                  const Icon(Icons.fitness_center_rounded),
                              title: const Text(
                                'Rețete dedicate de sală (ieftine)',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              subtitle: const Text(
                                'Pui, curcan, ouă, ton, brânză de vaci, iaurt grecesc, orez, cartofi, paste și ovăz.',
                              ),
                              value: onlyGymRecipes,
                              onChanged: (v) =>
                                  setState(() => onlyGymRecipes = v),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Card(
                            child: SwitchListTile(
                              dense: true,
                              secondary: const Icon(Icons.kitchen_outlined),
                              title: const Text(
                                'Mod Meal Prep / Resturi',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              subtitle: const Text(
                                'Gătești porții duble luni și joi, iar zilele următoare reîncălzești fără să gătești.',
                              ),
                              value: enableMealPrep,
                              onChanged: (v) =>
                                  setState(() => enableMealPrep = v),
                            ),
                          ),
                          if (enableMealPrep) ...[
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text('Zile de resturi:'),
                                ChoiceChip(
                                  label: const Text('+1 zi'),
                                  selected: extraDays == 1,
                                  onSelected: (_) =>
                                      setState(() => extraDays = 1),
                                ),
                                ChoiceChip(
                                  label: const Text('+2 zile'),
                                  selected: extraDays == 2,
                                  onSelected: (_) =>
                                      setState(() => extraDays = 2),
                                ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        Navigator.pop(
                          ctx,
                          PlanGenerationOptions(
                            enableMealPrep: enableMealPrep,
                            mealPrepExtraDays: extraDays,
                            onlyGymRecipes: onlyGymRecipes,
                          ),
                        );
                      },
                      icon: const Icon(Icons.auto_awesome_rounded),
                      label: const Text('Generează planul'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

/// Bottom sheet pentru Swap (alternative sugerate inteligent + căutare).
Future<void> showSwapRecipeSheet(
  BuildContext context,
  WidgetRef ref, {
  required DateTime weekStart,
  required PlannedMealWithRecipe item,
}) async {
  final repo = ref.read(plannerRepositoryProvider);
  final suggestions = await repo.getSwapSuggestions(
    weekStart: weekStart,
    mealType: item.meal.mealType,
    currentRecipeId: item.meal.recipeId,
  );
  final allRecipes = ref.read(allRecipesStreamProvider).asData?.value ?? const [];

  if (!context.mounted) return;
  final searchCtrl = TextEditingController();

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        final q = normalizeRo(searchCtrl.text);
        final list = q.isEmpty
            ? suggestions
            : allRecipes
                .where(
                  (r) =>
                      !r.isBlocked &&
                      r.id != item.meal.recipeId &&
                      (normalizeRo(r.title).contains(q) ||
                          normalizeRo(r.cuisine).contains(q)),
                )
                .take(25)
                .toList();

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          maxChildSize: 0.92,
          builder: (ctx, scrollCtrl) => Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Schimbă rețeta (${MealType.fromKey(item.meal.mealType).label})',
                      style: Theme.of(ctx)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: searchCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Caută o altă rețetă...',
                        prefixIcon: Icon(Icons.search_rounded),
                        isDense: true,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: list.isEmpty
                    ? const Center(child: Text('Nu s-au găsit alternative.'))
                    : ListView.separated(
                        controller: scrollCtrl,
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: list.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 6),
                        itemBuilder: (ctx, idx) {
                          final r = list[idx];
                          return Card(
                            child: ListTile(
                              title: Text(
                                r.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                '${r.totalMinutes} min • ${r.cuisine} • ${r.kcalPerServing} kcal',
                              ),
                              trailing: const Icon(Icons.swap_horiz_rounded),
                              onTap: () async {
                                HapticFeedback.lightImpact();
                                await repo.swapRecipe(item.meal.id, r.id);
                                if (ctx.mounted) Navigator.pop(ctx);
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    ),
  );
  searchCtrl.dispose();
}

/// Bottom sheet pentru adăugare manuală: alege o rețetă SAU „Masă în oraș / fără gătit”.
Future<void> showAddMealSheet(
  BuildContext context,
  WidgetRef ref, {
  required DateTime date,
  required String mealType,
}) async {
  final repo = ref.read(plannerRepositoryProvider);
  final allRecipes = ref.read(allRecipesStreamProvider).asData?.value ?? const [];
  final searchCtrl = TextEditingController();
  final diningCtrl = TextEditingController(text: 'Masă în oraș / fără gătit');
  var filterByMealType = true;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => DefaultTabController(
      length: 2,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        maxChildSize: 0.94,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${kWeekdayFullRo[date.weekday]} • ${MealType.fromKey(mealType).label}',
                      style: Theme.of(ctx)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ),
            const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.menu_book_rounded), text: 'Alege rețetă'),
                Tab(
                  icon: Icon(Icons.storefront_rounded),
                  text: 'În oraș / fără gătit',
                ),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  StatefulBuilder(
                    builder: (ctx, setState) {
                      final q = normalizeRo(searchCtrl.text);
                      final list = allRecipes.where((r) {
                        if (r.isBlocked) return false;
                        if (filterByMealType &&
                            q.isEmpty &&
                            !r.mealTypes.contains(mealType)) {
                          return false;
                        }
                        if (q.isNotEmpty) {
                          return normalizeRo(r.title).contains(q) ||
                              normalizeRo(r.cuisine).contains(q);
                        }
                        return true;
                      }).toList();

                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: searchCtrl,
                                    decoration: const InputDecoration(
                                      hintText: 'Caută rețetă...',
                                      prefixIcon: Icon(Icons.search_rounded),
                                      isDense: true,
                                    ),
                                    onChanged: (_) => setState(() {}),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FilterChip(
                                  label: const Text('Potrivite'),
                                  selected: filterByMealType,
                                  onSelected: (v) =>
                                      setState(() => filterByMealType = v),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: ListView.separated(
                              controller: scrollCtrl,
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                              itemCount: list.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 6),
                              itemBuilder: (ctx, idx) {
                                final r = list[idx];
                                return Card(
                                  child: ListTile(
                                    title: Text(
                                      r.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    subtitle: Text(
                                      '${r.totalMinutes} min • ${r.cuisine} • ${r.kcalPerServing} kcal',
                                    ),
                                    trailing:
                                        const Icon(Icons.add_circle_outline),
                                    onTap: () async {
                                      HapticFeedback.lightImpact();
                                      await repo.addManualRecipe(
                                        date: date,
                                        mealType: mealType,
                                        recipeId: r.id,
                                      );
                                      if (ctx.mounted) Navigator.pop(ctx);
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Nu adaugă ingrediente în lista de cumpărături și blochează slotul la regenerare.',
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: diningCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Etichetă masă',
                            prefixIcon: Icon(Icons.restaurant_rounded),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            'Masă în oraș / fără gătit',
                            'Comandă acasă',
                            'La familie / prieteni',
                            'Resturi din frigider',
                          ].map((preset) {
                            return ActionChip(
                              label: Text(preset),
                              onPressed: () => diningCtrl.text = preset,
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () async {
                              await repo.addDiningOut(
                                date: date,
                                mealType: mealType,
                                label: diningCtrl.text,
                              );
                              if (ctx.mounted) Navigator.pop(ctx);
                            },
                            icon: const Icon(Icons.check_rounded),
                            label: const Text('Salvează în plan'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  searchCtrl.dispose();
  diningCtrl.dispose();
}

/// Dialog accesibil pentru mutarea unei mese în altă zi / tip de masă.
Future<void> showMoveMealSheet(
  BuildContext context,
  WidgetRef ref, {
  required DateTime weekStart,
  required PlannedMealWithRecipe item,
  required List<String> enabledMeals,
}) async {
  final days = daysOfWeek(weekStart);
  var selectedDate = dateOnly(item.meal.date);
  var selectedMealType = item.meal.mealType;

  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mută „${item.displayTitle}”',
                style: Theme.of(ctx)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: days.map((d) {
                  return ChoiceChip(
                    label: Text('${kWeekdayShortRo[d.weekday]} ${d.day}'),
                    selected: isSameDay(selectedDate, d),
                    onSelected: (_) => setState(() => selectedDate = d),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                children: enabledMeals.map((m) {
                  return ChoiceChip(
                    label: Text(MealType.fromKey(m).label),
                    selected: selectedMealType == m,
                    onSelected: (_) => setState(() => selectedMealType = m),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    await ref.read(plannerRepositoryProvider).moveOrSwapMeal(
                          draggedMealId: item.meal.id,
                          targetDate: selectedDate,
                          targetMealType: selectedMealType,
                        );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  child: const Text('Mută masa'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Dialog pentru copierea planului dintr-o săptămână în alta.
Future<void> showCopyWeekSheet(
  BuildContext context,
  WidgetRef ref, {
  required DateTime currentWeekStart,
}) async {
  final repo = ref.read(plannerRepositoryProvider);
  final prevWeek = currentWeekStart.subtract(const Duration(days: 7));
  final nextWeek = currentWeekStart.add(const Duration(days: 7));

  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.copy_rounded)),
            title: const Text('Copiază această săptămână în săptămâna viitoare'),
            subtitle: Text(
              '${formatWeekRangeRo(currentWeekStart)} → ${formatWeekRangeRo(nextWeek)}',
            ),
            onTap: () async {
              final count = await repo.copyWeekPlan(
                fromWeekStart: currentWeekStart,
                toWeekStart: nextWeek,
              );
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    count > 0
                        ? 'Am copiat $count mese în săptămâna viitoare.'
                        : 'Nu există mese de copiat în această săptămână.',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.history_rounded)),
            title: const Text('Copiază din săptămâna anterioară aici'),
            subtitle: Text(
              '${formatWeekRangeRo(prevWeek)} → ${formatWeekRangeRo(currentWeekStart)}',
            ),
            onTap: () async {
              final count = await repo.copyWeekPlan(
                fromWeekStart: prevWeek,
                toWeekStart: currentWeekStart,
              );
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    count > 0
                        ? 'Am copiat $count mese din săptămâna anterioară.'
                        : 'Săptămâna anterioară nu are mese salvate.',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    ),
  );
}

/// Dialog rapid folosit din Detaliu Rețetă pentru a adăuga o rețetă direct în plan.
Future<void> showAddRecipeToPlanDialog(
  BuildContext context,
  WidgetRef ref, {
  required Recipe recipe,
  required int servings,
}) async {
  final weekStart = ref.read(selectedWeekStartProvider);
  final days = daysOfWeek(weekStart);
  var selectedDate = days.firstWhere(
    (d) => isSameDay(d, DateTime.now()),
    orElse: () => days.first,
  );
  var selectedMealType = recipe.mealTypes.isNotEmpty
      ? recipe.mealTypes.first
      : MealType.pranz.key;

  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Adaugă în plan (${formatWeekRangeRo(weekStart)})',
                style: Theme.of(ctx)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(recipe.title),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: days.map((d) {
                  return ChoiceChip(
                    label: Text('${kWeekdayShortRo[d.weekday]} ${d.day}'),
                    selected: isSameDay(selectedDate, d),
                    onSelected: (_) => setState(() => selectedDate = d),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: MealType.values.map((m) {
                  return ChoiceChip(
                    label: Text(m.label),
                    selected: selectedMealType == m.key,
                    onSelected: (_) => setState(() => selectedMealType = m.key),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () async {
                    await ref.read(plannerRepositoryProvider).addManualRecipe(
                          date: selectedDate,
                          mealType: selectedMealType,
                          recipeId: recipe.id,
                          servings: servings,
                        );
                    if (!ctx.mounted) return;
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Adăugat ${kWeekdayFullRo[selectedDate.weekday]} la ${MealType.fromKey(selectedMealType).label}.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.calendar_today_rounded),
                  label: const Text('Adaugă în plan'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
