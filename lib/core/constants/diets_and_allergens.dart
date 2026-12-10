import 'package:flutter/material.dart';

enum DietType {
  omnivor('omnivor', 'Omnivor', 'Fără restricții majore', Icons.restaurant_rounded),
  vegetarian('vegetarian', 'Vegetarian', 'Fără carne și pește', Icons.spa_rounded),
  vegan('vegan', 'Vegan', '100% vegetal', Icons.eco_rounded),
  pescatarian('pescatarian', 'Pescatarian', 'Vegetarian + pește și fructe de mare', Icons.set_meal_rounded),
  faraGluten('fara_gluten', 'Fără gluten', 'Fără grâu, orz, secară', Icons.grain_rounded),
  faraLactoza('fara_lactoza', 'Fără lactoză', 'Fără lactate animale', Icons.no_drinks_rounded),
  lowCarb('low_carb', 'Low-carb', 'Conținut redus de carbohidrați', Icons.bolt_rounded),
  postOrtodox('post_ortodox', 'Post ortodox', 'Fără carne, lactate, ouă, pește', Icons.volunteer_activism_rounded);

  const DietType(this.key, this.label, this.description, this.icon);

  final String key;
  final String label;
  final String description;
  final IconData icon;

  static DietType? fromKey(String key) {
    for (final d in DietType.values) {
      if (d.key == key) return d;
    }
    return null;
  }
}

enum MealType {
  micDejun('mic_dejun', 'Mic dejun', Icons.wb_sunny_outlined, 0),
  pranz('pranz', 'Prânz', Icons.lunch_dining_rounded, 1),
  cina('cina', 'Cină', Icons.nights_stay_outlined, 2),
  gustare('gustare', 'Gustări', Icons.apple_rounded, 3);

  const MealType(this.key, this.label, this.icon, this.sortOrder);

  final String key;
  final String label;
  final IconData icon;
  final int sortOrder;

  static MealType fromKey(String key) {
    for (final m in MealType.values) {
      if (m.key == key) return m;
    }
    return MealType.pranz;
  }
}

enum RecipeDifficulty {
  usor('usor', 'Ușor'),
  mediu('mediu', 'Mediu'),
  dificil('dificil', 'Dificil');

  const RecipeDifficulty(this.key, this.label);

  final String key;
  final String label;

  static RecipeDifficulty fromKey(String key) {
    for (final d in RecipeDifficulty.values) {
      if (d.key == key) return d;
    }
    return RecipeDifficulty.usor;
  }
}

class AllergenOption {
  const AllergenOption(this.key, this.label);
  final String key;
  final String label;
}

const kCommonAllergens = <AllergenOption>[
  AllergenOption('gluten', 'Gluten'),
  AllergenOption('lactate', 'Lactate'),
  AllergenOption('oua', 'Ouă'),
  AllergenOption('peste', 'Pește'),
  AllergenOption('crustacee', 'Crustacee'),
  AllergenOption('arahide', 'Arahide'),
  AllergenOption('nuci', 'Nuci & fructe cu coajă'),
  AllergenOption('soia', 'Soia'),
  AllergenOption('telina', 'Țelină'),
  AllergenOption('mustar', 'Muștar'),
  AllergenOption('susan', 'Susan'),
];

const kAvailableCuisines = <String>[
  'Românească',
  'Italiană',
  'Mediteraneană',
  'Asiatică',
  'Mexicană',
  'Orientul Mijlociu',
  'Franceză',
  'Americană',
  'Internațională',
];

const kPopularIngredients = <String>[
  'Piept de pui',
  'Ouă',
  'Cartofi',
  'Orez basmati',
  'Ciuperci champignon',
  'Avocado',
  'File de somon',
  'Brânză telemea',
  'Spanac proaspăt',
  'Năut conservă',
  'Linte roșie',
  'Broccoli',
  'Dovlecel',
  'Tofu natur',
  'Carne tocată de vită',
  'Paste penne',
  'Ceapă',
  'Usturoi',
  'Coriandru proaspăt',
  'Măsline Kalamata',
];

const kMaxCookTimeOptions = <int>[20, 30, 45, 60, 120];
