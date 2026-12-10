import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';

class DailyNeedsScreen extends ConsumerWidget {
  const DailyNeedsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefsAsync = ref.watch(userPreferencesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Necesarul meu zilnic'),
        actions: [
          TextButton.icon(
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person_outline_rounded, size: 18),
            label: const Text('Profil'),
          ),
        ],
      ),
      body: prefsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Eroare: $e')),
        data: (prefs) {
          final recommended = NutritionCalculator.calculate(
            BodyProfileInput.fromPreferences(prefs),
          );
          final effective = NutritionCalculator.resolveEffectiveTargets(prefs);
          final enabledMeals = prefs.enabledMealTypes.isEmpty
              ? const ['mic_dejun', 'pranz', 'cina']
              : prefs.enabledMealTypes;
          final mealTargets = NutritionCalculator.computeMealTargets(
            daily: effective,
            enabledMealTypes: enabledMeals,
            distribution: prefs.mealDistribution,
            postWorkoutMealType: prefs.postWorkoutMealType,
          );
          final theme = Theme.of(context);

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
            children: [
              // Rezumat BMR / TDEE / Țintă calorii
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Ținta zilnică',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(
                              effective.formulaUsed,
                              style: const TextStyle(fontSize: 11.5),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _EnergyStat(
                              title: 'BMR',
                              value: '${recommended.bmr}',
                              sub: 'kcal bazal',
                            ),
                          ),
                          Expanded(
                            child: _EnergyStat(
                              title: 'TDEE',
                              value: '${recommended.tdee}',
                              sub: 'menținere',
                            ),
                          ),
                          Expanded(
                            child: _EnergyStat(
                              title: 'Țintă',
                              value: '${effective.targetKcal}',
                              sub: effective.dailyDeltaKcal == 0
                                  ? 'menținere'
                                  : '${effective.dailyDeltaKcal > 0 ? '+' : ''}${effective.dailyDeltaKcal} kcal',
                              highlight: true,
                            ),
                          ),
                        ],
                      ),
                      if (recommended.safetyClamped &&
                          recommended.safetyMessage != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.warning.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.shield_outlined,
                                size: 18,
                                color: AppColors.warning,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  recommended.safetyMessage!,
                                  style: const TextStyle(fontSize: 12.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Macronutrienți + Editare manuală & Reset
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Macronutrienți / zi',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          TextButton.icon(
                            onPressed: () => _showOverrideDialog(
                              context,
                              ref,
                              effective: effective,
                              recommended: recommended,
                            ),
                            icon: const Icon(Icons.edit_outlined, size: 16),
                            label: const Text('Editează'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _MacroBarRow(
                        label: 'Proteine',
                        grams: effective.proteinGrams,
                        perKg: prefs.weightKg > 0
                            ? effective.proteinGrams / prefs.weightKg
                            : 0,
                        percent: effective.proteinPercent,
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 10),
                      _MacroBarRow(
                        label: 'Carbohidrați',
                        grams: effective.carbsGrams,
                        perKg: prefs.weightKg > 0
                            ? effective.carbsGrams / prefs.weightKg
                            : 0,
                        percent: effective.carbsPercent,
                        color: const Color(0xFF1E88E5),
                      ),
                      const SizedBox(height: 10),
                      _MacroBarRow(
                        label: 'Grăsimi',
                        grams: effective.fatGrams,
                        perKg: prefs.weightKg > 0
                            ? effective.fatGrams / prefs.weightKg
                            : 0,
                        percent: effective.fatPercent,
                        color: const Color(0xFFD97706),
                      ),
                      if (prefs.macroOverrideEnabled) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                _resetToRecommended(ref, recommended),
                            icon: const Icon(Icons.restore_rounded, size: 18),
                            label: const Text('Resetează la recomandat'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Distribuție pe mese + Masă post-antrenament
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Distribuție pe mese',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () =>
                                _showDistributionDialog(context, ref, prefs),
                            child: const Text('Ajustează %'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String?>(
                        initialValue: enabledMeals
                                .contains(prefs.postWorkoutMealType)
                            ? prefs.postWorkoutMealType
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Masă post-antrenament (opțional)',
                          helperText:
                              'Alocă mai multe proteine și carbohidrați acestei mese',
                          isDense: true,
                        ),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('Fără masă specială post-antrenament'),
                          ),
                          ...enabledMeals.map(
                            (m) => DropdownMenuItem<String?>(
                              value: m,
                              child: Text(MealType.fromKey(m).label),
                            ),
                          ),
                        ],
                        onChanged: (val) async {
                          await ref.read(appDatabaseProvider).savePreferences(
                                UserPreferencesTableCompanion(
                                  postWorkoutMealType: drift.Value(val),
                                ),
                              );
                        },
                      ),
                      const SizedBox(height: 14),
                      ...mealTargets.map((mt) {
                        final meta = MealType.fromKey(mt.mealType);
                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(meta.icon, color: theme.colorScheme.primary),
                          title: Row(
                            children: [
                              Text(
                                '${meta.label} (${mt.percent}%)',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              if (mt.isPostWorkout) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary
                                        .withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'Post-sală',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          subtitle: Text(
                            'P ${mt.protein}g • C ${mt.carbs}g • G ${mt.fat}g',
                          ),
                          trailing: Text(
                            '${mt.kcal} kcal',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Estimările sunt orientative, nu sfat medical. Ajustează-le în funcție de evoluția greutății și nivelul de energie.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _resetToRecommended(
    WidgetRef ref,
    NutritionTargets recommended,
  ) async {
    HapticFeedback.lightImpact();
    await ref.read(appDatabaseProvider).savePreferences(
          UserPreferencesTableCompanion(
            macroOverrideEnabled: const drift.Value(false),
            targetDailyKcal: drift.Value(recommended.targetKcal),
            targetDailyProtein: drift.Value(recommended.proteinGrams),
            targetDailyCarbs: drift.Value(recommended.carbsGrams),
            targetDailyFat: drift.Value(recommended.fatGrams),
          ),
        );
  }

  Future<void> _showOverrideDialog(
    BuildContext context,
    WidgetRef ref, {
    required NutritionTargets effective,
    required NutritionTargets recommended,
  }) async {
    final kcalCtrl = TextEditingController(text: '${effective.targetKcal}');
    final pCtrl = TextEditingController(text: '${effective.proteinGrams}');
    final cCtrl = TextEditingController(text: '${effective.carbsGrams}');
    final fCtrl = TextEditingController(text: '${effective.fatGrams}');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Suprascrie țintele zilnice'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: kcalCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Calorii / zi',
                  suffixText: 'kcal',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: pCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Proteine / zi',
                  suffixText: 'g',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: cCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Carbohidrați / zi',
                  suffixText: 'g',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: fCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Grăsimi / zi',
                  suffixText: 'g',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await _resetToRecommended(ref, recommended);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Recomandat'),
          ),
          FilledButton(
            onPressed: () async {
              final kcal =
                  int.tryParse(kcalCtrl.text.trim()) ?? effective.targetKcal;
              final p =
                  int.tryParse(pCtrl.text.trim()) ?? effective.proteinGrams;
              final c = int.tryParse(cCtrl.text.trim()) ?? effective.carbsGrams;
              final f = int.tryParse(fCtrl.text.trim()) ?? effective.fatGrams;
              await ref.read(appDatabaseProvider).savePreferences(
                    UserPreferencesTableCompanion(
                      macroOverrideEnabled: const drift.Value(true),
                      targetDailyKcal: drift.Value(kcal.clamp(1000, 6500)),
                      targetDailyProtein: drift.Value(p.clamp(40, 400)),
                      targetDailyCarbs: drift.Value(c.clamp(20, 800)),
                      targetDailyFat: drift.Value(f.clamp(20, 250)),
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
    pCtrl.dispose();
    cCtrl.dispose();
    fCtrl.dispose();
  }

  Future<void> _showDistributionDialog(
    BuildContext context,
    WidgetRef ref,
    UserPreferencesTableData prefs,
  ) async {
    final enabled = prefs.enabledMealTypes.isEmpty
        ? ['mic_dejun', 'pranz', 'cina']
        : prefs.enabledMealTypes;
    final current = Map<String, int>.from(prefs.mealDistribution);
    final ctrls = {
      for (final m in enabled)
        m: TextEditingController(text: '${current[m] ?? 25}'),
    };

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Procente pe mese'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Procentele se normalizează automat la 100%.',
              style: TextStyle(fontSize: 12.5),
            ),
            const SizedBox(height: 10),
            ...enabled.map(
              (m) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextField(
                  controller: ctrls[m],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: MealType.fromKey(m).label,
                    suffixText: '%',
                    isDense: true,
                  ),
                ),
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
              final next = Map<String, int>.from(current);
              for (final m in enabled) {
                next[m] = (int.tryParse(ctrls[m]!.text.trim()) ?? 25)
                    .clamp(5, 80);
              }
              await ref.read(appDatabaseProvider).savePreferences(
                    UserPreferencesTableCompanion(
                      mealDistributionJson: drift.Value(jsonEncode(next)),
                    ),
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Salvează'),
          ),
        ],
      ),
    );

    for (final c in ctrls.values) {
      c.dispose();
    }
  }
}

class _EnergyStat extends StatelessWidget {
  const _EnergyStat({
    required this.title,
    required this.value,
    required this.sub,
    this.highlight = false,
  });

  final String title;
  final String value;
  final String sub;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: highlight
            ? theme.colorScheme.primary.withValues(alpha: 0.12)
            : theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(title, style: theme.textTheme.labelSmall),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: highlight ? theme.colorScheme.primary : null,
            ),
          ),
          Text(
            sub,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroBarRow extends StatelessWidget {
  const _MacroBarRow({
    required this.label,
    required this.grams,
    required this.perKg,
    required this.percent,
    required this.color,
  });

  final String label;
  final int grams;
  final double perKg;
  final double percent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
            const Spacer(),
            Text(
              '${grams}g  (${perKg.toStringAsFixed(1)} g/kg • ${percent.round()}%)',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: (percent / 100.0).clamp(0.0, 1.0),
            minHeight: 8,
            color: color,
            backgroundColor: color.withValues(alpha: 0.16),
          ),
        ),
      ],
    );
  }
}
