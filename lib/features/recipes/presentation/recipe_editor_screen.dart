import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/widgets/recipe_category_visual.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';

class RecipeEditorScreen extends ConsumerStatefulWidget {
  const RecipeEditorScreen({
    super.key,
    this.recipeId,
    this.initialDraft,
  });

  final String? recipeId;
  final RecipeDraft? initialDraft;

  @override
  ConsumerState<RecipeEditorScreen> createState() => _RecipeEditorScreenState();
}

class _RecipeEditorScreenState extends ConsumerState<RecipeEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _prepCtrl = TextEditingController(text: '10');
  final _cookCtrl = TextEditingController(text: '20');
  final _servingsCtrl = TextEditingController(text: '2');
  final _kcalCtrl = TextEditingController(text: '350');
  final _proteinCtrl = TextEditingController(text: '18');
  final _carbsCtrl = TextEditingController(text: '35');
  final _fatCtrl = TextEditingController(text: '12');

  bool _loading = true;
  bool _saving = false;
  String? _imagePath;
  String _imageCategory = 'pan';
  String _difficulty = 'usor';
  String _cuisine = 'Românească';
  String? _sourceUrl;
  final Set<String> _mealTypes = {'pranz'};
  final Set<String> _dietTags = {'omnivor'};
  final List<_IngredientRowModel> _ingredients = [];
  final List<_StepRowModel> _steps = [];

  static const _categories = <(String, String)>[
    ('pan', 'Tigaie'),
    ('breakfast', 'Mic dejun'),
    ('soup', 'Supă / Ciorbă'),
    ('stew', 'Tocăniță'),
    ('pasta', 'Paste'),
    ('rice', 'Orez'),
    ('salad', 'Salată'),
    ('fish', 'Pește'),
    ('baked', 'Cuptor'),
    ('snack', 'Gustare'),
  ];

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    if (widget.initialDraft != null) {
      _applyDraft(widget.initialDraft!);
      setState(() => _loading = false);
      return;
    }

    if (widget.recipeId != null) {
      final db = ref.read(appDatabaseProvider);
      final recipe = await db.getRecipeById(widget.recipeId!);
      final ings = await db.getIngredientsForRecipe(widget.recipeId!);
      if (recipe != null) {
        _applyDraft(
          RecipeDraft(
            id: recipe.id,
            title: recipe.title,
            description: recipe.description,
            imagePath: recipe.imagePath,
            imageCategory: recipe.imageCategory,
            prepMinutes: recipe.prepMinutes,
            cookMinutes: recipe.cookMinutes,
            defaultServings: recipe.defaultServings,
            difficulty: recipe.difficulty,
            cuisine: recipe.cuisine,
            mealTypes: recipe.mealTypes,
            dietTags: recipe.dietTags,
            proteinSource: recipe.proteinSource,
            kcalPerServing: recipe.kcalPerServing,
            proteinPerServing: recipe.proteinPerServing,
            carbsPerServing: recipe.carbsPerServing,
            fatPerServing: recipe.fatPerServing,
            ingredients: ings
                .map(
                  (i) => EditableIngredientInput(
                    name: i.recipeIngredient.displayName,
                    quantity: i.recipeIngredient.quantity,
                    unit: i.recipeIngredient.unit,
                    aisle: i.ingredient.defaultLidlAisle,
                  ),
                )
                .toList(),
            steps: recipe.steps,
            sourceUrl: recipe.sourceUrl,
          ),
        );
      }
    }

    if (_ingredients.isEmpty) {
      _ingredients.add(_IngredientRowModel());
    }
    if (_steps.isEmpty) {
      _steps.add(_StepRowModel());
    }
    if (mounted) setState(() => _loading = false);
  }

  void _applyDraft(RecipeDraft d) {
    _titleCtrl.text = d.title;
    _descCtrl.text = d.description;
    _prepCtrl.text = '${d.prepMinutes}';
    _cookCtrl.text = '${d.cookMinutes}';
    _servingsCtrl.text = '${d.defaultServings}';
    _kcalCtrl.text = '${d.kcalPerServing}';
    _proteinCtrl.text = '${d.proteinPerServing.round()}';
    _carbsCtrl.text = '${d.carbsPerServing.round()}';
    _fatCtrl.text = '${d.fatPerServing.round()}';
    _imagePath = d.imagePath;
    _imageCategory = d.imageCategory;
    _difficulty = d.difficulty;
    _cuisine = kAvailableCuisines.contains(d.cuisine)
        ? d.cuisine
        : 'Internațională';
    _sourceUrl = d.sourceUrl;
    _mealTypes
      ..clear()
      ..addAll(d.mealTypes.isEmpty ? ['pranz'] : d.mealTypes);
    _dietTags
      ..clear()
      ..addAll(d.dietTags.isEmpty ? ['omnivor'] : d.dietTags);
    _ingredients
      ..clear()
      ..addAll(
        d.ingredients.map(
          (i) => _IngredientRowModel(
            name: i.name,
            qty: i.quantity.toString(),
            unit: UnitsCatalog.normalizeUnitKey(i.unit),
            aisle: i.aisle,
          ),
        ),
      );
    _steps
      ..clear()
      ..addAll(
        d.steps.map(
          (s) => _StepRowModel(
            text: s.text,
            timerMinutes: s.timerSeconds != null
                ? (s.timerSeconds! / 60).round().toString()
                : '',
          ),
        ),
      );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _prepCtrl.dispose();
    _cookCtrl.dispose();
    _servingsCtrl.dispose();
    _kcalCtrl.dispose();
    _proteinCtrl.dispose();
    _carbsCtrl.dispose();
    _fatCtrl.dispose();
    for (final i in _ingredients) {
      i.dispose();
    }
    for (final s in _steps) {
      s.dispose();
    }
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pozele din galerie sunt disponibile pe iOS și Android.'),
        ),
      );
      return;
    }
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (file != null && mounted) {
        setState(() => _imagePath = file.path);
      }
    } catch (_) {}
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final parsedIngs = <EditableIngredientInput>[];
    for (final row in _ingredients) {
      final name = row.nameCtrl.text.trim();
      if (name.isEmpty) continue;
      final qty =
          double.tryParse(row.qtyCtrl.text.trim().replaceAll(',', '.')) ?? 1.0;
      parsedIngs.add(
        EditableIngredientInput(
          name: name,
          quantity: qty > 0 ? qty : 1,
          unit: row.unit,
          aisle: row.aisle,
        ),
      );
    }

    final parsedSteps = <RecipeStepModel>[];
    for (final row in _steps) {
      final text = row.textCtrl.text.trim();
      if (text.isEmpty) continue;
      final mins = int.tryParse(row.timerCtrl.text.trim());
      parsedSteps.add(
        RecipeStepModel(
          text: text,
          timerSeconds: mins != null && mins > 0 ? mins * 60 : null,
        ),
      );
    }

    final draft = RecipeDraft(
      id: widget.recipeId ?? widget.initialDraft?.id,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      imagePath: _imagePath,
      imageCategory: _imageCategory,
      prepMinutes: int.tryParse(_prepCtrl.text.trim()) ?? 10,
      cookMinutes: int.tryParse(_cookCtrl.text.trim()) ?? 20,
      defaultServings: int.tryParse(_servingsCtrl.text.trim()) ?? 2,
      difficulty: _difficulty,
      cuisine: _cuisine,
      mealTypes: _mealTypes.toList(),
      dietTags: _dietTags.toList(),
      kcalPerServing: int.tryParse(_kcalCtrl.text.trim()) ?? 350,
      proteinPerServing: double.tryParse(_proteinCtrl.text.trim()) ?? 15,
      carbsPerServing: double.tryParse(_carbsCtrl.text.trim()) ?? 35,
      fatPerServing: double.tryParse(_fatCtrl.text.trim()) ?? 12,
      ingredients: parsedIngs,
      steps: parsedSteps,
      sourceUrl: _sourceUrl,
    );

    final savedId = await ref.read(recipeRepositoryProvider).saveRecipe(draft);
    HapticFeedback.mediumImpact();
    if (!mounted) return;
    if (widget.recipeId != null) {
      context.pop();
    } else {
      context.go('/recipes/$savedId');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isEditing = widget.recipeId != null;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editează rețeta' : 'Rețetă nouă'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'Salvează',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
          children: [
            RecipeImageCard(
              category: _imageCategory,
              imagePath: _imagePath,
              height: 140,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _pickPhoto,
                  icon: const Icon(Icons.photo_library_outlined, size: 18),
                  label: const Text('Alege poză'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _imageCategory,
                    decoration: const InputDecoration(
                      labelText: 'Stil vizual',
                      isDense: true,
                    ),
                    items: _categories
                        .map(
                          (c) => DropdownMenuItem(
                            value: c.$1,
                            child: Text(c.$2),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _imageCategory = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'Titlu rețetă *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Introdu un titlu' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Descriere scurtă (opțional)',
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _prepCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Preg. (min)'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _cookCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Gătit (min)'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _servingsCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Porții'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _cuisine,
                    decoration: const InputDecoration(labelText: 'Bucătărie'),
                    items: kAvailableCuisines
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _cuisine = v);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _difficulty,
                    decoration: const InputDecoration(labelText: 'Dificultate'),
                    items: RecipeDifficulty.values
                        .map(
                          (d) => DropdownMenuItem(
                            value: d.key,
                            child: Text(d.label),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _difficulty = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Tip de masă',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: MealType.values.map((m) {
                final sel = _mealTypes.contains(m.key);
                return FilterChip(
                  label: Text(m.label),
                  selected: sel,
                  onSelected: (v) {
                    setState(() {
                      if (v) {
                        _mealTypes.add(m.key);
                      } else if (_mealTypes.length > 1) {
                        _mealTypes.remove(m.key);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            Text(
              'Tag-uri dietă',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: DietType.values.map((d) {
                final sel = _dietTags.contains(d.key);
                return FilterChip(
                  label: Text(d.label),
                  selected: sel,
                  onSelected: (v) {
                    setState(() {
                      if (v) {
                        _dietTags.add(d.key);
                      } else if (_dietTags.length > 1) {
                        _dietTags.remove(d.key);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'Ingrediente (${_ingredients.length})',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () =>
                      setState(() => _ingredients.add(_IngredientRowModel())),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Adaugă'),
                ),
              ],
            ),
            ...List.generate(_ingredients.length, (i) {
              final row = _ingredients[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: TextFormField(
                                controller: row.nameCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Ingredient',
                                  isDense: true,
                                ),
                                onChanged: (val) {
                                  if (val.trim().length >= 3) {
                                    setState(() {
                                      row.aisle =
                                          LidlAisle.guessFromName(val).key;
                                    });
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 6),
                            IconButton(
                              tooltip: 'Elimină',
                              icon: const Icon(Icons.close_rounded, size: 20),
                              onPressed: _ingredients.length > 1
                                  ? () {
                                      setState(() {
                                        final removed = _ingredients.removeAt(i);
                                        removed.dispose();
                                      });
                                    }
                                  : null,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: row.qtyCtrl,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'Cant.',
                                  isDense: true,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: UnitsCatalog.units.containsKey(row.unit)
                                    ? row.unit
                                    : 'buc',
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Unitate',
                                  isDense: true,
                                ),
                                items: UnitsCatalog.units.values
                                    .map(
                                      (u) => DropdownMenuItem(
                                        value: u.key,
                                        child: Text(u.shortLabel),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null) setState(() => row.unit = v);
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                initialValue: row.aisle,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Raion Lidl',
                                  isDense: true,
                                ),
                                items: LidlAisle.values
                                    .map(
                                      (a) => DropdownMenuItem(
                                        value: a.key,
                                        child: Text(
                                          a.shortLabel,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null) setState(() => row.aisle = v);
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  'Pași de preparare (${_steps.length})',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => setState(() => _steps.add(_StepRowModel())),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Adaugă pas'),
                ),
              ],
            ),
            ...List.generate(_steps.length, (i) {
              final step = _steps[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10, right: 8),
                              child: CircleAvatar(
                                radius: 12,
                                child: Text('${i + 1}', style: const TextStyle(fontSize: 12)),
                              ),
                            ),
                            Expanded(
                              child: TextFormField(
                                controller: step.textCtrl,
                                maxLines: 2,
                                decoration: const InputDecoration(
                                  labelText: 'Descriere pas',
                                  isDense: true,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close_rounded, size: 20),
                              onPressed: _steps.length > 1
                                  ? () {
                                      setState(() {
                                        final removed = _steps.removeAt(i);
                                        removed.dispose();
                                      });
                                    }
                                  : null,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: step.timerCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Cronometru opțional (minute)',
                            prefixIcon: Icon(Icons.timer_outlined, size: 18),
                            isDense: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            Text(
              'Nutriție estimată / porție (opțional)',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _kcalCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'kcal', isDense: true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _proteinCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Prot (g)', isDense: true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _carbsCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Carb (g)', isDense: true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _fatCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Grăs (g)', isDense: true),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: const Icon(Icons.check_rounded),
              label: Text(isEditing ? 'Salvează modificările' : 'Salvează rețeta'),
            ),
          ],
        ),
      ),
    );
  }
}

class _IngredientRowModel {
  _IngredientRowModel({
    String name = '',
    String qty = '100',
    this.unit = 'g',
    this.aisle = 'altele',
  })  : nameCtrl = TextEditingController(text: name),
        qtyCtrl = TextEditingController(text: qty);

  final TextEditingController nameCtrl;
  final TextEditingController qtyCtrl;
  String unit;
  String aisle;

  void dispose() {
    nameCtrl.dispose();
    qtyCtrl.dispose();
  }
}

class _StepRowModel {
  _StepRowModel({String text = '', String timerMinutes = ''})
      : textCtrl = TextEditingController(text: text),
        timerCtrl = TextEditingController(text: timerMinutes);

  final TextEditingController textCtrl;
  final TextEditingController timerCtrl;

  void dispose() {
    textCtrl.dispose();
    timerCtrl.dispose();
  }
}
