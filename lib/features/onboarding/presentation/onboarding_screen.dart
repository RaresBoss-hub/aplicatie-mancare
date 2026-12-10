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

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, this.isEditing = false});

  final bool isEditing;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  final _excludeSearchCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final _ageCtrl = TextEditingController(text: '28');
  final _heightCtrl = TextEditingController(text: '178');
  final _weightCtrl = TextEditingController(text: '80');

  int _step = 0;
  static const int _totalSteps = 8; // 0: Welcome + 1: Profil corporal + 6 pași
  bool _loaded = false;
  bool _saving = false;

  BiologicalSex _sex = BiologicalSex.male;
  ActivityLevel _activityLevel = ActivityLevel.moderate;
  int _gymWorkouts = 4;
  FitnessGoal _fitnessGoal = FitnessGoal.maintain;
  double _weeklyRateKg = 0.0;
  EatingStyle _eatingStyle = EatingStyle.omnivorGym;

  int _householdSize = 2;
  final Set<String> _diets = {'omnivor'};
  final Set<String> _excludedAllergens = {};
  final Set<String> _excludedIngredients = {};
  final Set<String> _enabledMealTypes = {'mic_dejun', 'pranz', 'cina'};
  int _maxCookMinutes = 45;
  double? _weeklyBudget;
  final Set<String> _favoriteCuisines = {'Românească', 'Italiană'};
  final Set<String> _dislikedCuisines = {};
  final Set<String> _favoriteIngredients = {};
  final Set<String> _dislikedIngredients = {};

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  Future<void> _loadExisting() async {
    final db = ref.read(appDatabaseProvider);
    final prefs = await db.getPreferences();
    if (!mounted) return;
    setState(() {
      _householdSize = prefs.householdSize;
      _sex = BiologicalSex.fromKey(prefs.sex);
      _ageCtrl.text = '${prefs.age}';
      _heightCtrl.text = prefs.heightCm.round().toString();
      _weightCtrl.text = prefs.weightKg.round().toString();
      _activityLevel = ActivityLevel.fromKey(prefs.activityLevel);
      _gymWorkouts = prefs.gymWorkoutsPerWeek;
      _fitnessGoal = FitnessGoal.fromKey(prefs.fitnessGoal);
      _weeklyRateKg = prefs.weeklyRateKg;
      _eatingStyle = EatingStyle.fromKey(prefs.eatingStyle);
      _diets
        ..clear()
        ..addAll(prefs.diets.isEmpty ? ['omnivor'] : prefs.diets);
      _excludedAllergens
        ..clear()
        ..addAll(prefs.excludedAllergens);
      _excludedIngredients
        ..clear()
        ..addAll(prefs.excludedIngredients);
      _enabledMealTypes
        ..clear()
        ..addAll(
          prefs.enabledMealTypes.isEmpty
              ? ['mic_dejun', 'pranz', 'cina']
              : prefs.enabledMealTypes,
        );
      _maxCookMinutes = prefs.maxCookMinutesPerDay;
      _weeklyBudget = prefs.weeklyBudgetRon;
      if (_weeklyBudget != null) {
        _budgetCtrl.text = _weeklyBudget!.round().toString();
      }
      _favoriteCuisines
        ..clear()
        ..addAll(prefs.favoriteCuisines);
      _dislikedCuisines
        ..clear()
        ..addAll(prefs.dislikedCuisines);
      _favoriteIngredients
        ..clear()
        ..addAll(prefs.favoriteIngredients);
      _dislikedIngredients
        ..clear()
        ..addAll(prefs.dislikedIngredients);
      if (widget.isEditing) {
        _step = 1;
      }
      _loaded = true;
    });
    if (widget.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_pageController.hasClients) {
          _pageController.jumpToPage(1);
        }
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _excludeSearchCtrl.dispose();
    _budgetCtrl.dispose();
    _ageCtrl.dispose();
    _heightCtrl.dispose();
    _weightCtrl.dispose();
    super.dispose();
  }

  void _goToStep(int next) {
    HapticFeedback.selectionClick();
    setState(() => _step = next);
    _pageController.animateToPage(
      next,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);
    HapticFeedback.mediumImpact();

    final parsedBudget =
        double.tryParse(_budgetCtrl.text.trim().replaceAll(',', '.'));
    final age = (int.tryParse(_ageCtrl.text.trim()) ?? 28).clamp(14, 95);
    final heightCm =
        (double.tryParse(_heightCtrl.text.trim().replaceAll(',', '.')) ?? 178)
            .clamp(120.0, 230.0);
    final weightKg =
        (double.tryParse(_weightCtrl.text.trim().replaceAll(',', '.')) ?? 80)
            .clamp(35.0, 250.0);
    final targets = NutritionCalculator.calculate(
      BodyProfileInput(
        sex: _sex,
        age: age,
        heightCm: heightCm,
        weightKg: weightKg,
        activityLevel: _activityLevel,
        gymWorkoutsPerWeek: _gymWorkouts,
        fitnessGoal: _fitnessGoal,
        weeklyRateKg: _weeklyRateKg,
      ),
    );
    final db = ref.read(appDatabaseProvider);
    await db.savePreferences(
      UserPreferencesTableCompanion(
        householdSize: drift.Value(_householdSize),
        sex: drift.Value(_sex.key),
        age: drift.Value(age),
        heightCm: drift.Value(heightCm),
        weightKg: drift.Value(weightKg),
        activityLevel: drift.Value(_activityLevel.key),
        gymWorkoutsPerWeek: drift.Value(_gymWorkouts),
        fitnessGoal: drift.Value(_fitnessGoal.key),
        weeklyRateKg: drift.Value(_weeklyRateKg),
        eatingStyle: drift.Value(_eatingStyle.key),
        profileConfigured: const drift.Value(true),
        targetDailyKcal: drift.Value(targets.targetKcal),
        targetDailyProtein: drift.Value(targets.proteinGrams),
        targetDailyCarbs: drift.Value(targets.carbsGrams),
        targetDailyFat: drift.Value(targets.fatGrams),
        dietsJson: drift.Value(jsonEncode(_diets.toList())),
        excludedAllergensJson:
            drift.Value(jsonEncode(_excludedAllergens.toList())),
        excludedIngredientsJson:
            drift.Value(jsonEncode(_excludedIngredients.toList())),
        enabledMealTypesJson:
            drift.Value(jsonEncode(_enabledMealTypes.toList())),
        maxCookMinutesPerDay: drift.Value(_maxCookMinutes),
        weeklyBudgetRon: drift.Value(
          parsedBudget != null && parsedBudget > 0 ? parsedBudget : null,
        ),
        favoriteCuisinesJson:
            drift.Value(jsonEncode(_favoriteCuisines.toList())),
        dislikedCuisinesJson:
            drift.Value(jsonEncode(_dislikedCuisines.toList())),
        favoriteIngredientsJson:
            drift.Value(jsonEncode(_favoriteIngredients.toList())),
        dislikedIngredientsJson:
            drift.Value(jsonEncode(_dislikedIngredients.toList())),
        onboardingCompleted: const drift.Value(true),
      ),
    );

    if (!mounted) return;
    if (widget.isEditing) {
      context.pop();
    } else {
      context.go('/planner');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final isFirst = widget.isEditing ? _step <= 1 : _step == 0;
    final isLast = _step == _totalSteps - 1;
    final progress = widget.isEditing
        ? (_step / (_totalSteps - 1)).clamp(0.0, 1.0)
        : ((_step + 1) / _totalSteps).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        leading: widget.isEditing
            ? IconButton(
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Închide',
                onPressed: () => context.pop(),
              )
            : (!isFirst
                ? IconButton(
                    icon: const Icon(Icons.arrow_back_rounded),
                    tooltip: 'Înapoi',
                    onPressed: () => _goToStep(_step - 1),
                  )
                : null),
        title: Text(
          widget.isEditing
              ? 'Preferințe alimentare'
              : (_step == 0 ? 'MasaMea' : 'Pasul $_step din ${_totalSteps - 1}'),
        ),
        actions: [
          if (!widget.isEditing && _step > 0 && !isLast)
            TextButton(
              onPressed: _finish,
              child: const Text('Sari peste'),
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: Theme.of(context)
                .colorScheme
                .primary
                .withValues(alpha: 0.12),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildWelcomeStep(),
                  _buildBodyProfileStep(),
                  _buildHouseholdStep(),
                  _buildDietStep(),
                  _buildAllergensStep(),
                  _buildMealsAndTimeStep(),
                  _buildBudgetStep(),
                  _buildPreferencesStep(),
                ],
              ),
            ),
            _buildBottomBar(isFirst: isFirst, isLast: isLast),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar({required bool isFirst, required bool isLast}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.25),
          ),
        ),
      ),
      child: Row(
        children: [
          if (!isFirst)
            OutlinedButton(
              onPressed: () => _goToStep(_step - 1),
              child: const Text('Înapoi'),
            ),
          if (!isFirst) const SizedBox(width: 12),
          Expanded(
            child: FilledButton(
              onPressed: _saving
                  ? null
                  : () {
                      if (isLast) {
                        _finish();
                      } else {
                        _goToStep(_step + 1);
                      }
                    },
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      _step == 0
                          ? 'Începe configurarea'
                          : (isLast
                              ? (widget.isEditing
                                  ? 'Salvează preferințele'
                                  : 'Gata! Mergi la Plan')
                              : 'Continuă'),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeStep() {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.restaurant_menu_rounded,
              size: 42,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Planifică mesele săptămânii în 1 minut',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '100% gratuit, fără cont și complet offline. Îți generează meniul săptămânal și lista de cumpărături organizată exact pe raioanele din Lidl.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 28),
          const _FeatureRow(
            icon: Icons.calendar_month_rounded,
            title: 'Plan inteligent fără repetiții',
            subtitle: 'Variază proteinele, reutilizează ingrediente și reduce risipa.',
          ),
          const SizedBox(height: 16),
          const _FeatureRow(
            icon: Icons.shopping_cart_checkout_rounded,
            title: 'Listă pe raioane Lidl',
            subtitle: 'Cantitățile se adună automat și se scade ce ai deja în cămară.',
          ),
          const SizedBox(height: 16),
          const _FeatureRow(
            icon: Icons.menu_book_rounded,
            title: 'Peste 170 de rețete în română',
            subtitle: 'Bucătărie românească și internațională cu ingrediente accesibile.',
          ),
        ],
      ),
    );
  }

  Widget _buildBodyProfileStep() {
    final theme = Theme.of(context);
    final age = int.tryParse(_ageCtrl.text.trim()) ?? 28;
    final height =
        double.tryParse(_heightCtrl.text.trim().replaceAll(',', '.')) ?? 178;
    final weight =
        double.tryParse(_weightCtrl.text.trim().replaceAll(',', '.')) ?? 80;
    final preview = NutritionCalculator.calculate(
      BodyProfileInput(
        sex: _sex,
        age: age,
        heightCm: height,
        weightKg: weight,
        activityLevel: _activityLevel,
        gymWorkoutsPerWeek: _gymWorkouts,
        fitnessGoal: _fitnessGoal,
        weeklyRateKg: _weeklyRateKg,
      ),
    );

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Profilul tău & obiectivul la sală',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Calculăm automat caloriile și proteinele zilnice ca planul să se potrivească obiectivului tău.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 14),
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
          onSelectionChanged: (sel) => setState(() => _sex = sel.first),
        ),
        const SizedBox(height: 12),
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
            const SizedBox(width: 8),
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
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _weightCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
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
        DropdownButtonFormField<ActivityLevel>(
          initialValue: _activityLevel,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Activitate',
            isDense: true,
          ),
          items: ActivityLevel.values
              .map(
                (a) => DropdownMenuItem(
                  value: a,
                  child: Text('${a.label} (${a.subtitle})'),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) setState(() => _activityLevel = v);
          },
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: FitnessGoal.values.map((g) {
            return ChoiceChip(
              label: Text(g.label),
              selected: _fitnessGoal == g,
              onSelected: (_) => setState(() {
                _fitnessGoal = g;
                _weeklyRateKg = g.defaultWeeklyRateKg;
              }),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        Card(
          color: theme.colorScheme.primary.withValues(alpha: 0.09),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Țintă orientativă: ${preview.targetKcal} kcal/zi • P ${preview.proteinGrams}g • C ${preview.carbsGrams}g • G ${preview.fatGrams}g',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHouseholdStep() {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pentru câte persoane gătești?',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Porțiile rețetelor și cantitățile din lista de cumpărături se vor scala automat.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          Center(
            child: Card(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton.filledTonal(
                          iconSize: 30,
                          onPressed: _householdSize > 1
                              ? () {
                                  HapticFeedback.lightImpact();
                                  setState(() => _householdSize--);
                                }
                              : null,
                          icon: const Icon(Icons.remove_rounded),
                        ),
                        const SizedBox(width: 28),
                        Column(
                          children: [
                            Text(
                              '$_householdSize',
                              style: theme.textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            Text(
                              _householdSize == 1 ? 'persoană' : 'persoane',
                              style: theme.textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(width: 28),
                        IconButton.filledTonal(
                          iconSize: 30,
                          onPressed: _householdSize < 10
                              ? () {
                                  HapticFeedback.lightImpact();
                                  setState(() => _householdSize++);
                                }
                              : null,
                          icon: const Icon(Icons.add_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 8,
                      children: [1, 2, 3, 4, 5].map((n) {
                        return ChoiceChip(
                          label: Text('$n'),
                          selected: _householdSize == n,
                          onSelected: (_) => setState(() => _householdSize = n),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildDietStep() {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Ce tip de dietă preferi?',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Poți selecta mai multe opțiuni (de ex. Vegetarian + Fără gluten).',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        ...DietType.values.map((diet) {
          final selected = _diets.contains(diet.key);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              color: selected
                  ? theme.colorScheme.primary.withValues(alpha: 0.1)
                  : null,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: selected
                      ? theme.colorScheme.primary
                      : theme.dividerColor.withValues(alpha: 0.25),
                  width: selected ? 1.8 : 1,
                ),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: selected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.surfaceContainer,
                  foregroundColor: selected
                      ? Colors.white
                      : theme.colorScheme.onSurfaceVariant,
                  child: Icon(diet.icon, size: 20),
                ),
                title: Text(
                  diet.label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(diet.description),
                trailing: Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.circle_outlined,
                  color: selected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline,
                ),
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() {
                    if (diet == DietType.omnivor) {
                      _diets
                        ..clear()
                        ..add(DietType.omnivor.key);
                    } else {
                      _diets.remove(DietType.omnivor.key);
                      if (selected) {
                        _diets.remove(diet.key);
                        if (_diets.isEmpty) _diets.add(DietType.omnivor.key);
                      } else {
                        _diets.add(diet.key);
                      }
                    }
                  });
                },
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildAllergensStep() {
    final theme = Theme.of(context);
    final query = normalizeRo(_excludeSearchCtrl.text);
    final filteredSuggestions = kPopularIngredients
        .where(
          (ing) =>
              query.isNotEmpty &&
              normalizeRo(ing).contains(query) &&
              !_excludedIngredients.contains(ing),
        )
        .take(6)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Alergeni și ingrediente excluse',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Rețetele care conțin aceste ingrediente nu vor apărea în planul generat.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Alergeni frecvenți',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: kCommonAllergens.map((a) {
            final selected = _excludedAllergens.contains(a.key);
            return FilterChip(
              label: Text(a.label),
              selected: selected,
              onSelected: (val) {
                HapticFeedback.selectionClick();
                setState(() {
                  if (val) {
                    _excludedAllergens.add(a.key);
                  } else {
                    _excludedAllergens.remove(a.key);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        Text(
          'Alte ingrediente pe care nu le mănânci',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _excludeSearchCtrl,
          decoration: InputDecoration(
            hintText: 'Ex: coriandru, ciuperci, măsline...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: IconButton(
              icon: const Icon(Icons.add_circle_rounded),
              tooltip: 'Adaugă ingredient exclus',
              onPressed: _addExcludedFromInput,
            ),
          ),
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _addExcludedFromInput(),
        ),
        if (filteredSuggestions.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: filteredSuggestions.map((s) {
              return ActionChip(
                avatar: const Icon(Icons.add_rounded, size: 16),
                label: Text(s),
                onPressed: () {
                  setState(() {
                    _excludedIngredients.add(s);
                    _excludeSearchCtrl.clear();
                  });
                },
              );
            }).toList(),
          ),
        ],
        if (_excludedIngredients.isNotEmpty) ...[
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _excludedIngredients.map((item) {
              return InputChip(
                label: Text(item),
                onDeleted: () =>
                    setState(() => _excludedIngredients.remove(item)),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  void _addExcludedFromInput() {
    final text = _excludeSearchCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _excludedIngredients.add(text);
      _excludeSearchCtrl.clear();
    });
  }

  Widget _buildMealsAndTimeStep() {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Ce mese vrei să planifici?',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Alege mesele zilnice și timpul maxim disponibil pentru gătit.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 18),
        ...MealType.values.map((m) {
          final selected = _enabledMealTypes.contains(m.key);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: CheckboxListTile(
                value: selected,
                secondary: Icon(m.icon, color: theme.colorScheme.primary),
                title: Text(
                  m.label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                onChanged: (val) {
                  setState(() {
                    if (val == true) {
                      _enabledMealTypes.add(m.key);
                    } else if (_enabledMealTypes.length > 1) {
                      _enabledMealTypes.remove(m.key);
                    }
                  });
                },
              ),
            ),
          );
        }),
        const SizedBox(height: 24),
        Text(
          'Timp maxim de gătit pe zi',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: kMaxCookTimeOptions.map((min) {
            final label = min >= 120 ? '60+ min' : '$min min';
            return ChoiceChip(
              label: Text(label),
              selected: _maxCookMinutes == min,
              onSelected: (_) {
                HapticFeedback.selectionClick();
                setState(() => _maxCookMinutes = min);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBudgetStep() {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Buget săptămânal orientativ',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Opțional. Îți arătăm cum stă coșul estimat de la Lidl față de bugetul tău.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _budgetCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Buget săptămânal (opțional)',
            hintText: 'Ex: 300',
            suffixText: 'lei / săpt.',
            prefixIcon: Icon(Icons.savings_outlined),
          ),
          onChanged: (v) {
            setState(() {
              _weeklyBudget = double.tryParse(v.replaceAll(',', '.'));
            });
          },
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [150, 250, 350, 500, 700].map((val) {
            final isSel = _weeklyBudget?.round() == val;
            return ChoiceChip(
              label: Text('$val lei'),
              selected: isSel,
              onSelected: (_) {
                setState(() {
                  _weeklyBudget = val.toDouble();
                  _budgetCtrl.text = '$val';
                });
              },
            );
          }).toList(),
        ),
        if (_budgetCtrl.text.isNotEmpty) ...[
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => setState(() {
                _weeklyBudget = null;
                _budgetCtrl.clear();
              }),
              icon: const Icon(Icons.clear_rounded),
              label: const Text('Fără limită de buget'),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPreferencesStep() {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Gusturi și bucătării',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Apasă o dată pentru preferat, de două ori pentru nepreferat, a treia oară pentru neutru.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Bucătării',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: kAvailableCuisines.map((c) {
            final isFav = _favoriteCuisines.contains(c);
            final isDis = _dislikedCuisines.contains(c);
            return _TriStateChip(
              label: c,
              isLiked: isFav,
              isDisliked: isDis,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() {
                  if (!isFav && !isDis) {
                    _favoriteCuisines.add(c);
                  } else if (isFav) {
                    _favoriteCuisines.remove(c);
                    _dislikedCuisines.add(c);
                  } else {
                    _dislikedCuisines.remove(c);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        Text(
          'Ingrediente populare',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: kPopularIngredients.map((ing) {
            final isFav = _favoriteIngredients.contains(ing);
            final isDis = _dislikedIngredients.contains(ing);
            return _TriStateChip(
              label: ing,
              isLiked: isFav,
              isDisliked: isDis,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() {
                  if (!isFav && !isDis) {
                    _favoriteIngredients.add(ing);
                  } else if (isFav) {
                    _favoriteIngredients.remove(ing);
                    _dislikedIngredients.add(ing);
                  } else {
                    _dislikedIngredients.remove(ing);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: scheme.primary, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13.5,
                  color: scheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TriStateChip extends StatelessWidget {
  const _TriStateChip({
    required this.label,
    required this.isLiked,
    required this.isDisliked,
    required this.onTap,
  });

  final String label;
  final bool isLiked;
  final bool isDisliked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Color? bg;
    Color? border;
    IconData? icon;
    if (isLiked) {
      bg = scheme.primary.withValues(alpha: 0.15);
      border = scheme.primary;
      icon = Icons.favorite_rounded;
    } else if (isDisliked) {
      bg = AppColors.danger.withValues(alpha: 0.12);
      border = AppColors.danger;
      icon = Icons.thumb_down_alt_rounded;
    }
    return ActionChip(
      avatar: icon != null
          ? Icon(icon, size: 16, color: border)
          : null,
      label: Text(label),
      backgroundColor: bg,
      side: border != null ? BorderSide(color: border) : null,
      onPressed: onTap,
    );
  }
}
