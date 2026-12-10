import 'package:flutter/material.dart';

enum BiologicalSex {
  male('male', 'Bărbat', Icons.male_rounded),
  female('female', 'Femeie', Icons.female_rounded);

  const BiologicalSex(this.key, this.label, this.icon);
  final String key;
  final String label;
  final IconData icon;

  static BiologicalSex fromKey(String key) =>
      key == 'female' ? BiologicalSex.female : BiologicalSex.male;
}

enum ActivityLevel {
  sedentary(
    'sedentary',
    'Sedentar',
    'Birou, fără sport regulat',
    1.2,
  ),
  light(
    'light',
    'Ușor activ',
    '1–3 antrenamente / săptămână',
    1.375,
  ),
  moderate(
    'moderate',
    'Moderat activ',
    '3–5 antrenamente / săptămână',
    1.55,
  ),
  veryActive(
    'very_active',
    'Foarte activ',
    '6–7 antrenamente / săptămână',
    1.725,
  ),
  extreme(
    'extreme',
    'Extrem de activ',
    'Muncă fizică grea sau 2 antrenamente/zi',
    1.9,
  );

  const ActivityLevel(this.key, this.label, this.subtitle, this.factor);
  final String key;
  final String label;
  final String subtitle;
  final double factor;

  static ActivityLevel fromKey(String key) {
    for (final lvl in ActivityLevel.values) {
      if (lvl.key == key) return lvl;
    }
    return ActivityLevel.moderate;
  }
}

enum FitnessGoal {
  cut(
    'cut',
    'Slăbit (Cut)',
    'Deficit caloric moderat, proteine ridicate pentru păstrarea masei musculare',
    Icons.trending_down_rounded,
    -0.5,
  ),
  maintain(
    'maintain',
    'Menținere',
    'Păstrarea greutății și recompoziție corporală',
    Icons.balance_rounded,
    0.0,
  ),
  leanBulk(
    'lean_bulk',
    'Masă musculară curată (Lean Bulk)',
    'Surplus controlat (+250–400 kcal) cu minim de grăsime',
    Icons.trending_up_rounded,
    0.25,
  ),
  bulk(
    'bulk',
    'Masă musculară agresivă (Bulk)',
    'Surplus mai mare (+400–600 kcal) pentru creștere rapidă',
    Icons.fitness_center_rounded,
    0.5,
  );

  const FitnessGoal(
    this.key,
    this.label,
    this.description,
    this.icon,
    this.defaultWeeklyRateKg,
  );

  final String key;
  final String label;
  final String description;
  final IconData icon;
  final double defaultWeeklyRateKg;

  static FitnessGoal fromKey(String key) {
    for (final g in FitnessGoal.values) {
      if (g.key == key) return g;
    }
    return FitnessGoal.maintain;
  }

  List<double> get allowedRatesKg {
    switch (this) {
      case FitnessGoal.cut:
        return const [-0.25, -0.5, -0.75];
      case FitnessGoal.maintain:
        return const [0.0];
      case FitnessGoal.leanBulk:
        return const [0.25, 0.35];
      case FitnessGoal.bulk:
        return const [0.4, 0.5];
    }
  }
}

enum EatingStyle {
  omnivorGym(
    'omnivor_gym',
    'Omnivor • Sală / High-Protein',
    'Carne slabă, ouă, pește, lactate proteice, orez/cartofi/paste/ovăz',
  ),
  omnivor(
    'omnivor',
    'Omnivor echilibrat',
    'Toate grupele alimentare, fără restricții',
  ),
  pescatarian(
    'pescatarian',
    'Pescatarian',
    'Pește, fructe de mare, ouă, lactate și vegetale',
  ),
  vegetarian(
    'vegetarian',
    'Vegetarian',
    'Fără carne și pește (cu ouă și lactate proteice)',
  ),
  vegan(
    'vegan',
    'Vegan',
    '100% vegetal',
  );

  const EatingStyle(this.key, this.label, this.description);
  final String key;
  final String label;
  final String description;

  static EatingStyle fromKey(String key) {
    for (final s in EatingStyle.values) {
      if (s.key == key) return s;
    }
    return EatingStyle.omnivorGym;
  }
}

class FoodGroupOption {
  const FoodGroupOption(this.key, this.label, this.icon);
  final String key;
  final String label;
  final IconData icon;
}

const kPreferredFoodGroups = <FoodGroupOption>[
  FoodGroupOption('pui_curcan', 'Carne de pui / curcan', Icons.set_meal_rounded),
  FoodGroupOption('vita', 'Carne de vită', Icons.kebab_dining_rounded),
  FoodGroupOption('porc_slab', 'Porc slab (mușchiuleț / pulpă)', Icons.lunch_dining_rounded),
  FoodGroupOption('peste_fructe_mare', 'Pește și fructe de mare', Icons.phishing_rounded),
  FoodGroupOption('oua', 'Ouă', Icons.egg_rounded),
  FoodGroupOption('lactate_proteice', 'Lactate proteice (iaurt grecesc, brânză de vaci, skyr)', Icons.icecream_outlined),
  FoodGroupOption('carbo_complecsi', 'Orez, paste, cartofi, ovăz', Icons.rice_bowl_rounded),
  FoodGroupOption('gatite_consistente', 'Mâncăruri gătite consistente', Icons.soup_kitchen_rounded),
];

const kDefaultPreferredFoodGroupKeys = <String>[
  'pui_curcan',
  'vita',
  'porc_slab',
  'peste_fructe_mare',
  'oua',
  'lactate_proteice',
  'carbo_complecsi',
  'gatite_consistente',
];

class DislikedCategoryOption {
  const DislikedCategoryOption(this.key, this.label);
  final String key;
  final String label;
}

const kDislikedCategories = <DislikedCategoryOption>[
  DislikedCategoryOption('salate', 'Salate'),
  DislikedCategoryOption('humus', 'Humus'),
  DislikedCategoryOption('tofu', 'Tofu'),
  DislikedCategoryOption('quinoa', 'Quinoa'),
  DislikedCategoryOption('linte_naut', 'Linte / Năut'),
  DislikedCategoryOption('vegan', 'Rețete vegane'),
  DislikedCategoryOption('supe_crema', 'Supe-cremă'),
  DislikedCategoryOption('ciuperci', 'Ciuperci'),
  DislikedCategoryOption('fructe_mare', 'Fructe de mare'),
  DislikedCategoryOption('organe', 'Ficăței / organe'),
];

const kDefaultDislikedCategoryKeys = <String>['salate', 'humus'];
