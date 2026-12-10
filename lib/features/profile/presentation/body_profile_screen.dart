import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/constants/fitness_constants.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';

class BodyProfileScreen extends ConsumerStatefulWidget {
  const BodyProfileScreen({super.key});

  @override
  ConsumerState<BodyProfileScreen> createState() => _BodyProfileScreenState();
}

class _BodyProfileScreenState extends ConsumerState<BodyProfileScreen> {
  final _ageCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();
  final _weightCtrl = TextEditingController();
  final _bfCtrl = TextEditingController();
  final _dislikeSearchCtrl = TextEditingController();

  bool _loaded = false;
  bool _saving = false;

  BiologicalSex _sex = BiologicalSex.male;
  bool _useKatch = false;
  ActivityLevel _activity = ActivityLevel.moderate;
  int _gymWorkouts = 4;
  FitnessGoal _goal = FitnessGoal.maintain;
  double _weeklyRate = 0.0;

  EatingStyle _eatingStyle = EatingStyle.omnivorGym;
  final Set<String> _preferredGroups = {...kDefaultPreferredFoodGroupKeys};
  final Set<String> _dislikedCategories = {...kDefaultDislikedCategoryKeys};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await ref.read(appDatabaseProvider).getPreferences();
    if (!mounted) return;
    setState(() {
      _sex = BiologicalSex.fromKey(prefs.sex);
      _ageCtrl.text = '${prefs.age}';
      _heightCtrl.text = prefs.heightCm.round().toString();
      _weightCtrl.text = _fmtWeight(prefs.weightKg);
      if (prefs.bodyFatPercent != null) {
        _bfCtrl.text = _fmtWeight(prefs.bodyFatPercent!);
      }
      _useKatch = prefs.useKatchMcArdle;
      _activity = ActivityLevel.fromKey(prefs.activityLevel);
      _gymWorkouts = prefs.gymWorkoutsPerWeek;
      _goal = FitnessGoal.fromKey(prefs.fitnessGoal);
      _weeklyRate = prefs.weeklyRateKg;
      _eatingStyle = EatingStyle.fromKey(prefs.eatingStyle);
      _preferredGroups
        ..clear()
        ..addAll(prefs.preferredFoodGroups);
      _dislikedCategories
        ..clear()
        ..addAll(prefs.dislikedCategories);
      _loaded = true;
    });
  }

  @override
  void dispose() {
    _ageCtrl.dispose();
    _heightCtrl.dispose();
    _weightCtrl.dispose();
    _bfCtrl.dispose();
    _dislikeSearchCtrl.dispose();
    super.dispose();
  }

  BodyProfileInput _currentInput() {
    final age = int.tryParse(_ageCtrl.text.trim()) ?? 28;
    final height =
        double.tryParse(_heightCtrl.text.trim().replaceAll(',', '.')) ?? 178;
    final weight =
        double.tryParse(_weightCtrl.text.trim().replaceAll(',', '.')) ?? 80;
    final bf = double.tryParse(_bfCtrl.text.trim().replaceAll(',', '.'));

    return BodyProfileInput(
      sex: _sex,
      age: age,
      heightCm: height,
      weightKg: weight,
      bodyFatPercent: bf,
      useKatchMcArdle: _useKatch && bf != null,
      activityLevel: _activity,
      gymWorkoutsPerWeek: _gymWorkouts,
      fitnessGoal: _goal,
      weeklyRateKg: _weeklyRate,
    );
  }

  Future<void> _save({bool openNeedsAfter = false}) async {
    setState(() => _saving = true);
    HapticFeedback.mediumImpact();

    final db = ref.read(appDatabaseProvider);
    final existing = await db.getPreferences();
    final input = _currentInput();
    final targets = NutritionCalculator.calculate(input);

    // Actualizează dietele compatibile cu stilul de alimentație ales
    final nextDiets = <String>{...existing.diets};
    nextDiets.removeAll(
      const ['omnivor', 'vegetarian', 'vegan', 'pescatarian'],
    );
    switch (_eatingStyle) {
      case EatingStyle.omnivorGym:
      case EatingStyle.omnivor:
        nextDiets.add(DietType.omnivor.key);
      case EatingStyle.pescatarian:
        nextDiets.add(DietType.pescatarian.key);
      case EatingStyle.vegetarian:
        nextDiets.add(DietType.vegetarian.key);
      case EatingStyle.vegan:
        nextDiets.add(DietType.vegan.key);
    }

    await db.savePreferences(
      UserPreferencesTableCompanion(
        sex: drift.Value(input.sex.key),
        age: drift.Value(input.age.clamp(14, 95)),
        heightCm: drift.Value(input.heightCm.clamp(120, 230)),
        weightKg: drift.Value(input.weightKg.clamp(35, 250)),
        bodyFatPercent: drift.Value(
          input.bodyFatPercent != null &&
                  input.bodyFatPercent! >= 4 &&
                  input.bodyFatPercent! <= 60
              ? input.bodyFatPercent
              : null,
        ),
        useKatchMcArdle: drift.Value(input.useKatchMcArdle),
        activityLevel: drift.Value(input.activityLevel.key),
        gymWorkoutsPerWeek: drift.Value(input.gymWorkoutsPerWeek),
        fitnessGoal: drift.Value(input.fitnessGoal.key),
        weeklyRateKg: drift.Value(input.weeklyRateKg),
        profileConfigured: const drift.Value(true),
        eatingStyle: drift.Value(_eatingStyle.key),
        dietsJson: drift.Value(jsonEncode(nextDiets.toList())),
        preferredFoodGroupsJson:
            drift.Value(jsonEncode(_preferredGroups.toList())),
        dislikedCategoriesJson:
            drift.Value(jsonEncode(_dislikedCategories.toList())),
        // Actualizează țintele dacă utilizatorul nu are suprascriere manuală activă
        targetDailyKcal: existing.macroOverrideEnabled
            ? const drift.Value.absent()
            : drift.Value(targets.targetKcal),
        targetDailyProtein: existing.macroOverrideEnabled
            ? const drift.Value.absent()
            : drift.Value(targets.proteinGrams),
        targetDailyCarbs: existing.macroOverrideEnabled
            ? const drift.Value.absent()
            : drift.Value(targets.carbsGrams),
        targetDailyFat: existing.macroOverrideEnabled
            ? const drift.Value.absent()
            : drift.Value(targets.fatGrams),
      ),
    );

    if (!mounted) return;
    setState(() => _saving = false);

    if (openNeedsAfter) {
      context.push('/profile/needs');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Profil salvat! Țintă calculată: ${targets.targetKcal} kcal • ${targets.proteinGrams}g proteine/zi.',
          ),
        ),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final preview = NutritionCalculator.calculate(_currentInput());
    final theme = Theme.of(context);
    final dislikeQuery = normalizeRo(_dislikeSearchCtrl.text);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilul meu'),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => _save(),
            child: const Text(
              'Salvează',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          // Previzualizare live BMR / TDEE / Țintă
          Card(
            color: theme.colorScheme.primary.withValues(alpha: 0.09),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.fitness_center_rounded,
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Estimare live (${preview.formulaUsed})',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _saving
                            ? null
                            : () => _save(openNeedsAfter: true),
                        child: const Text('Detalii →'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _PreviewPill('${preview.targetKcal}', 'kcal/zi', AppColors.secondary),
                      _PreviewPill('${preview.proteinGrams}g', 'Proteine', AppColors.primary),
                      _PreviewPill('${preview.carbsGrams}g', 'Carbo', const Color(0xFF1E88E5)),
                      _PreviewPill('${preview.fatGrams}g', 'Grăsimi', const Color(0xFFD97706)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          _Header('Date corporale (metric)'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SegmentedButton<BiologicalSex>(
                    segments: BiologicalSex.values
                        .map(
                          (s) => ButtonSegment(
                            value: s,
                            label: Text(s.label),
                            icon: Icon(s.icon),
                          ),
                        )
                        .toList(),
                    selected: {_sex},
                    onSelectionChanged: (sel) =>
                        setState(() => _sex = sel.first),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _ageCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Vârstă',
                            suffixText: 'ani',
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _heightCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Înălțime',
                            suffixText: 'cm',
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _weightCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Greutate',
                            suffixText: 'kg',
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _bfCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: '% grăsime corporală (opțional)',
                      hintText: 'Ex: 16',
                      suffixText: '%',
                      isDense: true,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  if (_bfCtrl.text.trim().isNotEmpty)
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Folosește formula Katch-McArdle'),
                      subtitle: const Text(
                        'Mai precisă dacă îți cunoști % de grăsime corporală',
                      ),
                      value: _useKatch,
                      onChanged: (v) => setState(() => _useKatch = v),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          _Header('Activitate & antrenamente la sală'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<ActivityLevel>(
                    initialValue: _activity,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Nivel de activitate',
                      isDense: true,
                    ),
                    items: ActivityLevel.values
                        .map(
                          (a) => DropdownMenuItem(
                            value: a,
                            child: Text('${a.label} — ${a.subtitle}'),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _activity = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Antrenamente la sală / săptămână',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      IconButton.filledTonal(
                        visualDensity: VisualDensity.compact,
                        onPressed: _gymWorkouts > 0
                            ? () => setState(() => _gymWorkouts--)
                            : null,
                        icon: const Icon(Icons.remove_rounded),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          '$_gymWorkouts',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      IconButton.filledTonal(
                        visualDensity: VisualDensity.compact,
                        onPressed: _gymWorkouts < 14
                            ? () => setState(() => _gymWorkouts++)
                            : null,
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          _Header('Obiectiv & ritm'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...FitnessGoal.values.map((g) {
                    final sel = _goal == g;
                    return ListTile(
                      dense: true,
                      selected: sel,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: Icon(g.icon),
                      title: Text(
                        g.label,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(g.description),
                      trailing: Icon(
                        sel
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                      ),
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() {
                          _goal = g;
                          _weeklyRate = g.defaultWeeklyRateKg;
                        });
                      },
                    );
                  }),
                  if (_goal != FitnessGoal.maintain) ...[
                    const Divider(height: 16),
                    const Padding(
                      padding: EdgeInsets.only(left: 8, bottom: 8),
                      child: Text(
                        'Ritm săptămânal dorit:',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: _goal.allowedRatesKg.map((rate) {
                        final sign = rate > 0 ? '+' : '';
                        return ChoiceChip(
                          label: Text(
                            '$sign${rate.toStringAsFixed(2).replaceAll('.', ',')} kg/săpt.',
                          ),
                          selected: (_weeklyRate - rate).abs() < 0.01,
                          onSelected: (_) => setState(() => _weeklyRate = rate),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          _Header('Stil de alimentație & preferințe sală'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<EatingStyle>(
                    initialValue: _eatingStyle,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Stil de alimentație',
                      isDense: true,
                    ),
                    items: EatingStyle.values
                        .map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text(e.label),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _eatingStyle = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Tipuri de mâncare pe care le preferi',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: kPreferredFoodGroups.map((g) {
                      final sel = _preferredGroups.contains(g.key);
                      return FilterChip(
                        avatar: Icon(g.icon, size: 16),
                        label: Text(g.label),
                        selected: sel,
                        onSelected: (v) {
                          setState(() {
                            if (v) {
                              _preferredGroups.add(g.key);
                            } else {
                              _preferredGroups.remove(g.key);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Nu vreau (excluse din planul automat)',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Salatele și humusul sunt excluse implicit; apasă pe ele dacă vrei să le reactivezi.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _dislikeSearchCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Caută sau adaugă categorie/ingredient...',
                      prefixIcon: Icon(Icons.search_rounded, size: 18),
                      isDense: true,
                    ),
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (val) {
                      final clean = val.trim().toLowerCase();
                      if (clean.isNotEmpty) {
                        setState(() {
                          _dislikedCategories.add(clean);
                          _dislikeSearchCtrl.clear();
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ...kDislikedCategories
                          .where(
                            (c) =>
                                dislikeQuery.isEmpty ||
                                normalizeRo(c.label).contains(dislikeQuery),
                          )
                          .map((c) {
                        final sel = _dislikedCategories.contains(c.key);
                        return FilterChip(
                          label: Text(c.label),
                          selected: sel,
                          selectedColor:
                              AppColors.danger.withValues(alpha: 0.16),
                          onSelected: (v) {
                            setState(() {
                              if (v) {
                                _dislikedCategories.add(c.key);
                              } else {
                                _dislikedCategories.remove(c.key);
                              }
                            });
                          },
                        );
                      }),
                      ..._dislikedCategories
                          .where(
                            (k) => !kDislikedCategories.any((c) => c.key == k),
                          )
                          .map(
                            (custom) => InputChip(
                              label: Text(custom),
                              onDeleted: () => setState(
                                () => _dislikedCategories.remove(custom),
                              ),
                            ),
                          ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _saving ? null : () => _save(openNeedsAfter: true),
            icon: const Icon(Icons.calculate_rounded),
            label: const Text('Salvează și vezi Necesarul meu zilnic'),
          ),
          const SizedBox(height: 10),
          Text(
            'Notă: estimările calorice și de macronutrienți sunt orientative, nu constituie sfat medical.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _fmtWeight(double v) =>
      (v - v.roundToDouble()).abs() < 0.05 ? v.round().toString() : v.toStringAsFixed(1);
}

class _Header extends StatelessWidget {
  const _Header(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class _PreviewPill extends StatelessWidget {
  const _PreviewPill(this.val, this.label, this.color);
  final String val;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          val,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
