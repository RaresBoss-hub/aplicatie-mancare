// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RecipesTable extends Recipes with TableInfo<$RecipesTable, Recipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageCategoryMeta = const VerificationMeta(
    'imageCategory',
  );
  @override
  late final GeneratedColumn<String> imageCategory = GeneratedColumn<String>(
    'image_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pan'),
  );
  static const VerificationMeta _prepMinutesMeta = const VerificationMeta(
    'prepMinutes',
  );
  @override
  late final GeneratedColumn<int> prepMinutes = GeneratedColumn<int>(
    'prep_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _cookMinutesMeta = const VerificationMeta(
    'cookMinutes',
  );
  @override
  late final GeneratedColumn<int> cookMinutes = GeneratedColumn<int>(
    'cook_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _defaultServingsMeta = const VerificationMeta(
    'defaultServings',
  );
  @override
  late final GeneratedColumn<int> defaultServings = GeneratedColumn<int>(
    'default_servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('usor'),
  );
  static const VerificationMeta _cuisineMeta = const VerificationMeta(
    'cuisine',
  );
  @override
  late final GeneratedColumn<String> cuisine = GeneratedColumn<String>(
    'cuisine',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Românească'),
  );
  static const VerificationMeta _mealTypesJsonMeta = const VerificationMeta(
    'mealTypesJson',
  );
  @override
  late final GeneratedColumn<String> mealTypesJson = GeneratedColumn<String>(
    'meal_types_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["pranz"]'),
  );
  static const VerificationMeta _dietTagsJsonMeta = const VerificationMeta(
    'dietTagsJson',
  );
  @override
  late final GeneratedColumn<String> dietTagsJson = GeneratedColumn<String>(
    'diet_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["omnivor"]'),
  );
  static const VerificationMeta _proteinSourceMeta = const VerificationMeta(
    'proteinSource',
  );
  @override
  late final GeneratedColumn<String> proteinSource = GeneratedColumn<String>(
    'protein_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('vegetal'),
  );
  static const VerificationMeta _kcalPerServingMeta = const VerificationMeta(
    'kcalPerServing',
  );
  @override
  late final GeneratedColumn<int> kcalPerServing = GeneratedColumn<int>(
    'kcal_per_serving',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(350),
  );
  static const VerificationMeta _proteinPerServingMeta = const VerificationMeta(
    'proteinPerServing',
  );
  @override
  late final GeneratedColumn<double> proteinPerServing =
      GeneratedColumn<double>(
        'protein_per_serving',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(15.0),
      );
  static const VerificationMeta _carbsPerServingMeta = const VerificationMeta(
    'carbsPerServing',
  );
  @override
  late final GeneratedColumn<double> carbsPerServing = GeneratedColumn<double>(
    'carbs_per_serving',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(35.0),
  );
  static const VerificationMeta _fatPerServingMeta = const VerificationMeta(
    'fatPerServing',
  );
  @override
  late final GeneratedColumn<double> fatPerServing = GeneratedColumn<double>(
    'fat_per_serving',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(12.0),
  );
  static const VerificationMeta _stepsJsonMeta = const VerificationMeta(
    'stepsJson',
  );
  @override
  late final GeneratedColumn<String> stepsJson = GeneratedColumn<String>(
    'steps_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isBlockedMeta = const VerificationMeta(
    'isBlocked',
  );
  @override
  late final GeneratedColumn<bool> isBlocked = GeneratedColumn<bool>(
    'is_blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _timesCookedMeta = const VerificationMeta(
    'timesCooked',
  );
  @override
  late final GeneratedColumn<int> timesCooked = GeneratedColumn<int>(
    'times_cooked',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastCookedAtMeta = const VerificationMeta(
    'lastCookedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCookedAt = GeneratedColumn<DateTime>(
    'last_cooked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _fitnessTagsJsonMeta = const VerificationMeta(
    'fitnessTagsJson',
  );
  @override
  late final GeneratedColumn<String> fitnessTagsJson = GeneratedColumn<String>(
    'fitness_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _foodGroupsJsonMeta = const VerificationMeta(
    'foodGroupsJson',
  );
  @override
  late final GeneratedColumn<String> foodGroupsJson = GeneratedColumn<String>(
    'food_groups_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _seedVersionMeta = const VerificationMeta(
    'seedVersion',
  );
  @override
  late final GeneratedColumn<int> seedVersion = GeneratedColumn<int>(
    'seed_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    imagePath,
    imageCategory,
    prepMinutes,
    cookMinutes,
    defaultServings,
    difficulty,
    cuisine,
    mealTypesJson,
    dietTagsJson,
    proteinSource,
    kcalPerServing,
    proteinPerServing,
    carbsPerServing,
    fatPerServing,
    stepsJson,
    isCustom,
    isFavorite,
    rating,
    isBlocked,
    timesCooked,
    lastCookedAt,
    sourceUrl,
    createdAt,
    fitnessTagsJson,
    foodGroupsJson,
    seedVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Recipe> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('image_category')) {
      context.handle(
        _imageCategoryMeta,
        imageCategory.isAcceptableOrUnknown(
          data['image_category']!,
          _imageCategoryMeta,
        ),
      );
    }
    if (data.containsKey('prep_minutes')) {
      context.handle(
        _prepMinutesMeta,
        prepMinutes.isAcceptableOrUnknown(
          data['prep_minutes']!,
          _prepMinutesMeta,
        ),
      );
    }
    if (data.containsKey('cook_minutes')) {
      context.handle(
        _cookMinutesMeta,
        cookMinutes.isAcceptableOrUnknown(
          data['cook_minutes']!,
          _cookMinutesMeta,
        ),
      );
    }
    if (data.containsKey('default_servings')) {
      context.handle(
        _defaultServingsMeta,
        defaultServings.isAcceptableOrUnknown(
          data['default_servings']!,
          _defaultServingsMeta,
        ),
      );
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('cuisine')) {
      context.handle(
        _cuisineMeta,
        cuisine.isAcceptableOrUnknown(data['cuisine']!, _cuisineMeta),
      );
    }
    if (data.containsKey('meal_types_json')) {
      context.handle(
        _mealTypesJsonMeta,
        mealTypesJson.isAcceptableOrUnknown(
          data['meal_types_json']!,
          _mealTypesJsonMeta,
        ),
      );
    }
    if (data.containsKey('diet_tags_json')) {
      context.handle(
        _dietTagsJsonMeta,
        dietTagsJson.isAcceptableOrUnknown(
          data['diet_tags_json']!,
          _dietTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('protein_source')) {
      context.handle(
        _proteinSourceMeta,
        proteinSource.isAcceptableOrUnknown(
          data['protein_source']!,
          _proteinSourceMeta,
        ),
      );
    }
    if (data.containsKey('kcal_per_serving')) {
      context.handle(
        _kcalPerServingMeta,
        kcalPerServing.isAcceptableOrUnknown(
          data['kcal_per_serving']!,
          _kcalPerServingMeta,
        ),
      );
    }
    if (data.containsKey('protein_per_serving')) {
      context.handle(
        _proteinPerServingMeta,
        proteinPerServing.isAcceptableOrUnknown(
          data['protein_per_serving']!,
          _proteinPerServingMeta,
        ),
      );
    }
    if (data.containsKey('carbs_per_serving')) {
      context.handle(
        _carbsPerServingMeta,
        carbsPerServing.isAcceptableOrUnknown(
          data['carbs_per_serving']!,
          _carbsPerServingMeta,
        ),
      );
    }
    if (data.containsKey('fat_per_serving')) {
      context.handle(
        _fatPerServingMeta,
        fatPerServing.isAcceptableOrUnknown(
          data['fat_per_serving']!,
          _fatPerServingMeta,
        ),
      );
    }
    if (data.containsKey('steps_json')) {
      context.handle(
        _stepsJsonMeta,
        stepsJson.isAcceptableOrUnknown(data['steps_json']!, _stepsJsonMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('is_blocked')) {
      context.handle(
        _isBlockedMeta,
        isBlocked.isAcceptableOrUnknown(data['is_blocked']!, _isBlockedMeta),
      );
    }
    if (data.containsKey('times_cooked')) {
      context.handle(
        _timesCookedMeta,
        timesCooked.isAcceptableOrUnknown(
          data['times_cooked']!,
          _timesCookedMeta,
        ),
      );
    }
    if (data.containsKey('last_cooked_at')) {
      context.handle(
        _lastCookedAtMeta,
        lastCookedAt.isAcceptableOrUnknown(
          data['last_cooked_at']!,
          _lastCookedAtMeta,
        ),
      );
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('fitness_tags_json')) {
      context.handle(
        _fitnessTagsJsonMeta,
        fitnessTagsJson.isAcceptableOrUnknown(
          data['fitness_tags_json']!,
          _fitnessTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('food_groups_json')) {
      context.handle(
        _foodGroupsJsonMeta,
        foodGroupsJson.isAcceptableOrUnknown(
          data['food_groups_json']!,
          _foodGroupsJsonMeta,
        ),
      );
    }
    if (data.containsKey('seed_version')) {
      context.handle(
        _seedVersionMeta,
        seedVersion.isAcceptableOrUnknown(
          data['seed_version']!,
          _seedVersionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recipe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      imageCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_category'],
      )!,
      prepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prep_minutes'],
      )!,
      cookMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cook_minutes'],
      )!,
      defaultServings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_servings'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      )!,
      cuisine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cuisine'],
      )!,
      mealTypesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_types_json'],
      )!,
      dietTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diet_tags_json'],
      )!,
      proteinSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protein_source'],
      )!,
      kcalPerServing: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kcal_per_serving'],
      )!,
      proteinPerServing: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_per_serving'],
      )!,
      carbsPerServing: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_per_serving'],
      )!,
      fatPerServing: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_per_serving'],
      )!,
      stepsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}steps_json'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      isBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocked'],
      )!,
      timesCooked: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}times_cooked'],
      )!,
      lastCookedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_cooked_at'],
      ),
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      fitnessTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fitness_tags_json'],
      )!,
      foodGroupsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_groups_json'],
      )!,
      seedVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seed_version'],
      )!,
    );
  }

  @override
  $RecipesTable createAlias(String alias) {
    return $RecipesTable(attachedDatabase, alias);
  }
}

class Recipe extends DataClass implements Insertable<Recipe> {
  final String id;
  final String title;
  final String description;
  final String? imagePath;
  final String imageCategory;
  final int prepMinutes;
  final int cookMinutes;
  final int defaultServings;
  final String difficulty;
  final String cuisine;
  final String mealTypesJson;
  final String dietTagsJson;
  final String proteinSource;
  final int kcalPerServing;
  final double proteinPerServing;
  final double carbsPerServing;
  final double fatPerServing;
  final String stepsJson;
  final bool isCustom;
  final bool isFavorite;
  final int rating;
  final bool isBlocked;
  final int timesCooked;
  final DateTime? lastCookedAt;
  final String? sourceUrl;
  final DateTime createdAt;
  final String fitnessTagsJson;
  final String foodGroupsJson;
  final int seedVersion;
  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    this.imagePath,
    required this.imageCategory,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.defaultServings,
    required this.difficulty,
    required this.cuisine,
    required this.mealTypesJson,
    required this.dietTagsJson,
    required this.proteinSource,
    required this.kcalPerServing,
    required this.proteinPerServing,
    required this.carbsPerServing,
    required this.fatPerServing,
    required this.stepsJson,
    required this.isCustom,
    required this.isFavorite,
    required this.rating,
    required this.isBlocked,
    required this.timesCooked,
    this.lastCookedAt,
    this.sourceUrl,
    required this.createdAt,
    required this.fitnessTagsJson,
    required this.foodGroupsJson,
    required this.seedVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['image_category'] = Variable<String>(imageCategory);
    map['prep_minutes'] = Variable<int>(prepMinutes);
    map['cook_minutes'] = Variable<int>(cookMinutes);
    map['default_servings'] = Variable<int>(defaultServings);
    map['difficulty'] = Variable<String>(difficulty);
    map['cuisine'] = Variable<String>(cuisine);
    map['meal_types_json'] = Variable<String>(mealTypesJson);
    map['diet_tags_json'] = Variable<String>(dietTagsJson);
    map['protein_source'] = Variable<String>(proteinSource);
    map['kcal_per_serving'] = Variable<int>(kcalPerServing);
    map['protein_per_serving'] = Variable<double>(proteinPerServing);
    map['carbs_per_serving'] = Variable<double>(carbsPerServing);
    map['fat_per_serving'] = Variable<double>(fatPerServing);
    map['steps_json'] = Variable<String>(stepsJson);
    map['is_custom'] = Variable<bool>(isCustom);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['rating'] = Variable<int>(rating);
    map['is_blocked'] = Variable<bool>(isBlocked);
    map['times_cooked'] = Variable<int>(timesCooked);
    if (!nullToAbsent || lastCookedAt != null) {
      map['last_cooked_at'] = Variable<DateTime>(lastCookedAt);
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['fitness_tags_json'] = Variable<String>(fitnessTagsJson);
    map['food_groups_json'] = Variable<String>(foodGroupsJson);
    map['seed_version'] = Variable<int>(seedVersion);
    return map;
  }

  RecipesCompanion toCompanion(bool nullToAbsent) {
    return RecipesCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      imageCategory: Value(imageCategory),
      prepMinutes: Value(prepMinutes),
      cookMinutes: Value(cookMinutes),
      defaultServings: Value(defaultServings),
      difficulty: Value(difficulty),
      cuisine: Value(cuisine),
      mealTypesJson: Value(mealTypesJson),
      dietTagsJson: Value(dietTagsJson),
      proteinSource: Value(proteinSource),
      kcalPerServing: Value(kcalPerServing),
      proteinPerServing: Value(proteinPerServing),
      carbsPerServing: Value(carbsPerServing),
      fatPerServing: Value(fatPerServing),
      stepsJson: Value(stepsJson),
      isCustom: Value(isCustom),
      isFavorite: Value(isFavorite),
      rating: Value(rating),
      isBlocked: Value(isBlocked),
      timesCooked: Value(timesCooked),
      lastCookedAt: lastCookedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCookedAt),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      createdAt: Value(createdAt),
      fitnessTagsJson: Value(fitnessTagsJson),
      foodGroupsJson: Value(foodGroupsJson),
      seedVersion: Value(seedVersion),
    );
  }

  factory Recipe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recipe(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      imageCategory: serializer.fromJson<String>(json['imageCategory']),
      prepMinutes: serializer.fromJson<int>(json['prepMinutes']),
      cookMinutes: serializer.fromJson<int>(json['cookMinutes']),
      defaultServings: serializer.fromJson<int>(json['defaultServings']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      cuisine: serializer.fromJson<String>(json['cuisine']),
      mealTypesJson: serializer.fromJson<String>(json['mealTypesJson']),
      dietTagsJson: serializer.fromJson<String>(json['dietTagsJson']),
      proteinSource: serializer.fromJson<String>(json['proteinSource']),
      kcalPerServing: serializer.fromJson<int>(json['kcalPerServing']),
      proteinPerServing: serializer.fromJson<double>(json['proteinPerServing']),
      carbsPerServing: serializer.fromJson<double>(json['carbsPerServing']),
      fatPerServing: serializer.fromJson<double>(json['fatPerServing']),
      stepsJson: serializer.fromJson<String>(json['stepsJson']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      rating: serializer.fromJson<int>(json['rating']),
      isBlocked: serializer.fromJson<bool>(json['isBlocked']),
      timesCooked: serializer.fromJson<int>(json['timesCooked']),
      lastCookedAt: serializer.fromJson<DateTime?>(json['lastCookedAt']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      fitnessTagsJson: serializer.fromJson<String>(json['fitnessTagsJson']),
      foodGroupsJson: serializer.fromJson<String>(json['foodGroupsJson']),
      seedVersion: serializer.fromJson<int>(json['seedVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'imagePath': serializer.toJson<String?>(imagePath),
      'imageCategory': serializer.toJson<String>(imageCategory),
      'prepMinutes': serializer.toJson<int>(prepMinutes),
      'cookMinutes': serializer.toJson<int>(cookMinutes),
      'defaultServings': serializer.toJson<int>(defaultServings),
      'difficulty': serializer.toJson<String>(difficulty),
      'cuisine': serializer.toJson<String>(cuisine),
      'mealTypesJson': serializer.toJson<String>(mealTypesJson),
      'dietTagsJson': serializer.toJson<String>(dietTagsJson),
      'proteinSource': serializer.toJson<String>(proteinSource),
      'kcalPerServing': serializer.toJson<int>(kcalPerServing),
      'proteinPerServing': serializer.toJson<double>(proteinPerServing),
      'carbsPerServing': serializer.toJson<double>(carbsPerServing),
      'fatPerServing': serializer.toJson<double>(fatPerServing),
      'stepsJson': serializer.toJson<String>(stepsJson),
      'isCustom': serializer.toJson<bool>(isCustom),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'rating': serializer.toJson<int>(rating),
      'isBlocked': serializer.toJson<bool>(isBlocked),
      'timesCooked': serializer.toJson<int>(timesCooked),
      'lastCookedAt': serializer.toJson<DateTime?>(lastCookedAt),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'fitnessTagsJson': serializer.toJson<String>(fitnessTagsJson),
      'foodGroupsJson': serializer.toJson<String>(foodGroupsJson),
      'seedVersion': serializer.toJson<int>(seedVersion),
    };
  }

  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    Value<String?> imagePath = const Value.absent(),
    String? imageCategory,
    int? prepMinutes,
    int? cookMinutes,
    int? defaultServings,
    String? difficulty,
    String? cuisine,
    String? mealTypesJson,
    String? dietTagsJson,
    String? proteinSource,
    int? kcalPerServing,
    double? proteinPerServing,
    double? carbsPerServing,
    double? fatPerServing,
    String? stepsJson,
    bool? isCustom,
    bool? isFavorite,
    int? rating,
    bool? isBlocked,
    int? timesCooked,
    Value<DateTime?> lastCookedAt = const Value.absent(),
    Value<String?> sourceUrl = const Value.absent(),
    DateTime? createdAt,
    String? fitnessTagsJson,
    String? foodGroupsJson,
    int? seedVersion,
  }) => Recipe(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    imageCategory: imageCategory ?? this.imageCategory,
    prepMinutes: prepMinutes ?? this.prepMinutes,
    cookMinutes: cookMinutes ?? this.cookMinutes,
    defaultServings: defaultServings ?? this.defaultServings,
    difficulty: difficulty ?? this.difficulty,
    cuisine: cuisine ?? this.cuisine,
    mealTypesJson: mealTypesJson ?? this.mealTypesJson,
    dietTagsJson: dietTagsJson ?? this.dietTagsJson,
    proteinSource: proteinSource ?? this.proteinSource,
    kcalPerServing: kcalPerServing ?? this.kcalPerServing,
    proteinPerServing: proteinPerServing ?? this.proteinPerServing,
    carbsPerServing: carbsPerServing ?? this.carbsPerServing,
    fatPerServing: fatPerServing ?? this.fatPerServing,
    stepsJson: stepsJson ?? this.stepsJson,
    isCustom: isCustom ?? this.isCustom,
    isFavorite: isFavorite ?? this.isFavorite,
    rating: rating ?? this.rating,
    isBlocked: isBlocked ?? this.isBlocked,
    timesCooked: timesCooked ?? this.timesCooked,
    lastCookedAt: lastCookedAt.present ? lastCookedAt.value : this.lastCookedAt,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    createdAt: createdAt ?? this.createdAt,
    fitnessTagsJson: fitnessTagsJson ?? this.fitnessTagsJson,
    foodGroupsJson: foodGroupsJson ?? this.foodGroupsJson,
    seedVersion: seedVersion ?? this.seedVersion,
  );
  Recipe copyWithCompanion(RecipesCompanion data) {
    return Recipe(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      imageCategory: data.imageCategory.present
          ? data.imageCategory.value
          : this.imageCategory,
      prepMinutes: data.prepMinutes.present
          ? data.prepMinutes.value
          : this.prepMinutes,
      cookMinutes: data.cookMinutes.present
          ? data.cookMinutes.value
          : this.cookMinutes,
      defaultServings: data.defaultServings.present
          ? data.defaultServings.value
          : this.defaultServings,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      cuisine: data.cuisine.present ? data.cuisine.value : this.cuisine,
      mealTypesJson: data.mealTypesJson.present
          ? data.mealTypesJson.value
          : this.mealTypesJson,
      dietTagsJson: data.dietTagsJson.present
          ? data.dietTagsJson.value
          : this.dietTagsJson,
      proteinSource: data.proteinSource.present
          ? data.proteinSource.value
          : this.proteinSource,
      kcalPerServing: data.kcalPerServing.present
          ? data.kcalPerServing.value
          : this.kcalPerServing,
      proteinPerServing: data.proteinPerServing.present
          ? data.proteinPerServing.value
          : this.proteinPerServing,
      carbsPerServing: data.carbsPerServing.present
          ? data.carbsPerServing.value
          : this.carbsPerServing,
      fatPerServing: data.fatPerServing.present
          ? data.fatPerServing.value
          : this.fatPerServing,
      stepsJson: data.stepsJson.present ? data.stepsJson.value : this.stepsJson,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      rating: data.rating.present ? data.rating.value : this.rating,
      isBlocked: data.isBlocked.present ? data.isBlocked.value : this.isBlocked,
      timesCooked: data.timesCooked.present
          ? data.timesCooked.value
          : this.timesCooked,
      lastCookedAt: data.lastCookedAt.present
          ? data.lastCookedAt.value
          : this.lastCookedAt,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      fitnessTagsJson: data.fitnessTagsJson.present
          ? data.fitnessTagsJson.value
          : this.fitnessTagsJson,
      foodGroupsJson: data.foodGroupsJson.present
          ? data.foodGroupsJson.value
          : this.foodGroupsJson,
      seedVersion: data.seedVersion.present
          ? data.seedVersion.value
          : this.seedVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recipe(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath, ')
          ..write('imageCategory: $imageCategory, ')
          ..write('prepMinutes: $prepMinutes, ')
          ..write('cookMinutes: $cookMinutes, ')
          ..write('defaultServings: $defaultServings, ')
          ..write('difficulty: $difficulty, ')
          ..write('cuisine: $cuisine, ')
          ..write('mealTypesJson: $mealTypesJson, ')
          ..write('dietTagsJson: $dietTagsJson, ')
          ..write('proteinSource: $proteinSource, ')
          ..write('kcalPerServing: $kcalPerServing, ')
          ..write('proteinPerServing: $proteinPerServing, ')
          ..write('carbsPerServing: $carbsPerServing, ')
          ..write('fatPerServing: $fatPerServing, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('isCustom: $isCustom, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rating: $rating, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('timesCooked: $timesCooked, ')
          ..write('lastCookedAt: $lastCookedAt, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('fitnessTagsJson: $fitnessTagsJson, ')
          ..write('foodGroupsJson: $foodGroupsJson, ')
          ..write('seedVersion: $seedVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    title,
    description,
    imagePath,
    imageCategory,
    prepMinutes,
    cookMinutes,
    defaultServings,
    difficulty,
    cuisine,
    mealTypesJson,
    dietTagsJson,
    proteinSource,
    kcalPerServing,
    proteinPerServing,
    carbsPerServing,
    fatPerServing,
    stepsJson,
    isCustom,
    isFavorite,
    rating,
    isBlocked,
    timesCooked,
    lastCookedAt,
    sourceUrl,
    createdAt,
    fitnessTagsJson,
    foodGroupsJson,
    seedVersion,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recipe &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.imagePath == this.imagePath &&
          other.imageCategory == this.imageCategory &&
          other.prepMinutes == this.prepMinutes &&
          other.cookMinutes == this.cookMinutes &&
          other.defaultServings == this.defaultServings &&
          other.difficulty == this.difficulty &&
          other.cuisine == this.cuisine &&
          other.mealTypesJson == this.mealTypesJson &&
          other.dietTagsJson == this.dietTagsJson &&
          other.proteinSource == this.proteinSource &&
          other.kcalPerServing == this.kcalPerServing &&
          other.proteinPerServing == this.proteinPerServing &&
          other.carbsPerServing == this.carbsPerServing &&
          other.fatPerServing == this.fatPerServing &&
          other.stepsJson == this.stepsJson &&
          other.isCustom == this.isCustom &&
          other.isFavorite == this.isFavorite &&
          other.rating == this.rating &&
          other.isBlocked == this.isBlocked &&
          other.timesCooked == this.timesCooked &&
          other.lastCookedAt == this.lastCookedAt &&
          other.sourceUrl == this.sourceUrl &&
          other.createdAt == this.createdAt &&
          other.fitnessTagsJson == this.fitnessTagsJson &&
          other.foodGroupsJson == this.foodGroupsJson &&
          other.seedVersion == this.seedVersion);
}

class RecipesCompanion extends UpdateCompanion<Recipe> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String?> imagePath;
  final Value<String> imageCategory;
  final Value<int> prepMinutes;
  final Value<int> cookMinutes;
  final Value<int> defaultServings;
  final Value<String> difficulty;
  final Value<String> cuisine;
  final Value<String> mealTypesJson;
  final Value<String> dietTagsJson;
  final Value<String> proteinSource;
  final Value<int> kcalPerServing;
  final Value<double> proteinPerServing;
  final Value<double> carbsPerServing;
  final Value<double> fatPerServing;
  final Value<String> stepsJson;
  final Value<bool> isCustom;
  final Value<bool> isFavorite;
  final Value<int> rating;
  final Value<bool> isBlocked;
  final Value<int> timesCooked;
  final Value<DateTime?> lastCookedAt;
  final Value<String?> sourceUrl;
  final Value<DateTime> createdAt;
  final Value<String> fitnessTagsJson;
  final Value<String> foodGroupsJson;
  final Value<int> seedVersion;
  final Value<int> rowid;
  const RecipesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.imageCategory = const Value.absent(),
    this.prepMinutes = const Value.absent(),
    this.cookMinutes = const Value.absent(),
    this.defaultServings = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.cuisine = const Value.absent(),
    this.mealTypesJson = const Value.absent(),
    this.dietTagsJson = const Value.absent(),
    this.proteinSource = const Value.absent(),
    this.kcalPerServing = const Value.absent(),
    this.proteinPerServing = const Value.absent(),
    this.carbsPerServing = const Value.absent(),
    this.fatPerServing = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rating = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.timesCooked = const Value.absent(),
    this.lastCookedAt = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.fitnessTagsJson = const Value.absent(),
    this.foodGroupsJson = const Value.absent(),
    this.seedVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipesCompanion.insert({
    required String id,
    required String title,
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.imageCategory = const Value.absent(),
    this.prepMinutes = const Value.absent(),
    this.cookMinutes = const Value.absent(),
    this.defaultServings = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.cuisine = const Value.absent(),
    this.mealTypesJson = const Value.absent(),
    this.dietTagsJson = const Value.absent(),
    this.proteinSource = const Value.absent(),
    this.kcalPerServing = const Value.absent(),
    this.proteinPerServing = const Value.absent(),
    this.carbsPerServing = const Value.absent(),
    this.fatPerServing = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rating = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.timesCooked = const Value.absent(),
    this.lastCookedAt = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.fitnessTagsJson = const Value.absent(),
    this.foodGroupsJson = const Value.absent(),
    this.seedVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title);
  static Insertable<Recipe> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? imagePath,
    Expression<String>? imageCategory,
    Expression<int>? prepMinutes,
    Expression<int>? cookMinutes,
    Expression<int>? defaultServings,
    Expression<String>? difficulty,
    Expression<String>? cuisine,
    Expression<String>? mealTypesJson,
    Expression<String>? dietTagsJson,
    Expression<String>? proteinSource,
    Expression<int>? kcalPerServing,
    Expression<double>? proteinPerServing,
    Expression<double>? carbsPerServing,
    Expression<double>? fatPerServing,
    Expression<String>? stepsJson,
    Expression<bool>? isCustom,
    Expression<bool>? isFavorite,
    Expression<int>? rating,
    Expression<bool>? isBlocked,
    Expression<int>? timesCooked,
    Expression<DateTime>? lastCookedAt,
    Expression<String>? sourceUrl,
    Expression<DateTime>? createdAt,
    Expression<String>? fitnessTagsJson,
    Expression<String>? foodGroupsJson,
    Expression<int>? seedVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (imagePath != null) 'image_path': imagePath,
      if (imageCategory != null) 'image_category': imageCategory,
      if (prepMinutes != null) 'prep_minutes': prepMinutes,
      if (cookMinutes != null) 'cook_minutes': cookMinutes,
      if (defaultServings != null) 'default_servings': defaultServings,
      if (difficulty != null) 'difficulty': difficulty,
      if (cuisine != null) 'cuisine': cuisine,
      if (mealTypesJson != null) 'meal_types_json': mealTypesJson,
      if (dietTagsJson != null) 'diet_tags_json': dietTagsJson,
      if (proteinSource != null) 'protein_source': proteinSource,
      if (kcalPerServing != null) 'kcal_per_serving': kcalPerServing,
      if (proteinPerServing != null) 'protein_per_serving': proteinPerServing,
      if (carbsPerServing != null) 'carbs_per_serving': carbsPerServing,
      if (fatPerServing != null) 'fat_per_serving': fatPerServing,
      if (stepsJson != null) 'steps_json': stepsJson,
      if (isCustom != null) 'is_custom': isCustom,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (rating != null) 'rating': rating,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (timesCooked != null) 'times_cooked': timesCooked,
      if (lastCookedAt != null) 'last_cooked_at': lastCookedAt,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (fitnessTagsJson != null) 'fitness_tags_json': fitnessTagsJson,
      if (foodGroupsJson != null) 'food_groups_json': foodGroupsJson,
      if (seedVersion != null) 'seed_version': seedVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String?>? imagePath,
    Value<String>? imageCategory,
    Value<int>? prepMinutes,
    Value<int>? cookMinutes,
    Value<int>? defaultServings,
    Value<String>? difficulty,
    Value<String>? cuisine,
    Value<String>? mealTypesJson,
    Value<String>? dietTagsJson,
    Value<String>? proteinSource,
    Value<int>? kcalPerServing,
    Value<double>? proteinPerServing,
    Value<double>? carbsPerServing,
    Value<double>? fatPerServing,
    Value<String>? stepsJson,
    Value<bool>? isCustom,
    Value<bool>? isFavorite,
    Value<int>? rating,
    Value<bool>? isBlocked,
    Value<int>? timesCooked,
    Value<DateTime?>? lastCookedAt,
    Value<String?>? sourceUrl,
    Value<DateTime>? createdAt,
    Value<String>? fitnessTagsJson,
    Value<String>? foodGroupsJson,
    Value<int>? seedVersion,
    Value<int>? rowid,
  }) {
    return RecipesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      imageCategory: imageCategory ?? this.imageCategory,
      prepMinutes: prepMinutes ?? this.prepMinutes,
      cookMinutes: cookMinutes ?? this.cookMinutes,
      defaultServings: defaultServings ?? this.defaultServings,
      difficulty: difficulty ?? this.difficulty,
      cuisine: cuisine ?? this.cuisine,
      mealTypesJson: mealTypesJson ?? this.mealTypesJson,
      dietTagsJson: dietTagsJson ?? this.dietTagsJson,
      proteinSource: proteinSource ?? this.proteinSource,
      kcalPerServing: kcalPerServing ?? this.kcalPerServing,
      proteinPerServing: proteinPerServing ?? this.proteinPerServing,
      carbsPerServing: carbsPerServing ?? this.carbsPerServing,
      fatPerServing: fatPerServing ?? this.fatPerServing,
      stepsJson: stepsJson ?? this.stepsJson,
      isCustom: isCustom ?? this.isCustom,
      isFavorite: isFavorite ?? this.isFavorite,
      rating: rating ?? this.rating,
      isBlocked: isBlocked ?? this.isBlocked,
      timesCooked: timesCooked ?? this.timesCooked,
      lastCookedAt: lastCookedAt ?? this.lastCookedAt,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      createdAt: createdAt ?? this.createdAt,
      fitnessTagsJson: fitnessTagsJson ?? this.fitnessTagsJson,
      foodGroupsJson: foodGroupsJson ?? this.foodGroupsJson,
      seedVersion: seedVersion ?? this.seedVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (imageCategory.present) {
      map['image_category'] = Variable<String>(imageCategory.value);
    }
    if (prepMinutes.present) {
      map['prep_minutes'] = Variable<int>(prepMinutes.value);
    }
    if (cookMinutes.present) {
      map['cook_minutes'] = Variable<int>(cookMinutes.value);
    }
    if (defaultServings.present) {
      map['default_servings'] = Variable<int>(defaultServings.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (cuisine.present) {
      map['cuisine'] = Variable<String>(cuisine.value);
    }
    if (mealTypesJson.present) {
      map['meal_types_json'] = Variable<String>(mealTypesJson.value);
    }
    if (dietTagsJson.present) {
      map['diet_tags_json'] = Variable<String>(dietTagsJson.value);
    }
    if (proteinSource.present) {
      map['protein_source'] = Variable<String>(proteinSource.value);
    }
    if (kcalPerServing.present) {
      map['kcal_per_serving'] = Variable<int>(kcalPerServing.value);
    }
    if (proteinPerServing.present) {
      map['protein_per_serving'] = Variable<double>(proteinPerServing.value);
    }
    if (carbsPerServing.present) {
      map['carbs_per_serving'] = Variable<double>(carbsPerServing.value);
    }
    if (fatPerServing.present) {
      map['fat_per_serving'] = Variable<double>(fatPerServing.value);
    }
    if (stepsJson.present) {
      map['steps_json'] = Variable<String>(stepsJson.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (isBlocked.present) {
      map['is_blocked'] = Variable<bool>(isBlocked.value);
    }
    if (timesCooked.present) {
      map['times_cooked'] = Variable<int>(timesCooked.value);
    }
    if (lastCookedAt.present) {
      map['last_cooked_at'] = Variable<DateTime>(lastCookedAt.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (fitnessTagsJson.present) {
      map['fitness_tags_json'] = Variable<String>(fitnessTagsJson.value);
    }
    if (foodGroupsJson.present) {
      map['food_groups_json'] = Variable<String>(foodGroupsJson.value);
    }
    if (seedVersion.present) {
      map['seed_version'] = Variable<int>(seedVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath, ')
          ..write('imageCategory: $imageCategory, ')
          ..write('prepMinutes: $prepMinutes, ')
          ..write('cookMinutes: $cookMinutes, ')
          ..write('defaultServings: $defaultServings, ')
          ..write('difficulty: $difficulty, ')
          ..write('cuisine: $cuisine, ')
          ..write('mealTypesJson: $mealTypesJson, ')
          ..write('dietTagsJson: $dietTagsJson, ')
          ..write('proteinSource: $proteinSource, ')
          ..write('kcalPerServing: $kcalPerServing, ')
          ..write('proteinPerServing: $proteinPerServing, ')
          ..write('carbsPerServing: $carbsPerServing, ')
          ..write('fatPerServing: $fatPerServing, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('isCustom: $isCustom, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rating: $rating, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('timesCooked: $timesCooked, ')
          ..write('lastCookedAt: $lastCookedAt, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('fitnessTagsJson: $fitnessTagsJson, ')
          ..write('foodGroupsJson: $foodGroupsJson, ')
          ..write('seedVersion: $seedVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IngredientsTable extends Ingredients
    with TableInfo<$IngredientsTable, Ingredient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _canonicalNameMeta = const VerificationMeta(
    'canonicalName',
  );
  @override
  late final GeneratedColumn<String> canonicalName = GeneratedColumn<String>(
    'canonical_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _defaultLidlAisleMeta = const VerificationMeta(
    'defaultLidlAisle',
  );
  @override
  late final GeneratedColumn<String> defaultLidlAisle = GeneratedColumn<String>(
    'default_lidl_aisle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('altele'),
  );
  static const VerificationMeta _defaultUnitMeta = const VerificationMeta(
    'defaultUnit',
  );
  @override
  late final GeneratedColumn<String> defaultUnit = GeneratedColumn<String>(
    'default_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('g'),
  );
  static const VerificationMeta _allergenTagsJsonMeta = const VerificationMeta(
    'allergenTagsJson',
  );
  @override
  late final GeneratedColumn<String> allergenTagsJson = GeneratedColumn<String>(
    'allergen_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _estimatedPriceMeta = const VerificationMeta(
    'estimatedPrice',
  );
  @override
  late final GeneratedColumn<double> estimatedPrice = GeneratedColumn<double>(
    'estimated_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceReferenceQtyMeta = const VerificationMeta(
    'priceReferenceQty',
  );
  @override
  late final GeneratedColumn<double> priceReferenceQty =
      GeneratedColumn<double>(
        'price_reference_qty',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _priceReferenceUnitMeta =
      const VerificationMeta('priceReferenceUnit');
  @override
  late final GeneratedColumn<String> priceReferenceUnit =
      GeneratedColumn<String>(
        'price_reference_unit',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isUserPriceMeta = const VerificationMeta(
    'isUserPrice',
  );
  @override
  late final GeneratedColumn<bool> isUserPrice = GeneratedColumn<bool>(
    'is_user_price',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_user_price" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    canonicalName,
    normalizedName,
    defaultLidlAisle,
    defaultUnit,
    allergenTagsJson,
    estimatedPrice,
    priceReferenceQty,
    priceReferenceUnit,
    isUserPrice,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ingredient> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('canonical_name')) {
      context.handle(
        _canonicalNameMeta,
        canonicalName.isAcceptableOrUnknown(
          data['canonical_name']!,
          _canonicalNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_canonicalNameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('default_lidl_aisle')) {
      context.handle(
        _defaultLidlAisleMeta,
        defaultLidlAisle.isAcceptableOrUnknown(
          data['default_lidl_aisle']!,
          _defaultLidlAisleMeta,
        ),
      );
    }
    if (data.containsKey('default_unit')) {
      context.handle(
        _defaultUnitMeta,
        defaultUnit.isAcceptableOrUnknown(
          data['default_unit']!,
          _defaultUnitMeta,
        ),
      );
    }
    if (data.containsKey('allergen_tags_json')) {
      context.handle(
        _allergenTagsJsonMeta,
        allergenTagsJson.isAcceptableOrUnknown(
          data['allergen_tags_json']!,
          _allergenTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('estimated_price')) {
      context.handle(
        _estimatedPriceMeta,
        estimatedPrice.isAcceptableOrUnknown(
          data['estimated_price']!,
          _estimatedPriceMeta,
        ),
      );
    }
    if (data.containsKey('price_reference_qty')) {
      context.handle(
        _priceReferenceQtyMeta,
        priceReferenceQty.isAcceptableOrUnknown(
          data['price_reference_qty']!,
          _priceReferenceQtyMeta,
        ),
      );
    }
    if (data.containsKey('price_reference_unit')) {
      context.handle(
        _priceReferenceUnitMeta,
        priceReferenceUnit.isAcceptableOrUnknown(
          data['price_reference_unit']!,
          _priceReferenceUnitMeta,
        ),
      );
    }
    if (data.containsKey('is_user_price')) {
      context.handle(
        _isUserPriceMeta,
        isUserPrice.isAcceptableOrUnknown(
          data['is_user_price']!,
          _isUserPriceMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ingredient map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ingredient(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      canonicalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_name'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      defaultLidlAisle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_lidl_aisle'],
      )!,
      defaultUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_unit'],
      )!,
      allergenTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergen_tags_json'],
      )!,
      estimatedPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_price'],
      ),
      priceReferenceQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_reference_qty'],
      ),
      priceReferenceUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_reference_unit'],
      ),
      isUserPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_user_price'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $IngredientsTable createAlias(String alias) {
    return $IngredientsTable(attachedDatabase, alias);
  }
}

class Ingredient extends DataClass implements Insertable<Ingredient> {
  final String id;
  final String canonicalName;
  final String normalizedName;
  final String defaultLidlAisle;
  final String defaultUnit;
  final String allergenTagsJson;
  final double? estimatedPrice;
  final double? priceReferenceQty;
  final String? priceReferenceUnit;
  final bool isUserPrice;
  final DateTime updatedAt;
  const Ingredient({
    required this.id,
    required this.canonicalName,
    required this.normalizedName,
    required this.defaultLidlAisle,
    required this.defaultUnit,
    required this.allergenTagsJson,
    this.estimatedPrice,
    this.priceReferenceQty,
    this.priceReferenceUnit,
    required this.isUserPrice,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['canonical_name'] = Variable<String>(canonicalName);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['default_lidl_aisle'] = Variable<String>(defaultLidlAisle);
    map['default_unit'] = Variable<String>(defaultUnit);
    map['allergen_tags_json'] = Variable<String>(allergenTagsJson);
    if (!nullToAbsent || estimatedPrice != null) {
      map['estimated_price'] = Variable<double>(estimatedPrice);
    }
    if (!nullToAbsent || priceReferenceQty != null) {
      map['price_reference_qty'] = Variable<double>(priceReferenceQty);
    }
    if (!nullToAbsent || priceReferenceUnit != null) {
      map['price_reference_unit'] = Variable<String>(priceReferenceUnit);
    }
    map['is_user_price'] = Variable<bool>(isUserPrice);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  IngredientsCompanion toCompanion(bool nullToAbsent) {
    return IngredientsCompanion(
      id: Value(id),
      canonicalName: Value(canonicalName),
      normalizedName: Value(normalizedName),
      defaultLidlAisle: Value(defaultLidlAisle),
      defaultUnit: Value(defaultUnit),
      allergenTagsJson: Value(allergenTagsJson),
      estimatedPrice: estimatedPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedPrice),
      priceReferenceQty: priceReferenceQty == null && nullToAbsent
          ? const Value.absent()
          : Value(priceReferenceQty),
      priceReferenceUnit: priceReferenceUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(priceReferenceUnit),
      isUserPrice: Value(isUserPrice),
      updatedAt: Value(updatedAt),
    );
  }

  factory Ingredient.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ingredient(
      id: serializer.fromJson<String>(json['id']),
      canonicalName: serializer.fromJson<String>(json['canonicalName']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      defaultLidlAisle: serializer.fromJson<String>(json['defaultLidlAisle']),
      defaultUnit: serializer.fromJson<String>(json['defaultUnit']),
      allergenTagsJson: serializer.fromJson<String>(json['allergenTagsJson']),
      estimatedPrice: serializer.fromJson<double?>(json['estimatedPrice']),
      priceReferenceQty: serializer.fromJson<double?>(
        json['priceReferenceQty'],
      ),
      priceReferenceUnit: serializer.fromJson<String?>(
        json['priceReferenceUnit'],
      ),
      isUserPrice: serializer.fromJson<bool>(json['isUserPrice']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'canonicalName': serializer.toJson<String>(canonicalName),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'defaultLidlAisle': serializer.toJson<String>(defaultLidlAisle),
      'defaultUnit': serializer.toJson<String>(defaultUnit),
      'allergenTagsJson': serializer.toJson<String>(allergenTagsJson),
      'estimatedPrice': serializer.toJson<double?>(estimatedPrice),
      'priceReferenceQty': serializer.toJson<double?>(priceReferenceQty),
      'priceReferenceUnit': serializer.toJson<String?>(priceReferenceUnit),
      'isUserPrice': serializer.toJson<bool>(isUserPrice),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Ingredient copyWith({
    String? id,
    String? canonicalName,
    String? normalizedName,
    String? defaultLidlAisle,
    String? defaultUnit,
    String? allergenTagsJson,
    Value<double?> estimatedPrice = const Value.absent(),
    Value<double?> priceReferenceQty = const Value.absent(),
    Value<String?> priceReferenceUnit = const Value.absent(),
    bool? isUserPrice,
    DateTime? updatedAt,
  }) => Ingredient(
    id: id ?? this.id,
    canonicalName: canonicalName ?? this.canonicalName,
    normalizedName: normalizedName ?? this.normalizedName,
    defaultLidlAisle: defaultLidlAisle ?? this.defaultLidlAisle,
    defaultUnit: defaultUnit ?? this.defaultUnit,
    allergenTagsJson: allergenTagsJson ?? this.allergenTagsJson,
    estimatedPrice: estimatedPrice.present
        ? estimatedPrice.value
        : this.estimatedPrice,
    priceReferenceQty: priceReferenceQty.present
        ? priceReferenceQty.value
        : this.priceReferenceQty,
    priceReferenceUnit: priceReferenceUnit.present
        ? priceReferenceUnit.value
        : this.priceReferenceUnit,
    isUserPrice: isUserPrice ?? this.isUserPrice,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Ingredient copyWithCompanion(IngredientsCompanion data) {
    return Ingredient(
      id: data.id.present ? data.id.value : this.id,
      canonicalName: data.canonicalName.present
          ? data.canonicalName.value
          : this.canonicalName,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      defaultLidlAisle: data.defaultLidlAisle.present
          ? data.defaultLidlAisle.value
          : this.defaultLidlAisle,
      defaultUnit: data.defaultUnit.present
          ? data.defaultUnit.value
          : this.defaultUnit,
      allergenTagsJson: data.allergenTagsJson.present
          ? data.allergenTagsJson.value
          : this.allergenTagsJson,
      estimatedPrice: data.estimatedPrice.present
          ? data.estimatedPrice.value
          : this.estimatedPrice,
      priceReferenceQty: data.priceReferenceQty.present
          ? data.priceReferenceQty.value
          : this.priceReferenceQty,
      priceReferenceUnit: data.priceReferenceUnit.present
          ? data.priceReferenceUnit.value
          : this.priceReferenceUnit,
      isUserPrice: data.isUserPrice.present
          ? data.isUserPrice.value
          : this.isUserPrice,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ingredient(')
          ..write('id: $id, ')
          ..write('canonicalName: $canonicalName, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('defaultLidlAisle: $defaultLidlAisle, ')
          ..write('defaultUnit: $defaultUnit, ')
          ..write('allergenTagsJson: $allergenTagsJson, ')
          ..write('estimatedPrice: $estimatedPrice, ')
          ..write('priceReferenceQty: $priceReferenceQty, ')
          ..write('priceReferenceUnit: $priceReferenceUnit, ')
          ..write('isUserPrice: $isUserPrice, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    canonicalName,
    normalizedName,
    defaultLidlAisle,
    defaultUnit,
    allergenTagsJson,
    estimatedPrice,
    priceReferenceQty,
    priceReferenceUnit,
    isUserPrice,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ingredient &&
          other.id == this.id &&
          other.canonicalName == this.canonicalName &&
          other.normalizedName == this.normalizedName &&
          other.defaultLidlAisle == this.defaultLidlAisle &&
          other.defaultUnit == this.defaultUnit &&
          other.allergenTagsJson == this.allergenTagsJson &&
          other.estimatedPrice == this.estimatedPrice &&
          other.priceReferenceQty == this.priceReferenceQty &&
          other.priceReferenceUnit == this.priceReferenceUnit &&
          other.isUserPrice == this.isUserPrice &&
          other.updatedAt == this.updatedAt);
}

class IngredientsCompanion extends UpdateCompanion<Ingredient> {
  final Value<String> id;
  final Value<String> canonicalName;
  final Value<String> normalizedName;
  final Value<String> defaultLidlAisle;
  final Value<String> defaultUnit;
  final Value<String> allergenTagsJson;
  final Value<double?> estimatedPrice;
  final Value<double?> priceReferenceQty;
  final Value<String?> priceReferenceUnit;
  final Value<bool> isUserPrice;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const IngredientsCompanion({
    this.id = const Value.absent(),
    this.canonicalName = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.defaultLidlAisle = const Value.absent(),
    this.defaultUnit = const Value.absent(),
    this.allergenTagsJson = const Value.absent(),
    this.estimatedPrice = const Value.absent(),
    this.priceReferenceQty = const Value.absent(),
    this.priceReferenceUnit = const Value.absent(),
    this.isUserPrice = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IngredientsCompanion.insert({
    required String id,
    required String canonicalName,
    required String normalizedName,
    this.defaultLidlAisle = const Value.absent(),
    this.defaultUnit = const Value.absent(),
    this.allergenTagsJson = const Value.absent(),
    this.estimatedPrice = const Value.absent(),
    this.priceReferenceQty = const Value.absent(),
    this.priceReferenceUnit = const Value.absent(),
    this.isUserPrice = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       canonicalName = Value(canonicalName),
       normalizedName = Value(normalizedName);
  static Insertable<Ingredient> custom({
    Expression<String>? id,
    Expression<String>? canonicalName,
    Expression<String>? normalizedName,
    Expression<String>? defaultLidlAisle,
    Expression<String>? defaultUnit,
    Expression<String>? allergenTagsJson,
    Expression<double>? estimatedPrice,
    Expression<double>? priceReferenceQty,
    Expression<String>? priceReferenceUnit,
    Expression<bool>? isUserPrice,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (canonicalName != null) 'canonical_name': canonicalName,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (defaultLidlAisle != null) 'default_lidl_aisle': defaultLidlAisle,
      if (defaultUnit != null) 'default_unit': defaultUnit,
      if (allergenTagsJson != null) 'allergen_tags_json': allergenTagsJson,
      if (estimatedPrice != null) 'estimated_price': estimatedPrice,
      if (priceReferenceQty != null) 'price_reference_qty': priceReferenceQty,
      if (priceReferenceUnit != null)
        'price_reference_unit': priceReferenceUnit,
      if (isUserPrice != null) 'is_user_price': isUserPrice,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IngredientsCompanion copyWith({
    Value<String>? id,
    Value<String>? canonicalName,
    Value<String>? normalizedName,
    Value<String>? defaultLidlAisle,
    Value<String>? defaultUnit,
    Value<String>? allergenTagsJson,
    Value<double?>? estimatedPrice,
    Value<double?>? priceReferenceQty,
    Value<String?>? priceReferenceUnit,
    Value<bool>? isUserPrice,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return IngredientsCompanion(
      id: id ?? this.id,
      canonicalName: canonicalName ?? this.canonicalName,
      normalizedName: normalizedName ?? this.normalizedName,
      defaultLidlAisle: defaultLidlAisle ?? this.defaultLidlAisle,
      defaultUnit: defaultUnit ?? this.defaultUnit,
      allergenTagsJson: allergenTagsJson ?? this.allergenTagsJson,
      estimatedPrice: estimatedPrice ?? this.estimatedPrice,
      priceReferenceQty: priceReferenceQty ?? this.priceReferenceQty,
      priceReferenceUnit: priceReferenceUnit ?? this.priceReferenceUnit,
      isUserPrice: isUserPrice ?? this.isUserPrice,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (canonicalName.present) {
      map['canonical_name'] = Variable<String>(canonicalName.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (defaultLidlAisle.present) {
      map['default_lidl_aisle'] = Variable<String>(defaultLidlAisle.value);
    }
    if (defaultUnit.present) {
      map['default_unit'] = Variable<String>(defaultUnit.value);
    }
    if (allergenTagsJson.present) {
      map['allergen_tags_json'] = Variable<String>(allergenTagsJson.value);
    }
    if (estimatedPrice.present) {
      map['estimated_price'] = Variable<double>(estimatedPrice.value);
    }
    if (priceReferenceQty.present) {
      map['price_reference_qty'] = Variable<double>(priceReferenceQty.value);
    }
    if (priceReferenceUnit.present) {
      map['price_reference_unit'] = Variable<String>(priceReferenceUnit.value);
    }
    if (isUserPrice.present) {
      map['is_user_price'] = Variable<bool>(isUserPrice.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientsCompanion(')
          ..write('id: $id, ')
          ..write('canonicalName: $canonicalName, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('defaultLidlAisle: $defaultLidlAisle, ')
          ..write('defaultUnit: $defaultUnit, ')
          ..write('allergenTagsJson: $allergenTagsJson, ')
          ..write('estimatedPrice: $estimatedPrice, ')
          ..write('priceReferenceQty: $priceReferenceQty, ')
          ..write('priceReferenceUnit: $priceReferenceUnit, ')
          ..write('isUserPrice: $isUserPrice, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeIngredientsTable extends RecipeIngredients
    with TableInfo<$RecipeIngredientsTable, RecipeIngredient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeIngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ingredientIdMeta = const VerificationMeta(
    'ingredientId',
  );
  @override
  late final GeneratedColumn<String> ingredientId = GeneratedColumn<String>(
    'ingredient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ingredients (id)',
    ),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isOptionalMeta = const VerificationMeta(
    'isOptional',
  );
  @override
  late final GeneratedColumn<bool> isOptional = GeneratedColumn<bool>(
    'is_optional',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_optional" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    ingredientId,
    displayName,
    quantity,
    unit,
    notes,
    isOptional,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeIngredient> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('ingredient_id')) {
      context.handle(
        _ingredientIdMeta,
        ingredientId.isAcceptableOrUnknown(
          data['ingredient_id']!,
          _ingredientIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ingredientIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_optional')) {
      context.handle(
        _isOptionalMeta,
        isOptional.isAcceptableOrUnknown(data['is_optional']!, _isOptionalMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeIngredient map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeIngredient(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      ingredientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredient_id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isOptional: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_optional'],
      )!,
    );
  }

  @override
  $RecipeIngredientsTable createAlias(String alias) {
    return $RecipeIngredientsTable(attachedDatabase, alias);
  }
}

class RecipeIngredient extends DataClass
    implements Insertable<RecipeIngredient> {
  final int id;
  final String recipeId;
  final String ingredientId;
  final String displayName;
  final double quantity;
  final String unit;
  final String? notes;
  final bool isOptional;
  const RecipeIngredient({
    required this.id,
    required this.recipeId,
    required this.ingredientId,
    required this.displayName,
    required this.quantity,
    required this.unit,
    this.notes,
    required this.isOptional,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['ingredient_id'] = Variable<String>(ingredientId);
    map['display_name'] = Variable<String>(displayName);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_optional'] = Variable<bool>(isOptional);
    return map;
  }

  RecipeIngredientsCompanion toCompanion(bool nullToAbsent) {
    return RecipeIngredientsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      ingredientId: Value(ingredientId),
      displayName: Value(displayName),
      quantity: Value(quantity),
      unit: Value(unit),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isOptional: Value(isOptional),
    );
  }

  factory RecipeIngredient.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeIngredient(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      ingredientId: serializer.fromJson<String>(json['ingredientId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      notes: serializer.fromJson<String?>(json['notes']),
      isOptional: serializer.fromJson<bool>(json['isOptional']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'ingredientId': serializer.toJson<String>(ingredientId),
      'displayName': serializer.toJson<String>(displayName),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'notes': serializer.toJson<String?>(notes),
      'isOptional': serializer.toJson<bool>(isOptional),
    };
  }

  RecipeIngredient copyWith({
    int? id,
    String? recipeId,
    String? ingredientId,
    String? displayName,
    double? quantity,
    String? unit,
    Value<String?> notes = const Value.absent(),
    bool? isOptional,
  }) => RecipeIngredient(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    ingredientId: ingredientId ?? this.ingredientId,
    displayName: displayName ?? this.displayName,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    notes: notes.present ? notes.value : this.notes,
    isOptional: isOptional ?? this.isOptional,
  );
  RecipeIngredient copyWithCompanion(RecipeIngredientsCompanion data) {
    return RecipeIngredient(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      ingredientId: data.ingredientId.present
          ? data.ingredientId.value
          : this.ingredientId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      notes: data.notes.present ? data.notes.value : this.notes,
      isOptional: data.isOptional.present
          ? data.isOptional.value
          : this.isOptional,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeIngredient(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('displayName: $displayName, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('notes: $notes, ')
          ..write('isOptional: $isOptional')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    recipeId,
    ingredientId,
    displayName,
    quantity,
    unit,
    notes,
    isOptional,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeIngredient &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.ingredientId == this.ingredientId &&
          other.displayName == this.displayName &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.notes == this.notes &&
          other.isOptional == this.isOptional);
}

class RecipeIngredientsCompanion extends UpdateCompanion<RecipeIngredient> {
  final Value<int> id;
  final Value<String> recipeId;
  final Value<String> ingredientId;
  final Value<String> displayName;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<String?> notes;
  final Value<bool> isOptional;
  const RecipeIngredientsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.ingredientId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.notes = const Value.absent(),
    this.isOptional = const Value.absent(),
  });
  RecipeIngredientsCompanion.insert({
    this.id = const Value.absent(),
    required String recipeId,
    required String ingredientId,
    required String displayName,
    required double quantity,
    required String unit,
    this.notes = const Value.absent(),
    this.isOptional = const Value.absent(),
  }) : recipeId = Value(recipeId),
       ingredientId = Value(ingredientId),
       displayName = Value(displayName),
       quantity = Value(quantity),
       unit = Value(unit);
  static Insertable<RecipeIngredient> custom({
    Expression<int>? id,
    Expression<String>? recipeId,
    Expression<String>? ingredientId,
    Expression<String>? displayName,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<String>? notes,
    Expression<bool>? isOptional,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (ingredientId != null) 'ingredient_id': ingredientId,
      if (displayName != null) 'display_name': displayName,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (notes != null) 'notes': notes,
      if (isOptional != null) 'is_optional': isOptional,
    });
  }

  RecipeIngredientsCompanion copyWith({
    Value<int>? id,
    Value<String>? recipeId,
    Value<String>? ingredientId,
    Value<String>? displayName,
    Value<double>? quantity,
    Value<String>? unit,
    Value<String?>? notes,
    Value<bool>? isOptional,
  }) {
    return RecipeIngredientsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      ingredientId: ingredientId ?? this.ingredientId,
      displayName: displayName ?? this.displayName,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      notes: notes ?? this.notes,
      isOptional: isOptional ?? this.isOptional,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (ingredientId.present) {
      map['ingredient_id'] = Variable<String>(ingredientId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isOptional.present) {
      map['is_optional'] = Variable<bool>(isOptional.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeIngredientsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('displayName: $displayName, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('notes: $notes, ')
          ..write('isOptional: $isOptional')
          ..write(')'))
        .toString();
  }
}

class $MealPlansTable extends MealPlans
    with TableInfo<$MealPlansTable, MealPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weekStartDateMeta = const VerificationMeta(
    'weekStartDate',
  );
  @override
  late final GeneratedColumn<DateTime> weekStartDate =
      GeneratedColumn<DateTime>(
        'week_start_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, weekStartDate, notes, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('week_start_date')) {
      context.handle(
        _weekStartDateMeta,
        weekStartDate.isAcceptableOrUnknown(
          data['week_start_date']!,
          _weekStartDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weekStartDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      weekStartDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}week_start_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MealPlansTable createAlias(String alias) {
    return $MealPlansTable(attachedDatabase, alias);
  }
}

class MealPlan extends DataClass implements Insertable<MealPlan> {
  final String id;
  final DateTime weekStartDate;
  final String? notes;
  final DateTime createdAt;
  const MealPlan({
    required this.id,
    required this.weekStartDate,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['week_start_date'] = Variable<DateTime>(weekStartDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MealPlansCompanion toCompanion(bool nullToAbsent) {
    return MealPlansCompanion(
      id: Value(id),
      weekStartDate: Value(weekStartDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory MealPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPlan(
      id: serializer.fromJson<String>(json['id']),
      weekStartDate: serializer.fromJson<DateTime>(json['weekStartDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'weekStartDate': serializer.toJson<DateTime>(weekStartDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MealPlan copyWith({
    String? id,
    DateTime? weekStartDate,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => MealPlan(
    id: id ?? this.id,
    weekStartDate: weekStartDate ?? this.weekStartDate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  MealPlan copyWithCompanion(MealPlansCompanion data) {
    return MealPlan(
      id: data.id.present ? data.id.value : this.id,
      weekStartDate: data.weekStartDate.present
          ? data.weekStartDate.value
          : this.weekStartDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPlan(')
          ..write('id: $id, ')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, weekStartDate, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPlan &&
          other.id == this.id &&
          other.weekStartDate == this.weekStartDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class MealPlansCompanion extends UpdateCompanion<MealPlan> {
  final Value<String> id;
  final Value<DateTime> weekStartDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MealPlansCompanion({
    this.id = const Value.absent(),
    this.weekStartDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPlansCompanion.insert({
    required String id,
    required DateTime weekStartDate,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       weekStartDate = Value(weekStartDate);
  static Insertable<MealPlan> custom({
    Expression<String>? id,
    Expression<DateTime>? weekStartDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weekStartDate != null) 'week_start_date': weekStartDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPlansCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? weekStartDate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return MealPlansCompanion(
      id: id ?? this.id,
      weekStartDate: weekStartDate ?? this.weekStartDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (weekStartDate.present) {
      map['week_start_date'] = Variable<DateTime>(weekStartDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPlansCompanion(')
          ..write('id: $id, ')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlannedMealsTable extends PlannedMeals
    with TableInfo<$PlannedMealsTable, PlannedMeal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannedMealsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealPlanIdMeta = const VerificationMeta(
    'mealPlanId',
  );
  @override
  late final GeneratedColumn<String> mealPlanId = GeneratedColumn<String>(
    'meal_plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_plans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTypeMeta = const VerificationMeta(
    'mealType',
  );
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
    'meal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _customTitleMeta = const VerificationMeta(
    'customTitle',
  );
  @override
  late final GeneratedColumn<String> customTitle = GeneratedColumn<String>(
    'custom_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _isLockedMeta = const VerificationMeta(
    'isLocked',
  );
  @override
  late final GeneratedColumn<bool> isLocked = GeneratedColumn<bool>(
    'is_locked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_locked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isCookedMeta = const VerificationMeta(
    'isCooked',
  );
  @override
  late final GeneratedColumn<bool> isCooked = GeneratedColumn<bool>(
    'is_cooked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cooked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isLeftoverMeta = const VerificationMeta(
    'isLeftover',
  );
  @override
  late final GeneratedColumn<bool> isLeftover = GeneratedColumn<bool>(
    'is_leftover',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_leftover" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sourcePlannedMealIdMeta =
      const VerificationMeta('sourcePlannedMealId');
  @override
  late final GeneratedColumn<String> sourcePlannedMealId =
      GeneratedColumn<String>(
        'source_planned_meal_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _servingsScaleMeta = const VerificationMeta(
    'servingsScale',
  );
  @override
  late final GeneratedColumn<double> servingsScale = GeneratedColumn<double>(
    'servings_scale',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mealPlanId,
    date,
    mealType,
    recipeId,
    customTitle,
    servings,
    isLocked,
    isCooked,
    isLeftover,
    sourcePlannedMealId,
    sortOrder,
    servingsScale,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planned_meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannedMeal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_plan_id')) {
      context.handle(
        _mealPlanIdMeta,
        mealPlanId.isAcceptableOrUnknown(
          data['meal_plan_id']!,
          _mealPlanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mealPlanIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('custom_title')) {
      context.handle(
        _customTitleMeta,
        customTitle.isAcceptableOrUnknown(
          data['custom_title']!,
          _customTitleMeta,
        ),
      );
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('is_locked')) {
      context.handle(
        _isLockedMeta,
        isLocked.isAcceptableOrUnknown(data['is_locked']!, _isLockedMeta),
      );
    }
    if (data.containsKey('is_cooked')) {
      context.handle(
        _isCookedMeta,
        isCooked.isAcceptableOrUnknown(data['is_cooked']!, _isCookedMeta),
      );
    }
    if (data.containsKey('is_leftover')) {
      context.handle(
        _isLeftoverMeta,
        isLeftover.isAcceptableOrUnknown(data['is_leftover']!, _isLeftoverMeta),
      );
    }
    if (data.containsKey('source_planned_meal_id')) {
      context.handle(
        _sourcePlannedMealIdMeta,
        sourcePlannedMealId.isAcceptableOrUnknown(
          data['source_planned_meal_id']!,
          _sourcePlannedMealIdMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('servings_scale')) {
      context.handle(
        _servingsScaleMeta,
        servingsScale.isAcceptableOrUnknown(
          data['servings_scale']!,
          _servingsScaleMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlannedMeal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannedMeal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_plan_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      ),
      customTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_title'],
      ),
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      isLocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_locked'],
      )!,
      isCooked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cooked'],
      )!,
      isLeftover: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_leftover'],
      )!,
      sourcePlannedMealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_planned_meal_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      servingsScale: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}servings_scale'],
      )!,
    );
  }

  @override
  $PlannedMealsTable createAlias(String alias) {
    return $PlannedMealsTable(attachedDatabase, alias);
  }
}

class PlannedMeal extends DataClass implements Insertable<PlannedMeal> {
  final String id;
  final String mealPlanId;
  final DateTime date;
  final String mealType;
  final String? recipeId;
  final String? customTitle;
  final int servings;
  final bool isLocked;
  final bool isCooked;
  final bool isLeftover;
  final String? sourcePlannedMealId;
  final int sortOrder;
  final double servingsScale;
  const PlannedMeal({
    required this.id,
    required this.mealPlanId,
    required this.date,
    required this.mealType,
    this.recipeId,
    this.customTitle,
    required this.servings,
    required this.isLocked,
    required this.isCooked,
    required this.isLeftover,
    this.sourcePlannedMealId,
    required this.sortOrder,
    required this.servingsScale,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_plan_id'] = Variable<String>(mealPlanId);
    map['date'] = Variable<DateTime>(date);
    map['meal_type'] = Variable<String>(mealType);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<String>(recipeId);
    }
    if (!nullToAbsent || customTitle != null) {
      map['custom_title'] = Variable<String>(customTitle);
    }
    map['servings'] = Variable<int>(servings);
    map['is_locked'] = Variable<bool>(isLocked);
    map['is_cooked'] = Variable<bool>(isCooked);
    map['is_leftover'] = Variable<bool>(isLeftover);
    if (!nullToAbsent || sourcePlannedMealId != null) {
      map['source_planned_meal_id'] = Variable<String>(sourcePlannedMealId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['servings_scale'] = Variable<double>(servingsScale);
    return map;
  }

  PlannedMealsCompanion toCompanion(bool nullToAbsent) {
    return PlannedMealsCompanion(
      id: Value(id),
      mealPlanId: Value(mealPlanId),
      date: Value(date),
      mealType: Value(mealType),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      customTitle: customTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(customTitle),
      servings: Value(servings),
      isLocked: Value(isLocked),
      isCooked: Value(isCooked),
      isLeftover: Value(isLeftover),
      sourcePlannedMealId: sourcePlannedMealId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourcePlannedMealId),
      sortOrder: Value(sortOrder),
      servingsScale: Value(servingsScale),
    );
  }

  factory PlannedMeal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannedMeal(
      id: serializer.fromJson<String>(json['id']),
      mealPlanId: serializer.fromJson<String>(json['mealPlanId']),
      date: serializer.fromJson<DateTime>(json['date']),
      mealType: serializer.fromJson<String>(json['mealType']),
      recipeId: serializer.fromJson<String?>(json['recipeId']),
      customTitle: serializer.fromJson<String?>(json['customTitle']),
      servings: serializer.fromJson<int>(json['servings']),
      isLocked: serializer.fromJson<bool>(json['isLocked']),
      isCooked: serializer.fromJson<bool>(json['isCooked']),
      isLeftover: serializer.fromJson<bool>(json['isLeftover']),
      sourcePlannedMealId: serializer.fromJson<String?>(
        json['sourcePlannedMealId'],
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      servingsScale: serializer.fromJson<double>(json['servingsScale']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealPlanId': serializer.toJson<String>(mealPlanId),
      'date': serializer.toJson<DateTime>(date),
      'mealType': serializer.toJson<String>(mealType),
      'recipeId': serializer.toJson<String?>(recipeId),
      'customTitle': serializer.toJson<String?>(customTitle),
      'servings': serializer.toJson<int>(servings),
      'isLocked': serializer.toJson<bool>(isLocked),
      'isCooked': serializer.toJson<bool>(isCooked),
      'isLeftover': serializer.toJson<bool>(isLeftover),
      'sourcePlannedMealId': serializer.toJson<String?>(sourcePlannedMealId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'servingsScale': serializer.toJson<double>(servingsScale),
    };
  }

  PlannedMeal copyWith({
    String? id,
    String? mealPlanId,
    DateTime? date,
    String? mealType,
    Value<String?> recipeId = const Value.absent(),
    Value<String?> customTitle = const Value.absent(),
    int? servings,
    bool? isLocked,
    bool? isCooked,
    bool? isLeftover,
    Value<String?> sourcePlannedMealId = const Value.absent(),
    int? sortOrder,
    double? servingsScale,
  }) => PlannedMeal(
    id: id ?? this.id,
    mealPlanId: mealPlanId ?? this.mealPlanId,
    date: date ?? this.date,
    mealType: mealType ?? this.mealType,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    customTitle: customTitle.present ? customTitle.value : this.customTitle,
    servings: servings ?? this.servings,
    isLocked: isLocked ?? this.isLocked,
    isCooked: isCooked ?? this.isCooked,
    isLeftover: isLeftover ?? this.isLeftover,
    sourcePlannedMealId: sourcePlannedMealId.present
        ? sourcePlannedMealId.value
        : this.sourcePlannedMealId,
    sortOrder: sortOrder ?? this.sortOrder,
    servingsScale: servingsScale ?? this.servingsScale,
  );
  PlannedMeal copyWithCompanion(PlannedMealsCompanion data) {
    return PlannedMeal(
      id: data.id.present ? data.id.value : this.id,
      mealPlanId: data.mealPlanId.present
          ? data.mealPlanId.value
          : this.mealPlanId,
      date: data.date.present ? data.date.value : this.date,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      customTitle: data.customTitle.present
          ? data.customTitle.value
          : this.customTitle,
      servings: data.servings.present ? data.servings.value : this.servings,
      isLocked: data.isLocked.present ? data.isLocked.value : this.isLocked,
      isCooked: data.isCooked.present ? data.isCooked.value : this.isCooked,
      isLeftover: data.isLeftover.present
          ? data.isLeftover.value
          : this.isLeftover,
      sourcePlannedMealId: data.sourcePlannedMealId.present
          ? data.sourcePlannedMealId.value
          : this.sourcePlannedMealId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      servingsScale: data.servingsScale.present
          ? data.servingsScale.value
          : this.servingsScale,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMeal(')
          ..write('id: $id, ')
          ..write('mealPlanId: $mealPlanId, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('recipeId: $recipeId, ')
          ..write('customTitle: $customTitle, ')
          ..write('servings: $servings, ')
          ..write('isLocked: $isLocked, ')
          ..write('isCooked: $isCooked, ')
          ..write('isLeftover: $isLeftover, ')
          ..write('sourcePlannedMealId: $sourcePlannedMealId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('servingsScale: $servingsScale')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mealPlanId,
    date,
    mealType,
    recipeId,
    customTitle,
    servings,
    isLocked,
    isCooked,
    isLeftover,
    sourcePlannedMealId,
    sortOrder,
    servingsScale,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannedMeal &&
          other.id == this.id &&
          other.mealPlanId == this.mealPlanId &&
          other.date == this.date &&
          other.mealType == this.mealType &&
          other.recipeId == this.recipeId &&
          other.customTitle == this.customTitle &&
          other.servings == this.servings &&
          other.isLocked == this.isLocked &&
          other.isCooked == this.isCooked &&
          other.isLeftover == this.isLeftover &&
          other.sourcePlannedMealId == this.sourcePlannedMealId &&
          other.sortOrder == this.sortOrder &&
          other.servingsScale == this.servingsScale);
}

class PlannedMealsCompanion extends UpdateCompanion<PlannedMeal> {
  final Value<String> id;
  final Value<String> mealPlanId;
  final Value<DateTime> date;
  final Value<String> mealType;
  final Value<String?> recipeId;
  final Value<String?> customTitle;
  final Value<int> servings;
  final Value<bool> isLocked;
  final Value<bool> isCooked;
  final Value<bool> isLeftover;
  final Value<String?> sourcePlannedMealId;
  final Value<int> sortOrder;
  final Value<double> servingsScale;
  final Value<int> rowid;
  const PlannedMealsCompanion({
    this.id = const Value.absent(),
    this.mealPlanId = const Value.absent(),
    this.date = const Value.absent(),
    this.mealType = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.customTitle = const Value.absent(),
    this.servings = const Value.absent(),
    this.isLocked = const Value.absent(),
    this.isCooked = const Value.absent(),
    this.isLeftover = const Value.absent(),
    this.sourcePlannedMealId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.servingsScale = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlannedMealsCompanion.insert({
    required String id,
    required String mealPlanId,
    required DateTime date,
    required String mealType,
    this.recipeId = const Value.absent(),
    this.customTitle = const Value.absent(),
    this.servings = const Value.absent(),
    this.isLocked = const Value.absent(),
    this.isCooked = const Value.absent(),
    this.isLeftover = const Value.absent(),
    this.sourcePlannedMealId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.servingsScale = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mealPlanId = Value(mealPlanId),
       date = Value(date),
       mealType = Value(mealType);
  static Insertable<PlannedMeal> custom({
    Expression<String>? id,
    Expression<String>? mealPlanId,
    Expression<DateTime>? date,
    Expression<String>? mealType,
    Expression<String>? recipeId,
    Expression<String>? customTitle,
    Expression<int>? servings,
    Expression<bool>? isLocked,
    Expression<bool>? isCooked,
    Expression<bool>? isLeftover,
    Expression<String>? sourcePlannedMealId,
    Expression<int>? sortOrder,
    Expression<double>? servingsScale,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealPlanId != null) 'meal_plan_id': mealPlanId,
      if (date != null) 'date': date,
      if (mealType != null) 'meal_type': mealType,
      if (recipeId != null) 'recipe_id': recipeId,
      if (customTitle != null) 'custom_title': customTitle,
      if (servings != null) 'servings': servings,
      if (isLocked != null) 'is_locked': isLocked,
      if (isCooked != null) 'is_cooked': isCooked,
      if (isLeftover != null) 'is_leftover': isLeftover,
      if (sourcePlannedMealId != null)
        'source_planned_meal_id': sourcePlannedMealId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (servingsScale != null) 'servings_scale': servingsScale,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlannedMealsCompanion copyWith({
    Value<String>? id,
    Value<String>? mealPlanId,
    Value<DateTime>? date,
    Value<String>? mealType,
    Value<String?>? recipeId,
    Value<String?>? customTitle,
    Value<int>? servings,
    Value<bool>? isLocked,
    Value<bool>? isCooked,
    Value<bool>? isLeftover,
    Value<String?>? sourcePlannedMealId,
    Value<int>? sortOrder,
    Value<double>? servingsScale,
    Value<int>? rowid,
  }) {
    return PlannedMealsCompanion(
      id: id ?? this.id,
      mealPlanId: mealPlanId ?? this.mealPlanId,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      recipeId: recipeId ?? this.recipeId,
      customTitle: customTitle ?? this.customTitle,
      servings: servings ?? this.servings,
      isLocked: isLocked ?? this.isLocked,
      isCooked: isCooked ?? this.isCooked,
      isLeftover: isLeftover ?? this.isLeftover,
      sourcePlannedMealId: sourcePlannedMealId ?? this.sourcePlannedMealId,
      sortOrder: sortOrder ?? this.sortOrder,
      servingsScale: servingsScale ?? this.servingsScale,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealPlanId.present) {
      map['meal_plan_id'] = Variable<String>(mealPlanId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (customTitle.present) {
      map['custom_title'] = Variable<String>(customTitle.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (isLocked.present) {
      map['is_locked'] = Variable<bool>(isLocked.value);
    }
    if (isCooked.present) {
      map['is_cooked'] = Variable<bool>(isCooked.value);
    }
    if (isLeftover.present) {
      map['is_leftover'] = Variable<bool>(isLeftover.value);
    }
    if (sourcePlannedMealId.present) {
      map['source_planned_meal_id'] = Variable<String>(
        sourcePlannedMealId.value,
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (servingsScale.present) {
      map['servings_scale'] = Variable<double>(servingsScale.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealsCompanion(')
          ..write('id: $id, ')
          ..write('mealPlanId: $mealPlanId, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('recipeId: $recipeId, ')
          ..write('customTitle: $customTitle, ')
          ..write('servings: $servings, ')
          ..write('isLocked: $isLocked, ')
          ..write('isCooked: $isCooked, ')
          ..write('isLeftover: $isLeftover, ')
          ..write('sourcePlannedMealId: $sourcePlannedMealId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('servingsScale: $servingsScale, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShoppingItemsTable extends ShoppingItems
    with TableInfo<$ShoppingItemsTable, ShoppingItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoppingItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealPlanIdMeta = const VerificationMeta(
    'mealPlanId',
  );
  @override
  late final GeneratedColumn<String> mealPlanId = GeneratedColumn<String>(
    'meal_plan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_plans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ingredientIdMeta = const VerificationMeta(
    'ingredientId',
  );
  @override
  late final GeneratedColumn<String> ingredientId = GeneratedColumn<String>(
    'ingredient_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ingredients (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lidlAisleMeta = const VerificationMeta(
    'lidlAisle',
  );
  @override
  late final GeneratedColumn<String> lidlAisle = GeneratedColumn<String>(
    'lidl_aisle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('altele'),
  );
  static const VerificationMeta _isCheckedMeta = const VerificationMeta(
    'isChecked',
  );
  @override
  late final GeneratedColumn<bool> isChecked = GeneratedColumn<bool>(
    'is_checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _estimatedPriceMeta = const VerificationMeta(
    'estimatedPrice',
  );
  @override
  late final GeneratedColumn<double> estimatedPrice = GeneratedColumn<double>(
    'estimated_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isManualMeta = const VerificationMeta(
    'isManual',
  );
  @override
  late final GeneratedColumn<bool> isManual = GeneratedColumn<bool>(
    'is_manual',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_manual" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _forDateMeta = const VerificationMeta(
    'forDate',
  );
  @override
  late final GeneratedColumn<DateTime> forDate = GeneratedColumn<DateTime>(
    'for_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedToPantryMeta = const VerificationMeta(
    'addedToPantry',
  );
  @override
  late final GeneratedColumn<bool> addedToPantry = GeneratedColumn<bool>(
    'added_to_pantry',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("added_to_pantry" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _neededQuantityMeta = const VerificationMeta(
    'neededQuantity',
  );
  @override
  late final GeneratedColumn<double> neededQuantity = GeneratedColumn<double>(
    'needed_quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _neededUnitMeta = const VerificationMeta(
    'neededUnit',
  );
  @override
  late final GeneratedColumn<String> neededUnit = GeneratedColumn<String>(
    'needed_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packDescriptionMeta = const VerificationMeta(
    'packDescription',
  );
  @override
  late final GeneratedColumn<String> packDescription = GeneratedColumn<String>(
    'pack_description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPantryStapleMeta = const VerificationMeta(
    'isPantryStaple',
  );
  @override
  late final GeneratedColumn<bool> isPantryStaple = GeneratedColumn<bool>(
    'is_pantry_staple',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_pantry_staple" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _haveAtHomeMeta = const VerificationMeta(
    'haveAtHome',
  );
  @override
  late final GeneratedColumn<bool> haveAtHome = GeneratedColumn<bool>(
    'have_at_home',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("have_at_home" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPriceConfirmedMeta = const VerificationMeta(
    'isPriceConfirmed',
  );
  @override
  late final GeneratedColumn<bool> isPriceConfirmed = GeneratedColumn<bool>(
    'is_price_confirmed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_price_confirmed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mealPlanId,
    ingredientId,
    name,
    quantity,
    unit,
    lidlAisle,
    isChecked,
    estimatedPrice,
    isManual,
    forDate,
    addedToPantry,
    neededQuantity,
    neededUnit,
    packDescription,
    isPantryStaple,
    haveAtHome,
    isPriceConfirmed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shopping_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShoppingItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_plan_id')) {
      context.handle(
        _mealPlanIdMeta,
        mealPlanId.isAcceptableOrUnknown(
          data['meal_plan_id']!,
          _mealPlanIdMeta,
        ),
      );
    }
    if (data.containsKey('ingredient_id')) {
      context.handle(
        _ingredientIdMeta,
        ingredientId.isAcceptableOrUnknown(
          data['ingredient_id']!,
          _ingredientIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('lidl_aisle')) {
      context.handle(
        _lidlAisleMeta,
        lidlAisle.isAcceptableOrUnknown(data['lidl_aisle']!, _lidlAisleMeta),
      );
    }
    if (data.containsKey('is_checked')) {
      context.handle(
        _isCheckedMeta,
        isChecked.isAcceptableOrUnknown(data['is_checked']!, _isCheckedMeta),
      );
    }
    if (data.containsKey('estimated_price')) {
      context.handle(
        _estimatedPriceMeta,
        estimatedPrice.isAcceptableOrUnknown(
          data['estimated_price']!,
          _estimatedPriceMeta,
        ),
      );
    }
    if (data.containsKey('is_manual')) {
      context.handle(
        _isManualMeta,
        isManual.isAcceptableOrUnknown(data['is_manual']!, _isManualMeta),
      );
    }
    if (data.containsKey('for_date')) {
      context.handle(
        _forDateMeta,
        forDate.isAcceptableOrUnknown(data['for_date']!, _forDateMeta),
      );
    }
    if (data.containsKey('added_to_pantry')) {
      context.handle(
        _addedToPantryMeta,
        addedToPantry.isAcceptableOrUnknown(
          data['added_to_pantry']!,
          _addedToPantryMeta,
        ),
      );
    }
    if (data.containsKey('needed_quantity')) {
      context.handle(
        _neededQuantityMeta,
        neededQuantity.isAcceptableOrUnknown(
          data['needed_quantity']!,
          _neededQuantityMeta,
        ),
      );
    }
    if (data.containsKey('needed_unit')) {
      context.handle(
        _neededUnitMeta,
        neededUnit.isAcceptableOrUnknown(data['needed_unit']!, _neededUnitMeta),
      );
    }
    if (data.containsKey('pack_description')) {
      context.handle(
        _packDescriptionMeta,
        packDescription.isAcceptableOrUnknown(
          data['pack_description']!,
          _packDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_pantry_staple')) {
      context.handle(
        _isPantryStapleMeta,
        isPantryStaple.isAcceptableOrUnknown(
          data['is_pantry_staple']!,
          _isPantryStapleMeta,
        ),
      );
    }
    if (data.containsKey('have_at_home')) {
      context.handle(
        _haveAtHomeMeta,
        haveAtHome.isAcceptableOrUnknown(
          data['have_at_home']!,
          _haveAtHomeMeta,
        ),
      );
    }
    if (data.containsKey('is_price_confirmed')) {
      context.handle(
        _isPriceConfirmedMeta,
        isPriceConfirmed.isAcceptableOrUnknown(
          data['is_price_confirmed']!,
          _isPriceConfirmedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShoppingItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoppingItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_plan_id'],
      ),
      ingredientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredient_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      lidlAisle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lidl_aisle'],
      )!,
      isChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_checked'],
      )!,
      estimatedPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_price'],
      ),
      isManual: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_manual'],
      )!,
      forDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}for_date'],
      ),
      addedToPantry: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}added_to_pantry'],
      )!,
      neededQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}needed_quantity'],
      ),
      neededUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}needed_unit'],
      ),
      packDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pack_description'],
      ),
      isPantryStaple: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pantry_staple'],
      )!,
      haveAtHome: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}have_at_home'],
      )!,
      isPriceConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_price_confirmed'],
      )!,
    );
  }

  @override
  $ShoppingItemsTable createAlias(String alias) {
    return $ShoppingItemsTable(attachedDatabase, alias);
  }
}

class ShoppingItem extends DataClass implements Insertable<ShoppingItem> {
  final String id;
  final String? mealPlanId;
  final String? ingredientId;
  final String name;
  final double quantity;
  final String unit;
  final String lidlAisle;
  final bool isChecked;
  final double? estimatedPrice;
  final bool isManual;
  final DateTime? forDate;
  final bool addedToPantry;
  final double? neededQuantity;
  final String? neededUnit;
  final String? packDescription;
  final bool isPantryStaple;
  final bool haveAtHome;
  final bool isPriceConfirmed;
  const ShoppingItem({
    required this.id,
    this.mealPlanId,
    this.ingredientId,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.lidlAisle,
    required this.isChecked,
    this.estimatedPrice,
    required this.isManual,
    this.forDate,
    required this.addedToPantry,
    this.neededQuantity,
    this.neededUnit,
    this.packDescription,
    required this.isPantryStaple,
    required this.haveAtHome,
    required this.isPriceConfirmed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || mealPlanId != null) {
      map['meal_plan_id'] = Variable<String>(mealPlanId);
    }
    if (!nullToAbsent || ingredientId != null) {
      map['ingredient_id'] = Variable<String>(ingredientId);
    }
    map['name'] = Variable<String>(name);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    map['lidl_aisle'] = Variable<String>(lidlAisle);
    map['is_checked'] = Variable<bool>(isChecked);
    if (!nullToAbsent || estimatedPrice != null) {
      map['estimated_price'] = Variable<double>(estimatedPrice);
    }
    map['is_manual'] = Variable<bool>(isManual);
    if (!nullToAbsent || forDate != null) {
      map['for_date'] = Variable<DateTime>(forDate);
    }
    map['added_to_pantry'] = Variable<bool>(addedToPantry);
    if (!nullToAbsent || neededQuantity != null) {
      map['needed_quantity'] = Variable<double>(neededQuantity);
    }
    if (!nullToAbsent || neededUnit != null) {
      map['needed_unit'] = Variable<String>(neededUnit);
    }
    if (!nullToAbsent || packDescription != null) {
      map['pack_description'] = Variable<String>(packDescription);
    }
    map['is_pantry_staple'] = Variable<bool>(isPantryStaple);
    map['have_at_home'] = Variable<bool>(haveAtHome);
    map['is_price_confirmed'] = Variable<bool>(isPriceConfirmed);
    return map;
  }

  ShoppingItemsCompanion toCompanion(bool nullToAbsent) {
    return ShoppingItemsCompanion(
      id: Value(id),
      mealPlanId: mealPlanId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealPlanId),
      ingredientId: ingredientId == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredientId),
      name: Value(name),
      quantity: Value(quantity),
      unit: Value(unit),
      lidlAisle: Value(lidlAisle),
      isChecked: Value(isChecked),
      estimatedPrice: estimatedPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedPrice),
      isManual: Value(isManual),
      forDate: forDate == null && nullToAbsent
          ? const Value.absent()
          : Value(forDate),
      addedToPantry: Value(addedToPantry),
      neededQuantity: neededQuantity == null && nullToAbsent
          ? const Value.absent()
          : Value(neededQuantity),
      neededUnit: neededUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(neededUnit),
      packDescription: packDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(packDescription),
      isPantryStaple: Value(isPantryStaple),
      haveAtHome: Value(haveAtHome),
      isPriceConfirmed: Value(isPriceConfirmed),
    );
  }

  factory ShoppingItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoppingItem(
      id: serializer.fromJson<String>(json['id']),
      mealPlanId: serializer.fromJson<String?>(json['mealPlanId']),
      ingredientId: serializer.fromJson<String?>(json['ingredientId']),
      name: serializer.fromJson<String>(json['name']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      lidlAisle: serializer.fromJson<String>(json['lidlAisle']),
      isChecked: serializer.fromJson<bool>(json['isChecked']),
      estimatedPrice: serializer.fromJson<double?>(json['estimatedPrice']),
      isManual: serializer.fromJson<bool>(json['isManual']),
      forDate: serializer.fromJson<DateTime?>(json['forDate']),
      addedToPantry: serializer.fromJson<bool>(json['addedToPantry']),
      neededQuantity: serializer.fromJson<double?>(json['neededQuantity']),
      neededUnit: serializer.fromJson<String?>(json['neededUnit']),
      packDescription: serializer.fromJson<String?>(json['packDescription']),
      isPantryStaple: serializer.fromJson<bool>(json['isPantryStaple']),
      haveAtHome: serializer.fromJson<bool>(json['haveAtHome']),
      isPriceConfirmed: serializer.fromJson<bool>(json['isPriceConfirmed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealPlanId': serializer.toJson<String?>(mealPlanId),
      'ingredientId': serializer.toJson<String?>(ingredientId),
      'name': serializer.toJson<String>(name),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'lidlAisle': serializer.toJson<String>(lidlAisle),
      'isChecked': serializer.toJson<bool>(isChecked),
      'estimatedPrice': serializer.toJson<double?>(estimatedPrice),
      'isManual': serializer.toJson<bool>(isManual),
      'forDate': serializer.toJson<DateTime?>(forDate),
      'addedToPantry': serializer.toJson<bool>(addedToPantry),
      'neededQuantity': serializer.toJson<double?>(neededQuantity),
      'neededUnit': serializer.toJson<String?>(neededUnit),
      'packDescription': serializer.toJson<String?>(packDescription),
      'isPantryStaple': serializer.toJson<bool>(isPantryStaple),
      'haveAtHome': serializer.toJson<bool>(haveAtHome),
      'isPriceConfirmed': serializer.toJson<bool>(isPriceConfirmed),
    };
  }

  ShoppingItem copyWith({
    String? id,
    Value<String?> mealPlanId = const Value.absent(),
    Value<String?> ingredientId = const Value.absent(),
    String? name,
    double? quantity,
    String? unit,
    String? lidlAisle,
    bool? isChecked,
    Value<double?> estimatedPrice = const Value.absent(),
    bool? isManual,
    Value<DateTime?> forDate = const Value.absent(),
    bool? addedToPantry,
    Value<double?> neededQuantity = const Value.absent(),
    Value<String?> neededUnit = const Value.absent(),
    Value<String?> packDescription = const Value.absent(),
    bool? isPantryStaple,
    bool? haveAtHome,
    bool? isPriceConfirmed,
  }) => ShoppingItem(
    id: id ?? this.id,
    mealPlanId: mealPlanId.present ? mealPlanId.value : this.mealPlanId,
    ingredientId: ingredientId.present ? ingredientId.value : this.ingredientId,
    name: name ?? this.name,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    lidlAisle: lidlAisle ?? this.lidlAisle,
    isChecked: isChecked ?? this.isChecked,
    estimatedPrice: estimatedPrice.present
        ? estimatedPrice.value
        : this.estimatedPrice,
    isManual: isManual ?? this.isManual,
    forDate: forDate.present ? forDate.value : this.forDate,
    addedToPantry: addedToPantry ?? this.addedToPantry,
    neededQuantity: neededQuantity.present
        ? neededQuantity.value
        : this.neededQuantity,
    neededUnit: neededUnit.present ? neededUnit.value : this.neededUnit,
    packDescription: packDescription.present
        ? packDescription.value
        : this.packDescription,
    isPantryStaple: isPantryStaple ?? this.isPantryStaple,
    haveAtHome: haveAtHome ?? this.haveAtHome,
    isPriceConfirmed: isPriceConfirmed ?? this.isPriceConfirmed,
  );
  ShoppingItem copyWithCompanion(ShoppingItemsCompanion data) {
    return ShoppingItem(
      id: data.id.present ? data.id.value : this.id,
      mealPlanId: data.mealPlanId.present
          ? data.mealPlanId.value
          : this.mealPlanId,
      ingredientId: data.ingredientId.present
          ? data.ingredientId.value
          : this.ingredientId,
      name: data.name.present ? data.name.value : this.name,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      lidlAisle: data.lidlAisle.present ? data.lidlAisle.value : this.lidlAisle,
      isChecked: data.isChecked.present ? data.isChecked.value : this.isChecked,
      estimatedPrice: data.estimatedPrice.present
          ? data.estimatedPrice.value
          : this.estimatedPrice,
      isManual: data.isManual.present ? data.isManual.value : this.isManual,
      forDate: data.forDate.present ? data.forDate.value : this.forDate,
      addedToPantry: data.addedToPantry.present
          ? data.addedToPantry.value
          : this.addedToPantry,
      neededQuantity: data.neededQuantity.present
          ? data.neededQuantity.value
          : this.neededQuantity,
      neededUnit: data.neededUnit.present
          ? data.neededUnit.value
          : this.neededUnit,
      packDescription: data.packDescription.present
          ? data.packDescription.value
          : this.packDescription,
      isPantryStaple: data.isPantryStaple.present
          ? data.isPantryStaple.value
          : this.isPantryStaple,
      haveAtHome: data.haveAtHome.present
          ? data.haveAtHome.value
          : this.haveAtHome,
      isPriceConfirmed: data.isPriceConfirmed.present
          ? data.isPriceConfirmed.value
          : this.isPriceConfirmed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItem(')
          ..write('id: $id, ')
          ..write('mealPlanId: $mealPlanId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('lidlAisle: $lidlAisle, ')
          ..write('isChecked: $isChecked, ')
          ..write('estimatedPrice: $estimatedPrice, ')
          ..write('isManual: $isManual, ')
          ..write('forDate: $forDate, ')
          ..write('addedToPantry: $addedToPantry, ')
          ..write('neededQuantity: $neededQuantity, ')
          ..write('neededUnit: $neededUnit, ')
          ..write('packDescription: $packDescription, ')
          ..write('isPantryStaple: $isPantryStaple, ')
          ..write('haveAtHome: $haveAtHome, ')
          ..write('isPriceConfirmed: $isPriceConfirmed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mealPlanId,
    ingredientId,
    name,
    quantity,
    unit,
    lidlAisle,
    isChecked,
    estimatedPrice,
    isManual,
    forDate,
    addedToPantry,
    neededQuantity,
    neededUnit,
    packDescription,
    isPantryStaple,
    haveAtHome,
    isPriceConfirmed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoppingItem &&
          other.id == this.id &&
          other.mealPlanId == this.mealPlanId &&
          other.ingredientId == this.ingredientId &&
          other.name == this.name &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.lidlAisle == this.lidlAisle &&
          other.isChecked == this.isChecked &&
          other.estimatedPrice == this.estimatedPrice &&
          other.isManual == this.isManual &&
          other.forDate == this.forDate &&
          other.addedToPantry == this.addedToPantry &&
          other.neededQuantity == this.neededQuantity &&
          other.neededUnit == this.neededUnit &&
          other.packDescription == this.packDescription &&
          other.isPantryStaple == this.isPantryStaple &&
          other.haveAtHome == this.haveAtHome &&
          other.isPriceConfirmed == this.isPriceConfirmed);
}

class ShoppingItemsCompanion extends UpdateCompanion<ShoppingItem> {
  final Value<String> id;
  final Value<String?> mealPlanId;
  final Value<String?> ingredientId;
  final Value<String> name;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<String> lidlAisle;
  final Value<bool> isChecked;
  final Value<double?> estimatedPrice;
  final Value<bool> isManual;
  final Value<DateTime?> forDate;
  final Value<bool> addedToPantry;
  final Value<double?> neededQuantity;
  final Value<String?> neededUnit;
  final Value<String?> packDescription;
  final Value<bool> isPantryStaple;
  final Value<bool> haveAtHome;
  final Value<bool> isPriceConfirmed;
  final Value<int> rowid;
  const ShoppingItemsCompanion({
    this.id = const Value.absent(),
    this.mealPlanId = const Value.absent(),
    this.ingredientId = const Value.absent(),
    this.name = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.lidlAisle = const Value.absent(),
    this.isChecked = const Value.absent(),
    this.estimatedPrice = const Value.absent(),
    this.isManual = const Value.absent(),
    this.forDate = const Value.absent(),
    this.addedToPantry = const Value.absent(),
    this.neededQuantity = const Value.absent(),
    this.neededUnit = const Value.absent(),
    this.packDescription = const Value.absent(),
    this.isPantryStaple = const Value.absent(),
    this.haveAtHome = const Value.absent(),
    this.isPriceConfirmed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShoppingItemsCompanion.insert({
    required String id,
    this.mealPlanId = const Value.absent(),
    this.ingredientId = const Value.absent(),
    required String name,
    required double quantity,
    required String unit,
    this.lidlAisle = const Value.absent(),
    this.isChecked = const Value.absent(),
    this.estimatedPrice = const Value.absent(),
    this.isManual = const Value.absent(),
    this.forDate = const Value.absent(),
    this.addedToPantry = const Value.absent(),
    this.neededQuantity = const Value.absent(),
    this.neededUnit = const Value.absent(),
    this.packDescription = const Value.absent(),
    this.isPantryStaple = const Value.absent(),
    this.haveAtHome = const Value.absent(),
    this.isPriceConfirmed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       quantity = Value(quantity),
       unit = Value(unit);
  static Insertable<ShoppingItem> custom({
    Expression<String>? id,
    Expression<String>? mealPlanId,
    Expression<String>? ingredientId,
    Expression<String>? name,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<String>? lidlAisle,
    Expression<bool>? isChecked,
    Expression<double>? estimatedPrice,
    Expression<bool>? isManual,
    Expression<DateTime>? forDate,
    Expression<bool>? addedToPantry,
    Expression<double>? neededQuantity,
    Expression<String>? neededUnit,
    Expression<String>? packDescription,
    Expression<bool>? isPantryStaple,
    Expression<bool>? haveAtHome,
    Expression<bool>? isPriceConfirmed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealPlanId != null) 'meal_plan_id': mealPlanId,
      if (ingredientId != null) 'ingredient_id': ingredientId,
      if (name != null) 'name': name,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (lidlAisle != null) 'lidl_aisle': lidlAisle,
      if (isChecked != null) 'is_checked': isChecked,
      if (estimatedPrice != null) 'estimated_price': estimatedPrice,
      if (isManual != null) 'is_manual': isManual,
      if (forDate != null) 'for_date': forDate,
      if (addedToPantry != null) 'added_to_pantry': addedToPantry,
      if (neededQuantity != null) 'needed_quantity': neededQuantity,
      if (neededUnit != null) 'needed_unit': neededUnit,
      if (packDescription != null) 'pack_description': packDescription,
      if (isPantryStaple != null) 'is_pantry_staple': isPantryStaple,
      if (haveAtHome != null) 'have_at_home': haveAtHome,
      if (isPriceConfirmed != null) 'is_price_confirmed': isPriceConfirmed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShoppingItemsCompanion copyWith({
    Value<String>? id,
    Value<String?>? mealPlanId,
    Value<String?>? ingredientId,
    Value<String>? name,
    Value<double>? quantity,
    Value<String>? unit,
    Value<String>? lidlAisle,
    Value<bool>? isChecked,
    Value<double?>? estimatedPrice,
    Value<bool>? isManual,
    Value<DateTime?>? forDate,
    Value<bool>? addedToPantry,
    Value<double?>? neededQuantity,
    Value<String?>? neededUnit,
    Value<String?>? packDescription,
    Value<bool>? isPantryStaple,
    Value<bool>? haveAtHome,
    Value<bool>? isPriceConfirmed,
    Value<int>? rowid,
  }) {
    return ShoppingItemsCompanion(
      id: id ?? this.id,
      mealPlanId: mealPlanId ?? this.mealPlanId,
      ingredientId: ingredientId ?? this.ingredientId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      lidlAisle: lidlAisle ?? this.lidlAisle,
      isChecked: isChecked ?? this.isChecked,
      estimatedPrice: estimatedPrice ?? this.estimatedPrice,
      isManual: isManual ?? this.isManual,
      forDate: forDate ?? this.forDate,
      addedToPantry: addedToPantry ?? this.addedToPantry,
      neededQuantity: neededQuantity ?? this.neededQuantity,
      neededUnit: neededUnit ?? this.neededUnit,
      packDescription: packDescription ?? this.packDescription,
      isPantryStaple: isPantryStaple ?? this.isPantryStaple,
      haveAtHome: haveAtHome ?? this.haveAtHome,
      isPriceConfirmed: isPriceConfirmed ?? this.isPriceConfirmed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealPlanId.present) {
      map['meal_plan_id'] = Variable<String>(mealPlanId.value);
    }
    if (ingredientId.present) {
      map['ingredient_id'] = Variable<String>(ingredientId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (lidlAisle.present) {
      map['lidl_aisle'] = Variable<String>(lidlAisle.value);
    }
    if (isChecked.present) {
      map['is_checked'] = Variable<bool>(isChecked.value);
    }
    if (estimatedPrice.present) {
      map['estimated_price'] = Variable<double>(estimatedPrice.value);
    }
    if (isManual.present) {
      map['is_manual'] = Variable<bool>(isManual.value);
    }
    if (forDate.present) {
      map['for_date'] = Variable<DateTime>(forDate.value);
    }
    if (addedToPantry.present) {
      map['added_to_pantry'] = Variable<bool>(addedToPantry.value);
    }
    if (neededQuantity.present) {
      map['needed_quantity'] = Variable<double>(neededQuantity.value);
    }
    if (neededUnit.present) {
      map['needed_unit'] = Variable<String>(neededUnit.value);
    }
    if (packDescription.present) {
      map['pack_description'] = Variable<String>(packDescription.value);
    }
    if (isPantryStaple.present) {
      map['is_pantry_staple'] = Variable<bool>(isPantryStaple.value);
    }
    if (haveAtHome.present) {
      map['have_at_home'] = Variable<bool>(haveAtHome.value);
    }
    if (isPriceConfirmed.present) {
      map['is_price_confirmed'] = Variable<bool>(isPriceConfirmed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItemsCompanion(')
          ..write('id: $id, ')
          ..write('mealPlanId: $mealPlanId, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('lidlAisle: $lidlAisle, ')
          ..write('isChecked: $isChecked, ')
          ..write('estimatedPrice: $estimatedPrice, ')
          ..write('isManual: $isManual, ')
          ..write('forDate: $forDate, ')
          ..write('addedToPantry: $addedToPantry, ')
          ..write('neededQuantity: $neededQuantity, ')
          ..write('neededUnit: $neededUnit, ')
          ..write('packDescription: $packDescription, ')
          ..write('isPantryStaple: $isPantryStaple, ')
          ..write('haveAtHome: $haveAtHome, ')
          ..write('isPriceConfirmed: $isPriceConfirmed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PantryItemsTable extends PantryItems
    with TableInfo<$PantryItemsTable, PantryItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PantryItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ingredientIdMeta = const VerificationMeta(
    'ingredientId',
  );
  @override
  late final GeneratedColumn<String> ingredientId = GeneratedColumn<String>(
    'ingredient_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ingredients (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lidlAisleMeta = const VerificationMeta(
    'lidlAisle',
  );
  @override
  late final GeneratedColumn<String> lidlAisle = GeneratedColumn<String>(
    'lidl_aisle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('altele'),
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ingredientId,
    name,
    normalizedName,
    quantity,
    unit,
    lidlAisle,
    expiryDate,
    addedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pantry_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PantryItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ingredient_id')) {
      context.handle(
        _ingredientIdMeta,
        ingredientId.isAcceptableOrUnknown(
          data['ingredient_id']!,
          _ingredientIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('lidl_aisle')) {
      context.handle(
        _lidlAisleMeta,
        lidlAisle.isAcceptableOrUnknown(data['lidl_aisle']!, _lidlAisleMeta),
      );
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PantryItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PantryItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ingredientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredient_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      lidlAisle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lidl_aisle'],
      )!,
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PantryItemsTable createAlias(String alias) {
    return $PantryItemsTable(attachedDatabase, alias);
  }
}

class PantryItem extends DataClass implements Insertable<PantryItem> {
  final String id;
  final String? ingredientId;
  final String name;
  final String normalizedName;
  final double quantity;
  final String unit;
  final String lidlAisle;
  final DateTime? expiryDate;
  final DateTime addedAt;
  final DateTime updatedAt;
  const PantryItem({
    required this.id,
    this.ingredientId,
    required this.name,
    required this.normalizedName,
    required this.quantity,
    required this.unit,
    required this.lidlAisle,
    this.expiryDate,
    required this.addedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || ingredientId != null) {
      map['ingredient_id'] = Variable<String>(ingredientId);
    }
    map['name'] = Variable<String>(name);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    map['lidl_aisle'] = Variable<String>(lidlAisle);
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PantryItemsCompanion toCompanion(bool nullToAbsent) {
    return PantryItemsCompanion(
      id: Value(id),
      ingredientId: ingredientId == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredientId),
      name: Value(name),
      normalizedName: Value(normalizedName),
      quantity: Value(quantity),
      unit: Value(unit),
      lidlAisle: Value(lidlAisle),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      addedAt: Value(addedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PantryItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PantryItem(
      id: serializer.fromJson<String>(json['id']),
      ingredientId: serializer.fromJson<String?>(json['ingredientId']),
      name: serializer.fromJson<String>(json['name']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      lidlAisle: serializer.fromJson<String>(json['lidlAisle']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ingredientId': serializer.toJson<String?>(ingredientId),
      'name': serializer.toJson<String>(name),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'lidlAisle': serializer.toJson<String>(lidlAisle),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PantryItem copyWith({
    String? id,
    Value<String?> ingredientId = const Value.absent(),
    String? name,
    String? normalizedName,
    double? quantity,
    String? unit,
    String? lidlAisle,
    Value<DateTime?> expiryDate = const Value.absent(),
    DateTime? addedAt,
    DateTime? updatedAt,
  }) => PantryItem(
    id: id ?? this.id,
    ingredientId: ingredientId.present ? ingredientId.value : this.ingredientId,
    name: name ?? this.name,
    normalizedName: normalizedName ?? this.normalizedName,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    lidlAisle: lidlAisle ?? this.lidlAisle,
    expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
    addedAt: addedAt ?? this.addedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PantryItem copyWithCompanion(PantryItemsCompanion data) {
    return PantryItem(
      id: data.id.present ? data.id.value : this.id,
      ingredientId: data.ingredientId.present
          ? data.ingredientId.value
          : this.ingredientId,
      name: data.name.present ? data.name.value : this.name,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      lidlAisle: data.lidlAisle.present ? data.lidlAisle.value : this.lidlAisle,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PantryItem(')
          ..write('id: $id, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('lidlAisle: $lidlAisle, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ingredientId,
    name,
    normalizedName,
    quantity,
    unit,
    lidlAisle,
    expiryDate,
    addedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PantryItem &&
          other.id == this.id &&
          other.ingredientId == this.ingredientId &&
          other.name == this.name &&
          other.normalizedName == this.normalizedName &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.lidlAisle == this.lidlAisle &&
          other.expiryDate == this.expiryDate &&
          other.addedAt == this.addedAt &&
          other.updatedAt == this.updatedAt);
}

class PantryItemsCompanion extends UpdateCompanion<PantryItem> {
  final Value<String> id;
  final Value<String?> ingredientId;
  final Value<String> name;
  final Value<String> normalizedName;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<String> lidlAisle;
  final Value<DateTime?> expiryDate;
  final Value<DateTime> addedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PantryItemsCompanion({
    this.id = const Value.absent(),
    this.ingredientId = const Value.absent(),
    this.name = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.lidlAisle = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PantryItemsCompanion.insert({
    required String id,
    this.ingredientId = const Value.absent(),
    required String name,
    required String normalizedName,
    required double quantity,
    required String unit,
    this.lidlAisle = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       normalizedName = Value(normalizedName),
       quantity = Value(quantity),
       unit = Value(unit);
  static Insertable<PantryItem> custom({
    Expression<String>? id,
    Expression<String>? ingredientId,
    Expression<String>? name,
    Expression<String>? normalizedName,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<String>? lidlAisle,
    Expression<DateTime>? expiryDate,
    Expression<DateTime>? addedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ingredientId != null) 'ingredient_id': ingredientId,
      if (name != null) 'name': name,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (lidlAisle != null) 'lidl_aisle': lidlAisle,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (addedAt != null) 'added_at': addedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PantryItemsCompanion copyWith({
    Value<String>? id,
    Value<String?>? ingredientId,
    Value<String>? name,
    Value<String>? normalizedName,
    Value<double>? quantity,
    Value<String>? unit,
    Value<String>? lidlAisle,
    Value<DateTime?>? expiryDate,
    Value<DateTime>? addedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PantryItemsCompanion(
      id: id ?? this.id,
      ingredientId: ingredientId ?? this.ingredientId,
      name: name ?? this.name,
      normalizedName: normalizedName ?? this.normalizedName,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      lidlAisle: lidlAisle ?? this.lidlAisle,
      expiryDate: expiryDate ?? this.expiryDate,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ingredientId.present) {
      map['ingredient_id'] = Variable<String>(ingredientId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (lidlAisle.present) {
      map['lidl_aisle'] = Variable<String>(lidlAisle.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PantryItemsCompanion(')
          ..write('id: $id, ')
          ..write('ingredientId: $ingredientId, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('lidlAisle: $lidlAisle, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserPreferencesTableTable extends UserPreferencesTable
    with TableInfo<$UserPreferencesTableTable, UserPreferencesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPreferencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _householdSizeMeta = const VerificationMeta(
    'householdSize',
  );
  @override
  late final GeneratedColumn<int> householdSize = GeneratedColumn<int>(
    'household_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _dietsJsonMeta = const VerificationMeta(
    'dietsJson',
  );
  @override
  late final GeneratedColumn<String> dietsJson = GeneratedColumn<String>(
    'diets_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["omnivor"]'),
  );
  static const VerificationMeta _excludedAllergensJsonMeta =
      const VerificationMeta('excludedAllergensJson');
  @override
  late final GeneratedColumn<String> excludedAllergensJson =
      GeneratedColumn<String>(
        'excluded_allergens_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _excludedIngredientsJsonMeta =
      const VerificationMeta('excludedIngredientsJson');
  @override
  late final GeneratedColumn<String> excludedIngredientsJson =
      GeneratedColumn<String>(
        'excluded_ingredients_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _enabledMealTypesJsonMeta =
      const VerificationMeta('enabledMealTypesJson');
  @override
  late final GeneratedColumn<String> enabledMealTypesJson =
      GeneratedColumn<String>(
        'enabled_meal_types_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('["mic_dejun","pranz","cina"]'),
      );
  static const VerificationMeta _maxCookMinutesPerDayMeta =
      const VerificationMeta('maxCookMinutesPerDay');
  @override
  late final GeneratedColumn<int> maxCookMinutesPerDay = GeneratedColumn<int>(
    'max_cook_minutes_per_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(45),
  );
  static const VerificationMeta _weeklyBudgetRonMeta = const VerificationMeta(
    'weeklyBudgetRon',
  );
  @override
  late final GeneratedColumn<double> weeklyBudgetRon = GeneratedColumn<double>(
    'weekly_budget_ron',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _favoriteCuisinesJsonMeta =
      const VerificationMeta('favoriteCuisinesJson');
  @override
  late final GeneratedColumn<String> favoriteCuisinesJson =
      GeneratedColumn<String>(
        'favorite_cuisines_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('["Românească","Italiană"]'),
      );
  static const VerificationMeta _dislikedCuisinesJsonMeta =
      const VerificationMeta('dislikedCuisinesJson');
  @override
  late final GeneratedColumn<String> dislikedCuisinesJson =
      GeneratedColumn<String>(
        'disliked_cuisines_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _favoriteIngredientsJsonMeta =
      const VerificationMeta('favoriteIngredientsJson');
  @override
  late final GeneratedColumn<String> favoriteIngredientsJson =
      GeneratedColumn<String>(
        'favorite_ingredients_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _dislikedIngredientsJsonMeta =
      const VerificationMeta('dislikedIngredientsJson');
  @override
  late final GeneratedColumn<String> dislikedIngredientsJson =
      GeneratedColumn<String>(
        'disliked_ingredients_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _targetDailyKcalMeta = const VerificationMeta(
    'targetDailyKcal',
  );
  @override
  late final GeneratedColumn<int> targetDailyKcal = GeneratedColumn<int>(
    'target_daily_kcal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetDailyProteinMeta =
      const VerificationMeta('targetDailyProtein');
  @override
  late final GeneratedColumn<int> targetDailyProtein = GeneratedColumn<int>(
    'target_daily_protein',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notifSundayPlanEnabledMeta =
      const VerificationMeta('notifSundayPlanEnabled');
  @override
  late final GeneratedColumn<bool> notifSundayPlanEnabled =
      GeneratedColumn<bool>(
        'notif_sunday_plan_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notif_sunday_plan_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _notifSundayPlanHourMeta =
      const VerificationMeta('notifSundayPlanHour');
  @override
  late final GeneratedColumn<int> notifSundayPlanHour = GeneratedColumn<int>(
    'notif_sunday_plan_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(19),
  );
  static const VerificationMeta _notifDefrostEnabledMeta =
      const VerificationMeta('notifDefrostEnabled');
  @override
  late final GeneratedColumn<bool> notifDefrostEnabled = GeneratedColumn<bool>(
    'notif_defrost_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notif_defrost_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notifShoppingEnabledMeta =
      const VerificationMeta('notifShoppingEnabled');
  @override
  late final GeneratedColumn<bool> notifShoppingEnabled = GeneratedColumn<bool>(
    'notif_shopping_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notif_shopping_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notifShoppingWeekdayMeta =
      const VerificationMeta('notifShoppingWeekday');
  @override
  late final GeneratedColumn<int> notifShoppingWeekday = GeneratedColumn<int>(
    'notif_shopping_weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(6),
  );
  static const VerificationMeta _notifExpiryDaysBeforeMeta =
      const VerificationMeta('notifExpiryDaysBefore');
  @override
  late final GeneratedColumn<int> notifExpiryDaysBefore = GeneratedColumn<int>(
    'notif_expiry_days_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('male'),
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(28),
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(178.0),
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(80.0),
  );
  static const VerificationMeta _bodyFatPercentMeta = const VerificationMeta(
    'bodyFatPercent',
  );
  @override
  late final GeneratedColumn<double> bodyFatPercent = GeneratedColumn<double>(
    'body_fat_percent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _useKatchMcArdleMeta = const VerificationMeta(
    'useKatchMcArdle',
  );
  @override
  late final GeneratedColumn<bool> useKatchMcArdle = GeneratedColumn<bool>(
    'use_katch_mc_ardle',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use_katch_mc_ardle" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('moderate'),
  );
  static const VerificationMeta _gymWorkoutsPerWeekMeta =
      const VerificationMeta('gymWorkoutsPerWeek');
  @override
  late final GeneratedColumn<int> gymWorkoutsPerWeek = GeneratedColumn<int>(
    'gym_workouts_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _fitnessGoalMeta = const VerificationMeta(
    'fitnessGoal',
  );
  @override
  late final GeneratedColumn<String> fitnessGoal = GeneratedColumn<String>(
    'fitness_goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('maintain'),
  );
  static const VerificationMeta _weeklyRateKgMeta = const VerificationMeta(
    'weeklyRateKg',
  );
  @override
  late final GeneratedColumn<double> weeklyRateKg = GeneratedColumn<double>(
    'weekly_rate_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _profileConfiguredMeta = const VerificationMeta(
    'profileConfigured',
  );
  @override
  late final GeneratedColumn<bool> profileConfigured = GeneratedColumn<bool>(
    'profile_configured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("profile_configured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _targetDailyCarbsMeta = const VerificationMeta(
    'targetDailyCarbs',
  );
  @override
  late final GeneratedColumn<int> targetDailyCarbs = GeneratedColumn<int>(
    'target_daily_carbs',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetDailyFatMeta = const VerificationMeta(
    'targetDailyFat',
  );
  @override
  late final GeneratedColumn<int> targetDailyFat = GeneratedColumn<int>(
    'target_daily_fat',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _macroOverrideEnabledMeta =
      const VerificationMeta('macroOverrideEnabled');
  @override
  late final GeneratedColumn<bool> macroOverrideEnabled = GeneratedColumn<bool>(
    'macro_override_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("macro_override_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _mealDistributionJsonMeta =
      const VerificationMeta('mealDistributionJson');
  @override
  late final GeneratedColumn<String> mealDistributionJson =
      GeneratedColumn<String>(
        'meal_distribution_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(
          '{"mic_dejun":25,"pranz":35,"cina":30,"gustare":10}',
        ),
      );
  static const VerificationMeta _postWorkoutMealTypeMeta =
      const VerificationMeta('postWorkoutMealType');
  @override
  late final GeneratedColumn<String> postWorkoutMealType =
      GeneratedColumn<String>(
        'post_workout_meal_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _eatingStyleMeta = const VerificationMeta(
    'eatingStyle',
  );
  @override
  late final GeneratedColumn<String> eatingStyle = GeneratedColumn<String>(
    'eating_style',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('omnivor_gym'),
  );
  static const VerificationMeta _preferredFoodGroupsJsonMeta =
      const VerificationMeta('preferredFoodGroupsJson');
  @override
  late final GeneratedColumn<String> preferredFoodGroupsJson =
      GeneratedColumn<String>(
        'preferred_food_groups_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(
          '["pui_curcan","vita","porc_slab","peste_fructe_mare","oua","lactate_proteice","carbo_complecsi","gatite_consistente"]',
        ),
      );
  static const VerificationMeta _dislikedCategoriesJsonMeta =
      const VerificationMeta('dislikedCategoriesJson');
  @override
  late final GeneratedColumn<String> dislikedCategoriesJson =
      GeneratedColumn<String>(
        'disliked_categories_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('["salate","humus"]'),
      );
  static const VerificationMeta _boostedTagsJsonMeta = const VerificationMeta(
    'boostedTagsJson',
  );
  @override
  late final GeneratedColumn<String> boostedTagsJson = GeneratedColumn<String>(
    'boosted_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _penalizedTagsJsonMeta = const VerificationMeta(
    'penalizedTagsJson',
  );
  @override
  late final GeneratedColumn<String> penalizedTagsJson =
      GeneratedColumn<String>(
        'penalized_tags_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    householdSize,
    dietsJson,
    excludedAllergensJson,
    excludedIngredientsJson,
    enabledMealTypesJson,
    maxCookMinutesPerDay,
    weeklyBudgetRon,
    favoriteCuisinesJson,
    dislikedCuisinesJson,
    favoriteIngredientsJson,
    dislikedIngredientsJson,
    targetDailyKcal,
    targetDailyProtein,
    themeMode,
    onboardingCompleted,
    notifSundayPlanEnabled,
    notifSundayPlanHour,
    notifDefrostEnabled,
    notifShoppingEnabled,
    notifShoppingWeekday,
    notifExpiryDaysBefore,
    sex,
    age,
    heightCm,
    weightKg,
    bodyFatPercent,
    useKatchMcArdle,
    activityLevel,
    gymWorkoutsPerWeek,
    fitnessGoal,
    weeklyRateKg,
    profileConfigured,
    targetDailyCarbs,
    targetDailyFat,
    macroOverrideEnabled,
    mealDistributionJson,
    postWorkoutMealType,
    eatingStyle,
    preferredFoodGroupsJson,
    dislikedCategoriesJson,
    boostedTagsJson,
    penalizedTagsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_preferences_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPreferencesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('household_size')) {
      context.handle(
        _householdSizeMeta,
        householdSize.isAcceptableOrUnknown(
          data['household_size']!,
          _householdSizeMeta,
        ),
      );
    }
    if (data.containsKey('diets_json')) {
      context.handle(
        _dietsJsonMeta,
        dietsJson.isAcceptableOrUnknown(data['diets_json']!, _dietsJsonMeta),
      );
    }
    if (data.containsKey('excluded_allergens_json')) {
      context.handle(
        _excludedAllergensJsonMeta,
        excludedAllergensJson.isAcceptableOrUnknown(
          data['excluded_allergens_json']!,
          _excludedAllergensJsonMeta,
        ),
      );
    }
    if (data.containsKey('excluded_ingredients_json')) {
      context.handle(
        _excludedIngredientsJsonMeta,
        excludedIngredientsJson.isAcceptableOrUnknown(
          data['excluded_ingredients_json']!,
          _excludedIngredientsJsonMeta,
        ),
      );
    }
    if (data.containsKey('enabled_meal_types_json')) {
      context.handle(
        _enabledMealTypesJsonMeta,
        enabledMealTypesJson.isAcceptableOrUnknown(
          data['enabled_meal_types_json']!,
          _enabledMealTypesJsonMeta,
        ),
      );
    }
    if (data.containsKey('max_cook_minutes_per_day')) {
      context.handle(
        _maxCookMinutesPerDayMeta,
        maxCookMinutesPerDay.isAcceptableOrUnknown(
          data['max_cook_minutes_per_day']!,
          _maxCookMinutesPerDayMeta,
        ),
      );
    }
    if (data.containsKey('weekly_budget_ron')) {
      context.handle(
        _weeklyBudgetRonMeta,
        weeklyBudgetRon.isAcceptableOrUnknown(
          data['weekly_budget_ron']!,
          _weeklyBudgetRonMeta,
        ),
      );
    }
    if (data.containsKey('favorite_cuisines_json')) {
      context.handle(
        _favoriteCuisinesJsonMeta,
        favoriteCuisinesJson.isAcceptableOrUnknown(
          data['favorite_cuisines_json']!,
          _favoriteCuisinesJsonMeta,
        ),
      );
    }
    if (data.containsKey('disliked_cuisines_json')) {
      context.handle(
        _dislikedCuisinesJsonMeta,
        dislikedCuisinesJson.isAcceptableOrUnknown(
          data['disliked_cuisines_json']!,
          _dislikedCuisinesJsonMeta,
        ),
      );
    }
    if (data.containsKey('favorite_ingredients_json')) {
      context.handle(
        _favoriteIngredientsJsonMeta,
        favoriteIngredientsJson.isAcceptableOrUnknown(
          data['favorite_ingredients_json']!,
          _favoriteIngredientsJsonMeta,
        ),
      );
    }
    if (data.containsKey('disliked_ingredients_json')) {
      context.handle(
        _dislikedIngredientsJsonMeta,
        dislikedIngredientsJson.isAcceptableOrUnknown(
          data['disliked_ingredients_json']!,
          _dislikedIngredientsJsonMeta,
        ),
      );
    }
    if (data.containsKey('target_daily_kcal')) {
      context.handle(
        _targetDailyKcalMeta,
        targetDailyKcal.isAcceptableOrUnknown(
          data['target_daily_kcal']!,
          _targetDailyKcalMeta,
        ),
      );
    }
    if (data.containsKey('target_daily_protein')) {
      context.handle(
        _targetDailyProteinMeta,
        targetDailyProtein.isAcceptableOrUnknown(
          data['target_daily_protein']!,
          _targetDailyProteinMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('notif_sunday_plan_enabled')) {
      context.handle(
        _notifSundayPlanEnabledMeta,
        notifSundayPlanEnabled.isAcceptableOrUnknown(
          data['notif_sunday_plan_enabled']!,
          _notifSundayPlanEnabledMeta,
        ),
      );
    }
    if (data.containsKey('notif_sunday_plan_hour')) {
      context.handle(
        _notifSundayPlanHourMeta,
        notifSundayPlanHour.isAcceptableOrUnknown(
          data['notif_sunday_plan_hour']!,
          _notifSundayPlanHourMeta,
        ),
      );
    }
    if (data.containsKey('notif_defrost_enabled')) {
      context.handle(
        _notifDefrostEnabledMeta,
        notifDefrostEnabled.isAcceptableOrUnknown(
          data['notif_defrost_enabled']!,
          _notifDefrostEnabledMeta,
        ),
      );
    }
    if (data.containsKey('notif_shopping_enabled')) {
      context.handle(
        _notifShoppingEnabledMeta,
        notifShoppingEnabled.isAcceptableOrUnknown(
          data['notif_shopping_enabled']!,
          _notifShoppingEnabledMeta,
        ),
      );
    }
    if (data.containsKey('notif_shopping_weekday')) {
      context.handle(
        _notifShoppingWeekdayMeta,
        notifShoppingWeekday.isAcceptableOrUnknown(
          data['notif_shopping_weekday']!,
          _notifShoppingWeekdayMeta,
        ),
      );
    }
    if (data.containsKey('notif_expiry_days_before')) {
      context.handle(
        _notifExpiryDaysBeforeMeta,
        notifExpiryDaysBefore.isAcceptableOrUnknown(
          data['notif_expiry_days_before']!,
          _notifExpiryDaysBeforeMeta,
        ),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('body_fat_percent')) {
      context.handle(
        _bodyFatPercentMeta,
        bodyFatPercent.isAcceptableOrUnknown(
          data['body_fat_percent']!,
          _bodyFatPercentMeta,
        ),
      );
    }
    if (data.containsKey('use_katch_mc_ardle')) {
      context.handle(
        _useKatchMcArdleMeta,
        useKatchMcArdle.isAcceptableOrUnknown(
          data['use_katch_mc_ardle']!,
          _useKatchMcArdleMeta,
        ),
      );
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    }
    if (data.containsKey('gym_workouts_per_week')) {
      context.handle(
        _gymWorkoutsPerWeekMeta,
        gymWorkoutsPerWeek.isAcceptableOrUnknown(
          data['gym_workouts_per_week']!,
          _gymWorkoutsPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('fitness_goal')) {
      context.handle(
        _fitnessGoalMeta,
        fitnessGoal.isAcceptableOrUnknown(
          data['fitness_goal']!,
          _fitnessGoalMeta,
        ),
      );
    }
    if (data.containsKey('weekly_rate_kg')) {
      context.handle(
        _weeklyRateKgMeta,
        weeklyRateKg.isAcceptableOrUnknown(
          data['weekly_rate_kg']!,
          _weeklyRateKgMeta,
        ),
      );
    }
    if (data.containsKey('profile_configured')) {
      context.handle(
        _profileConfiguredMeta,
        profileConfigured.isAcceptableOrUnknown(
          data['profile_configured']!,
          _profileConfiguredMeta,
        ),
      );
    }
    if (data.containsKey('target_daily_carbs')) {
      context.handle(
        _targetDailyCarbsMeta,
        targetDailyCarbs.isAcceptableOrUnknown(
          data['target_daily_carbs']!,
          _targetDailyCarbsMeta,
        ),
      );
    }
    if (data.containsKey('target_daily_fat')) {
      context.handle(
        _targetDailyFatMeta,
        targetDailyFat.isAcceptableOrUnknown(
          data['target_daily_fat']!,
          _targetDailyFatMeta,
        ),
      );
    }
    if (data.containsKey('macro_override_enabled')) {
      context.handle(
        _macroOverrideEnabledMeta,
        macroOverrideEnabled.isAcceptableOrUnknown(
          data['macro_override_enabled']!,
          _macroOverrideEnabledMeta,
        ),
      );
    }
    if (data.containsKey('meal_distribution_json')) {
      context.handle(
        _mealDistributionJsonMeta,
        mealDistributionJson.isAcceptableOrUnknown(
          data['meal_distribution_json']!,
          _mealDistributionJsonMeta,
        ),
      );
    }
    if (data.containsKey('post_workout_meal_type')) {
      context.handle(
        _postWorkoutMealTypeMeta,
        postWorkoutMealType.isAcceptableOrUnknown(
          data['post_workout_meal_type']!,
          _postWorkoutMealTypeMeta,
        ),
      );
    }
    if (data.containsKey('eating_style')) {
      context.handle(
        _eatingStyleMeta,
        eatingStyle.isAcceptableOrUnknown(
          data['eating_style']!,
          _eatingStyleMeta,
        ),
      );
    }
    if (data.containsKey('preferred_food_groups_json')) {
      context.handle(
        _preferredFoodGroupsJsonMeta,
        preferredFoodGroupsJson.isAcceptableOrUnknown(
          data['preferred_food_groups_json']!,
          _preferredFoodGroupsJsonMeta,
        ),
      );
    }
    if (data.containsKey('disliked_categories_json')) {
      context.handle(
        _dislikedCategoriesJsonMeta,
        dislikedCategoriesJson.isAcceptableOrUnknown(
          data['disliked_categories_json']!,
          _dislikedCategoriesJsonMeta,
        ),
      );
    }
    if (data.containsKey('boosted_tags_json')) {
      context.handle(
        _boostedTagsJsonMeta,
        boostedTagsJson.isAcceptableOrUnknown(
          data['boosted_tags_json']!,
          _boostedTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('penalized_tags_json')) {
      context.handle(
        _penalizedTagsJsonMeta,
        penalizedTagsJson.isAcceptableOrUnknown(
          data['penalized_tags_json']!,
          _penalizedTagsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPreferencesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPreferencesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      householdSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}household_size'],
      )!,
      dietsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diets_json'],
      )!,
      excludedAllergensJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}excluded_allergens_json'],
      )!,
      excludedIngredientsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}excluded_ingredients_json'],
      )!,
      enabledMealTypesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}enabled_meal_types_json'],
      )!,
      maxCookMinutesPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_cook_minutes_per_day'],
      )!,
      weeklyBudgetRon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weekly_budget_ron'],
      ),
      favoriteCuisinesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}favorite_cuisines_json'],
      )!,
      dislikedCuisinesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disliked_cuisines_json'],
      )!,
      favoriteIngredientsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}favorite_ingredients_json'],
      )!,
      dislikedIngredientsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disliked_ingredients_json'],
      )!,
      targetDailyKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_daily_kcal'],
      ),
      targetDailyProtein: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_daily_protein'],
      ),
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      notifSundayPlanEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notif_sunday_plan_enabled'],
      )!,
      notifSundayPlanHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notif_sunday_plan_hour'],
      )!,
      notifDefrostEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notif_defrost_enabled'],
      )!,
      notifShoppingEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notif_shopping_enabled'],
      )!,
      notifShoppingWeekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notif_shopping_weekday'],
      )!,
      notifExpiryDaysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notif_expiry_days_before'],
      )!,
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      bodyFatPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_fat_percent'],
      ),
      useKatchMcArdle: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use_katch_mc_ardle'],
      )!,
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      )!,
      gymWorkoutsPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gym_workouts_per_week'],
      )!,
      fitnessGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fitness_goal'],
      )!,
      weeklyRateKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weekly_rate_kg'],
      )!,
      profileConfigured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}profile_configured'],
      )!,
      targetDailyCarbs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_daily_carbs'],
      ),
      targetDailyFat: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_daily_fat'],
      ),
      macroOverrideEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}macro_override_enabled'],
      )!,
      mealDistributionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_distribution_json'],
      )!,
      postWorkoutMealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}post_workout_meal_type'],
      ),
      eatingStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eating_style'],
      )!,
      preferredFoodGroupsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_food_groups_json'],
      )!,
      dislikedCategoriesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disliked_categories_json'],
      )!,
      boostedTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}boosted_tags_json'],
      )!,
      penalizedTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penalized_tags_json'],
      )!,
    );
  }

  @override
  $UserPreferencesTableTable createAlias(String alias) {
    return $UserPreferencesTableTable(attachedDatabase, alias);
  }
}

class UserPreferencesTableData extends DataClass
    implements Insertable<UserPreferencesTableData> {
  final int id;
  final int householdSize;
  final String dietsJson;
  final String excludedAllergensJson;
  final String excludedIngredientsJson;
  final String enabledMealTypesJson;
  final int maxCookMinutesPerDay;
  final double? weeklyBudgetRon;
  final String favoriteCuisinesJson;
  final String dislikedCuisinesJson;
  final String favoriteIngredientsJson;
  final String dislikedIngredientsJson;
  final int? targetDailyKcal;
  final int? targetDailyProtein;
  final String themeMode;
  final bool onboardingCompleted;
  final bool notifSundayPlanEnabled;
  final int notifSundayPlanHour;
  final bool notifDefrostEnabled;
  final bool notifShoppingEnabled;
  final int notifShoppingWeekday;
  final int notifExpiryDaysBefore;
  final String sex;
  final int age;
  final double heightCm;
  final double weightKg;
  final double? bodyFatPercent;
  final bool useKatchMcArdle;
  final String activityLevel;
  final int gymWorkoutsPerWeek;
  final String fitnessGoal;
  final double weeklyRateKg;
  final bool profileConfigured;
  final int? targetDailyCarbs;
  final int? targetDailyFat;
  final bool macroOverrideEnabled;
  final String mealDistributionJson;
  final String? postWorkoutMealType;
  final String eatingStyle;
  final String preferredFoodGroupsJson;
  final String dislikedCategoriesJson;
  final String boostedTagsJson;
  final String penalizedTagsJson;
  const UserPreferencesTableData({
    required this.id,
    required this.householdSize,
    required this.dietsJson,
    required this.excludedAllergensJson,
    required this.excludedIngredientsJson,
    required this.enabledMealTypesJson,
    required this.maxCookMinutesPerDay,
    this.weeklyBudgetRon,
    required this.favoriteCuisinesJson,
    required this.dislikedCuisinesJson,
    required this.favoriteIngredientsJson,
    required this.dislikedIngredientsJson,
    this.targetDailyKcal,
    this.targetDailyProtein,
    required this.themeMode,
    required this.onboardingCompleted,
    required this.notifSundayPlanEnabled,
    required this.notifSundayPlanHour,
    required this.notifDefrostEnabled,
    required this.notifShoppingEnabled,
    required this.notifShoppingWeekday,
    required this.notifExpiryDaysBefore,
    required this.sex,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    this.bodyFatPercent,
    required this.useKatchMcArdle,
    required this.activityLevel,
    required this.gymWorkoutsPerWeek,
    required this.fitnessGoal,
    required this.weeklyRateKg,
    required this.profileConfigured,
    this.targetDailyCarbs,
    this.targetDailyFat,
    required this.macroOverrideEnabled,
    required this.mealDistributionJson,
    this.postWorkoutMealType,
    required this.eatingStyle,
    required this.preferredFoodGroupsJson,
    required this.dislikedCategoriesJson,
    required this.boostedTagsJson,
    required this.penalizedTagsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['household_size'] = Variable<int>(householdSize);
    map['diets_json'] = Variable<String>(dietsJson);
    map['excluded_allergens_json'] = Variable<String>(excludedAllergensJson);
    map['excluded_ingredients_json'] = Variable<String>(
      excludedIngredientsJson,
    );
    map['enabled_meal_types_json'] = Variable<String>(enabledMealTypesJson);
    map['max_cook_minutes_per_day'] = Variable<int>(maxCookMinutesPerDay);
    if (!nullToAbsent || weeklyBudgetRon != null) {
      map['weekly_budget_ron'] = Variable<double>(weeklyBudgetRon);
    }
    map['favorite_cuisines_json'] = Variable<String>(favoriteCuisinesJson);
    map['disliked_cuisines_json'] = Variable<String>(dislikedCuisinesJson);
    map['favorite_ingredients_json'] = Variable<String>(
      favoriteIngredientsJson,
    );
    map['disliked_ingredients_json'] = Variable<String>(
      dislikedIngredientsJson,
    );
    if (!nullToAbsent || targetDailyKcal != null) {
      map['target_daily_kcal'] = Variable<int>(targetDailyKcal);
    }
    if (!nullToAbsent || targetDailyProtein != null) {
      map['target_daily_protein'] = Variable<int>(targetDailyProtein);
    }
    map['theme_mode'] = Variable<String>(themeMode);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['notif_sunday_plan_enabled'] = Variable<bool>(notifSundayPlanEnabled);
    map['notif_sunday_plan_hour'] = Variable<int>(notifSundayPlanHour);
    map['notif_defrost_enabled'] = Variable<bool>(notifDefrostEnabled);
    map['notif_shopping_enabled'] = Variable<bool>(notifShoppingEnabled);
    map['notif_shopping_weekday'] = Variable<int>(notifShoppingWeekday);
    map['notif_expiry_days_before'] = Variable<int>(notifExpiryDaysBefore);
    map['sex'] = Variable<String>(sex);
    map['age'] = Variable<int>(age);
    map['height_cm'] = Variable<double>(heightCm);
    map['weight_kg'] = Variable<double>(weightKg);
    if (!nullToAbsent || bodyFatPercent != null) {
      map['body_fat_percent'] = Variable<double>(bodyFatPercent);
    }
    map['use_katch_mc_ardle'] = Variable<bool>(useKatchMcArdle);
    map['activity_level'] = Variable<String>(activityLevel);
    map['gym_workouts_per_week'] = Variable<int>(gymWorkoutsPerWeek);
    map['fitness_goal'] = Variable<String>(fitnessGoal);
    map['weekly_rate_kg'] = Variable<double>(weeklyRateKg);
    map['profile_configured'] = Variable<bool>(profileConfigured);
    if (!nullToAbsent || targetDailyCarbs != null) {
      map['target_daily_carbs'] = Variable<int>(targetDailyCarbs);
    }
    if (!nullToAbsent || targetDailyFat != null) {
      map['target_daily_fat'] = Variable<int>(targetDailyFat);
    }
    map['macro_override_enabled'] = Variable<bool>(macroOverrideEnabled);
    map['meal_distribution_json'] = Variable<String>(mealDistributionJson);
    if (!nullToAbsent || postWorkoutMealType != null) {
      map['post_workout_meal_type'] = Variable<String>(postWorkoutMealType);
    }
    map['eating_style'] = Variable<String>(eatingStyle);
    map['preferred_food_groups_json'] = Variable<String>(
      preferredFoodGroupsJson,
    );
    map['disliked_categories_json'] = Variable<String>(dislikedCategoriesJson);
    map['boosted_tags_json'] = Variable<String>(boostedTagsJson);
    map['penalized_tags_json'] = Variable<String>(penalizedTagsJson);
    return map;
  }

  UserPreferencesTableCompanion toCompanion(bool nullToAbsent) {
    return UserPreferencesTableCompanion(
      id: Value(id),
      householdSize: Value(householdSize),
      dietsJson: Value(dietsJson),
      excludedAllergensJson: Value(excludedAllergensJson),
      excludedIngredientsJson: Value(excludedIngredientsJson),
      enabledMealTypesJson: Value(enabledMealTypesJson),
      maxCookMinutesPerDay: Value(maxCookMinutesPerDay),
      weeklyBudgetRon: weeklyBudgetRon == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyBudgetRon),
      favoriteCuisinesJson: Value(favoriteCuisinesJson),
      dislikedCuisinesJson: Value(dislikedCuisinesJson),
      favoriteIngredientsJson: Value(favoriteIngredientsJson),
      dislikedIngredientsJson: Value(dislikedIngredientsJson),
      targetDailyKcal: targetDailyKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDailyKcal),
      targetDailyProtein: targetDailyProtein == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDailyProtein),
      themeMode: Value(themeMode),
      onboardingCompleted: Value(onboardingCompleted),
      notifSundayPlanEnabled: Value(notifSundayPlanEnabled),
      notifSundayPlanHour: Value(notifSundayPlanHour),
      notifDefrostEnabled: Value(notifDefrostEnabled),
      notifShoppingEnabled: Value(notifShoppingEnabled),
      notifShoppingWeekday: Value(notifShoppingWeekday),
      notifExpiryDaysBefore: Value(notifExpiryDaysBefore),
      sex: Value(sex),
      age: Value(age),
      heightCm: Value(heightCm),
      weightKg: Value(weightKg),
      bodyFatPercent: bodyFatPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyFatPercent),
      useKatchMcArdle: Value(useKatchMcArdle),
      activityLevel: Value(activityLevel),
      gymWorkoutsPerWeek: Value(gymWorkoutsPerWeek),
      fitnessGoal: Value(fitnessGoal),
      weeklyRateKg: Value(weeklyRateKg),
      profileConfigured: Value(profileConfigured),
      targetDailyCarbs: targetDailyCarbs == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDailyCarbs),
      targetDailyFat: targetDailyFat == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDailyFat),
      macroOverrideEnabled: Value(macroOverrideEnabled),
      mealDistributionJson: Value(mealDistributionJson),
      postWorkoutMealType: postWorkoutMealType == null && nullToAbsent
          ? const Value.absent()
          : Value(postWorkoutMealType),
      eatingStyle: Value(eatingStyle),
      preferredFoodGroupsJson: Value(preferredFoodGroupsJson),
      dislikedCategoriesJson: Value(dislikedCategoriesJson),
      boostedTagsJson: Value(boostedTagsJson),
      penalizedTagsJson: Value(penalizedTagsJson),
    );
  }

  factory UserPreferencesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPreferencesTableData(
      id: serializer.fromJson<int>(json['id']),
      householdSize: serializer.fromJson<int>(json['householdSize']),
      dietsJson: serializer.fromJson<String>(json['dietsJson']),
      excludedAllergensJson: serializer.fromJson<String>(
        json['excludedAllergensJson'],
      ),
      excludedIngredientsJson: serializer.fromJson<String>(
        json['excludedIngredientsJson'],
      ),
      enabledMealTypesJson: serializer.fromJson<String>(
        json['enabledMealTypesJson'],
      ),
      maxCookMinutesPerDay: serializer.fromJson<int>(
        json['maxCookMinutesPerDay'],
      ),
      weeklyBudgetRon: serializer.fromJson<double?>(json['weeklyBudgetRon']),
      favoriteCuisinesJson: serializer.fromJson<String>(
        json['favoriteCuisinesJson'],
      ),
      dislikedCuisinesJson: serializer.fromJson<String>(
        json['dislikedCuisinesJson'],
      ),
      favoriteIngredientsJson: serializer.fromJson<String>(
        json['favoriteIngredientsJson'],
      ),
      dislikedIngredientsJson: serializer.fromJson<String>(
        json['dislikedIngredientsJson'],
      ),
      targetDailyKcal: serializer.fromJson<int?>(json['targetDailyKcal']),
      targetDailyProtein: serializer.fromJson<int?>(json['targetDailyProtein']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      notifSundayPlanEnabled: serializer.fromJson<bool>(
        json['notifSundayPlanEnabled'],
      ),
      notifSundayPlanHour: serializer.fromJson<int>(
        json['notifSundayPlanHour'],
      ),
      notifDefrostEnabled: serializer.fromJson<bool>(
        json['notifDefrostEnabled'],
      ),
      notifShoppingEnabled: serializer.fromJson<bool>(
        json['notifShoppingEnabled'],
      ),
      notifShoppingWeekday: serializer.fromJson<int>(
        json['notifShoppingWeekday'],
      ),
      notifExpiryDaysBefore: serializer.fromJson<int>(
        json['notifExpiryDaysBefore'],
      ),
      sex: serializer.fromJson<String>(json['sex']),
      age: serializer.fromJson<int>(json['age']),
      heightCm: serializer.fromJson<double>(json['heightCm']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      bodyFatPercent: serializer.fromJson<double?>(json['bodyFatPercent']),
      useKatchMcArdle: serializer.fromJson<bool>(json['useKatchMcArdle']),
      activityLevel: serializer.fromJson<String>(json['activityLevel']),
      gymWorkoutsPerWeek: serializer.fromJson<int>(json['gymWorkoutsPerWeek']),
      fitnessGoal: serializer.fromJson<String>(json['fitnessGoal']),
      weeklyRateKg: serializer.fromJson<double>(json['weeklyRateKg']),
      profileConfigured: serializer.fromJson<bool>(json['profileConfigured']),
      targetDailyCarbs: serializer.fromJson<int?>(json['targetDailyCarbs']),
      targetDailyFat: serializer.fromJson<int?>(json['targetDailyFat']),
      macroOverrideEnabled: serializer.fromJson<bool>(
        json['macroOverrideEnabled'],
      ),
      mealDistributionJson: serializer.fromJson<String>(
        json['mealDistributionJson'],
      ),
      postWorkoutMealType: serializer.fromJson<String?>(
        json['postWorkoutMealType'],
      ),
      eatingStyle: serializer.fromJson<String>(json['eatingStyle']),
      preferredFoodGroupsJson: serializer.fromJson<String>(
        json['preferredFoodGroupsJson'],
      ),
      dislikedCategoriesJson: serializer.fromJson<String>(
        json['dislikedCategoriesJson'],
      ),
      boostedTagsJson: serializer.fromJson<String>(json['boostedTagsJson']),
      penalizedTagsJson: serializer.fromJson<String>(json['penalizedTagsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'householdSize': serializer.toJson<int>(householdSize),
      'dietsJson': serializer.toJson<String>(dietsJson),
      'excludedAllergensJson': serializer.toJson<String>(excludedAllergensJson),
      'excludedIngredientsJson': serializer.toJson<String>(
        excludedIngredientsJson,
      ),
      'enabledMealTypesJson': serializer.toJson<String>(enabledMealTypesJson),
      'maxCookMinutesPerDay': serializer.toJson<int>(maxCookMinutesPerDay),
      'weeklyBudgetRon': serializer.toJson<double?>(weeklyBudgetRon),
      'favoriteCuisinesJson': serializer.toJson<String>(favoriteCuisinesJson),
      'dislikedCuisinesJson': serializer.toJson<String>(dislikedCuisinesJson),
      'favoriteIngredientsJson': serializer.toJson<String>(
        favoriteIngredientsJson,
      ),
      'dislikedIngredientsJson': serializer.toJson<String>(
        dislikedIngredientsJson,
      ),
      'targetDailyKcal': serializer.toJson<int?>(targetDailyKcal),
      'targetDailyProtein': serializer.toJson<int?>(targetDailyProtein),
      'themeMode': serializer.toJson<String>(themeMode),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'notifSundayPlanEnabled': serializer.toJson<bool>(notifSundayPlanEnabled),
      'notifSundayPlanHour': serializer.toJson<int>(notifSundayPlanHour),
      'notifDefrostEnabled': serializer.toJson<bool>(notifDefrostEnabled),
      'notifShoppingEnabled': serializer.toJson<bool>(notifShoppingEnabled),
      'notifShoppingWeekday': serializer.toJson<int>(notifShoppingWeekday),
      'notifExpiryDaysBefore': serializer.toJson<int>(notifExpiryDaysBefore),
      'sex': serializer.toJson<String>(sex),
      'age': serializer.toJson<int>(age),
      'heightCm': serializer.toJson<double>(heightCm),
      'weightKg': serializer.toJson<double>(weightKg),
      'bodyFatPercent': serializer.toJson<double?>(bodyFatPercent),
      'useKatchMcArdle': serializer.toJson<bool>(useKatchMcArdle),
      'activityLevel': serializer.toJson<String>(activityLevel),
      'gymWorkoutsPerWeek': serializer.toJson<int>(gymWorkoutsPerWeek),
      'fitnessGoal': serializer.toJson<String>(fitnessGoal),
      'weeklyRateKg': serializer.toJson<double>(weeklyRateKg),
      'profileConfigured': serializer.toJson<bool>(profileConfigured),
      'targetDailyCarbs': serializer.toJson<int?>(targetDailyCarbs),
      'targetDailyFat': serializer.toJson<int?>(targetDailyFat),
      'macroOverrideEnabled': serializer.toJson<bool>(macroOverrideEnabled),
      'mealDistributionJson': serializer.toJson<String>(mealDistributionJson),
      'postWorkoutMealType': serializer.toJson<String?>(postWorkoutMealType),
      'eatingStyle': serializer.toJson<String>(eatingStyle),
      'preferredFoodGroupsJson': serializer.toJson<String>(
        preferredFoodGroupsJson,
      ),
      'dislikedCategoriesJson': serializer.toJson<String>(
        dislikedCategoriesJson,
      ),
      'boostedTagsJson': serializer.toJson<String>(boostedTagsJson),
      'penalizedTagsJson': serializer.toJson<String>(penalizedTagsJson),
    };
  }

  UserPreferencesTableData copyWith({
    int? id,
    int? householdSize,
    String? dietsJson,
    String? excludedAllergensJson,
    String? excludedIngredientsJson,
    String? enabledMealTypesJson,
    int? maxCookMinutesPerDay,
    Value<double?> weeklyBudgetRon = const Value.absent(),
    String? favoriteCuisinesJson,
    String? dislikedCuisinesJson,
    String? favoriteIngredientsJson,
    String? dislikedIngredientsJson,
    Value<int?> targetDailyKcal = const Value.absent(),
    Value<int?> targetDailyProtein = const Value.absent(),
    String? themeMode,
    bool? onboardingCompleted,
    bool? notifSundayPlanEnabled,
    int? notifSundayPlanHour,
    bool? notifDefrostEnabled,
    bool? notifShoppingEnabled,
    int? notifShoppingWeekday,
    int? notifExpiryDaysBefore,
    String? sex,
    int? age,
    double? heightCm,
    double? weightKg,
    Value<double?> bodyFatPercent = const Value.absent(),
    bool? useKatchMcArdle,
    String? activityLevel,
    int? gymWorkoutsPerWeek,
    String? fitnessGoal,
    double? weeklyRateKg,
    bool? profileConfigured,
    Value<int?> targetDailyCarbs = const Value.absent(),
    Value<int?> targetDailyFat = const Value.absent(),
    bool? macroOverrideEnabled,
    String? mealDistributionJson,
    Value<String?> postWorkoutMealType = const Value.absent(),
    String? eatingStyle,
    String? preferredFoodGroupsJson,
    String? dislikedCategoriesJson,
    String? boostedTagsJson,
    String? penalizedTagsJson,
  }) => UserPreferencesTableData(
    id: id ?? this.id,
    householdSize: householdSize ?? this.householdSize,
    dietsJson: dietsJson ?? this.dietsJson,
    excludedAllergensJson: excludedAllergensJson ?? this.excludedAllergensJson,
    excludedIngredientsJson:
        excludedIngredientsJson ?? this.excludedIngredientsJson,
    enabledMealTypesJson: enabledMealTypesJson ?? this.enabledMealTypesJson,
    maxCookMinutesPerDay: maxCookMinutesPerDay ?? this.maxCookMinutesPerDay,
    weeklyBudgetRon: weeklyBudgetRon.present
        ? weeklyBudgetRon.value
        : this.weeklyBudgetRon,
    favoriteCuisinesJson: favoriteCuisinesJson ?? this.favoriteCuisinesJson,
    dislikedCuisinesJson: dislikedCuisinesJson ?? this.dislikedCuisinesJson,
    favoriteIngredientsJson:
        favoriteIngredientsJson ?? this.favoriteIngredientsJson,
    dislikedIngredientsJson:
        dislikedIngredientsJson ?? this.dislikedIngredientsJson,
    targetDailyKcal: targetDailyKcal.present
        ? targetDailyKcal.value
        : this.targetDailyKcal,
    targetDailyProtein: targetDailyProtein.present
        ? targetDailyProtein.value
        : this.targetDailyProtein,
    themeMode: themeMode ?? this.themeMode,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    notifSundayPlanEnabled:
        notifSundayPlanEnabled ?? this.notifSundayPlanEnabled,
    notifSundayPlanHour: notifSundayPlanHour ?? this.notifSundayPlanHour,
    notifDefrostEnabled: notifDefrostEnabled ?? this.notifDefrostEnabled,
    notifShoppingEnabled: notifShoppingEnabled ?? this.notifShoppingEnabled,
    notifShoppingWeekday: notifShoppingWeekday ?? this.notifShoppingWeekday,
    notifExpiryDaysBefore: notifExpiryDaysBefore ?? this.notifExpiryDaysBefore,
    sex: sex ?? this.sex,
    age: age ?? this.age,
    heightCm: heightCm ?? this.heightCm,
    weightKg: weightKg ?? this.weightKg,
    bodyFatPercent: bodyFatPercent.present
        ? bodyFatPercent.value
        : this.bodyFatPercent,
    useKatchMcArdle: useKatchMcArdle ?? this.useKatchMcArdle,
    activityLevel: activityLevel ?? this.activityLevel,
    gymWorkoutsPerWeek: gymWorkoutsPerWeek ?? this.gymWorkoutsPerWeek,
    fitnessGoal: fitnessGoal ?? this.fitnessGoal,
    weeklyRateKg: weeklyRateKg ?? this.weeklyRateKg,
    profileConfigured: profileConfigured ?? this.profileConfigured,
    targetDailyCarbs: targetDailyCarbs.present
        ? targetDailyCarbs.value
        : this.targetDailyCarbs,
    targetDailyFat: targetDailyFat.present
        ? targetDailyFat.value
        : this.targetDailyFat,
    macroOverrideEnabled: macroOverrideEnabled ?? this.macroOverrideEnabled,
    mealDistributionJson: mealDistributionJson ?? this.mealDistributionJson,
    postWorkoutMealType: postWorkoutMealType.present
        ? postWorkoutMealType.value
        : this.postWorkoutMealType,
    eatingStyle: eatingStyle ?? this.eatingStyle,
    preferredFoodGroupsJson:
        preferredFoodGroupsJson ?? this.preferredFoodGroupsJson,
    dislikedCategoriesJson:
        dislikedCategoriesJson ?? this.dislikedCategoriesJson,
    boostedTagsJson: boostedTagsJson ?? this.boostedTagsJson,
    penalizedTagsJson: penalizedTagsJson ?? this.penalizedTagsJson,
  );
  UserPreferencesTableData copyWithCompanion(
    UserPreferencesTableCompanion data,
  ) {
    return UserPreferencesTableData(
      id: data.id.present ? data.id.value : this.id,
      householdSize: data.householdSize.present
          ? data.householdSize.value
          : this.householdSize,
      dietsJson: data.dietsJson.present ? data.dietsJson.value : this.dietsJson,
      excludedAllergensJson: data.excludedAllergensJson.present
          ? data.excludedAllergensJson.value
          : this.excludedAllergensJson,
      excludedIngredientsJson: data.excludedIngredientsJson.present
          ? data.excludedIngredientsJson.value
          : this.excludedIngredientsJson,
      enabledMealTypesJson: data.enabledMealTypesJson.present
          ? data.enabledMealTypesJson.value
          : this.enabledMealTypesJson,
      maxCookMinutesPerDay: data.maxCookMinutesPerDay.present
          ? data.maxCookMinutesPerDay.value
          : this.maxCookMinutesPerDay,
      weeklyBudgetRon: data.weeklyBudgetRon.present
          ? data.weeklyBudgetRon.value
          : this.weeklyBudgetRon,
      favoriteCuisinesJson: data.favoriteCuisinesJson.present
          ? data.favoriteCuisinesJson.value
          : this.favoriteCuisinesJson,
      dislikedCuisinesJson: data.dislikedCuisinesJson.present
          ? data.dislikedCuisinesJson.value
          : this.dislikedCuisinesJson,
      favoriteIngredientsJson: data.favoriteIngredientsJson.present
          ? data.favoriteIngredientsJson.value
          : this.favoriteIngredientsJson,
      dislikedIngredientsJson: data.dislikedIngredientsJson.present
          ? data.dislikedIngredientsJson.value
          : this.dislikedIngredientsJson,
      targetDailyKcal: data.targetDailyKcal.present
          ? data.targetDailyKcal.value
          : this.targetDailyKcal,
      targetDailyProtein: data.targetDailyProtein.present
          ? data.targetDailyProtein.value
          : this.targetDailyProtein,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      notifSundayPlanEnabled: data.notifSundayPlanEnabled.present
          ? data.notifSundayPlanEnabled.value
          : this.notifSundayPlanEnabled,
      notifSundayPlanHour: data.notifSundayPlanHour.present
          ? data.notifSundayPlanHour.value
          : this.notifSundayPlanHour,
      notifDefrostEnabled: data.notifDefrostEnabled.present
          ? data.notifDefrostEnabled.value
          : this.notifDefrostEnabled,
      notifShoppingEnabled: data.notifShoppingEnabled.present
          ? data.notifShoppingEnabled.value
          : this.notifShoppingEnabled,
      notifShoppingWeekday: data.notifShoppingWeekday.present
          ? data.notifShoppingWeekday.value
          : this.notifShoppingWeekday,
      notifExpiryDaysBefore: data.notifExpiryDaysBefore.present
          ? data.notifExpiryDaysBefore.value
          : this.notifExpiryDaysBefore,
      sex: data.sex.present ? data.sex.value : this.sex,
      age: data.age.present ? data.age.value : this.age,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      bodyFatPercent: data.bodyFatPercent.present
          ? data.bodyFatPercent.value
          : this.bodyFatPercent,
      useKatchMcArdle: data.useKatchMcArdle.present
          ? data.useKatchMcArdle.value
          : this.useKatchMcArdle,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      gymWorkoutsPerWeek: data.gymWorkoutsPerWeek.present
          ? data.gymWorkoutsPerWeek.value
          : this.gymWorkoutsPerWeek,
      fitnessGoal: data.fitnessGoal.present
          ? data.fitnessGoal.value
          : this.fitnessGoal,
      weeklyRateKg: data.weeklyRateKg.present
          ? data.weeklyRateKg.value
          : this.weeklyRateKg,
      profileConfigured: data.profileConfigured.present
          ? data.profileConfigured.value
          : this.profileConfigured,
      targetDailyCarbs: data.targetDailyCarbs.present
          ? data.targetDailyCarbs.value
          : this.targetDailyCarbs,
      targetDailyFat: data.targetDailyFat.present
          ? data.targetDailyFat.value
          : this.targetDailyFat,
      macroOverrideEnabled: data.macroOverrideEnabled.present
          ? data.macroOverrideEnabled.value
          : this.macroOverrideEnabled,
      mealDistributionJson: data.mealDistributionJson.present
          ? data.mealDistributionJson.value
          : this.mealDistributionJson,
      postWorkoutMealType: data.postWorkoutMealType.present
          ? data.postWorkoutMealType.value
          : this.postWorkoutMealType,
      eatingStyle: data.eatingStyle.present
          ? data.eatingStyle.value
          : this.eatingStyle,
      preferredFoodGroupsJson: data.preferredFoodGroupsJson.present
          ? data.preferredFoodGroupsJson.value
          : this.preferredFoodGroupsJson,
      dislikedCategoriesJson: data.dislikedCategoriesJson.present
          ? data.dislikedCategoriesJson.value
          : this.dislikedCategoriesJson,
      boostedTagsJson: data.boostedTagsJson.present
          ? data.boostedTagsJson.value
          : this.boostedTagsJson,
      penalizedTagsJson: data.penalizedTagsJson.present
          ? data.penalizedTagsJson.value
          : this.penalizedTagsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesTableData(')
          ..write('id: $id, ')
          ..write('householdSize: $householdSize, ')
          ..write('dietsJson: $dietsJson, ')
          ..write('excludedAllergensJson: $excludedAllergensJson, ')
          ..write('excludedIngredientsJson: $excludedIngredientsJson, ')
          ..write('enabledMealTypesJson: $enabledMealTypesJson, ')
          ..write('maxCookMinutesPerDay: $maxCookMinutesPerDay, ')
          ..write('weeklyBudgetRon: $weeklyBudgetRon, ')
          ..write('favoriteCuisinesJson: $favoriteCuisinesJson, ')
          ..write('dislikedCuisinesJson: $dislikedCuisinesJson, ')
          ..write('favoriteIngredientsJson: $favoriteIngredientsJson, ')
          ..write('dislikedIngredientsJson: $dislikedIngredientsJson, ')
          ..write('targetDailyKcal: $targetDailyKcal, ')
          ..write('targetDailyProtein: $targetDailyProtein, ')
          ..write('themeMode: $themeMode, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('notifSundayPlanEnabled: $notifSundayPlanEnabled, ')
          ..write('notifSundayPlanHour: $notifSundayPlanHour, ')
          ..write('notifDefrostEnabled: $notifDefrostEnabled, ')
          ..write('notifShoppingEnabled: $notifShoppingEnabled, ')
          ..write('notifShoppingWeekday: $notifShoppingWeekday, ')
          ..write('notifExpiryDaysBefore: $notifExpiryDaysBefore, ')
          ..write('sex: $sex, ')
          ..write('age: $age, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('bodyFatPercent: $bodyFatPercent, ')
          ..write('useKatchMcArdle: $useKatchMcArdle, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('gymWorkoutsPerWeek: $gymWorkoutsPerWeek, ')
          ..write('fitnessGoal: $fitnessGoal, ')
          ..write('weeklyRateKg: $weeklyRateKg, ')
          ..write('profileConfigured: $profileConfigured, ')
          ..write('targetDailyCarbs: $targetDailyCarbs, ')
          ..write('targetDailyFat: $targetDailyFat, ')
          ..write('macroOverrideEnabled: $macroOverrideEnabled, ')
          ..write('mealDistributionJson: $mealDistributionJson, ')
          ..write('postWorkoutMealType: $postWorkoutMealType, ')
          ..write('eatingStyle: $eatingStyle, ')
          ..write('preferredFoodGroupsJson: $preferredFoodGroupsJson, ')
          ..write('dislikedCategoriesJson: $dislikedCategoriesJson, ')
          ..write('boostedTagsJson: $boostedTagsJson, ')
          ..write('penalizedTagsJson: $penalizedTagsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    householdSize,
    dietsJson,
    excludedAllergensJson,
    excludedIngredientsJson,
    enabledMealTypesJson,
    maxCookMinutesPerDay,
    weeklyBudgetRon,
    favoriteCuisinesJson,
    dislikedCuisinesJson,
    favoriteIngredientsJson,
    dislikedIngredientsJson,
    targetDailyKcal,
    targetDailyProtein,
    themeMode,
    onboardingCompleted,
    notifSundayPlanEnabled,
    notifSundayPlanHour,
    notifDefrostEnabled,
    notifShoppingEnabled,
    notifShoppingWeekday,
    notifExpiryDaysBefore,
    sex,
    age,
    heightCm,
    weightKg,
    bodyFatPercent,
    useKatchMcArdle,
    activityLevel,
    gymWorkoutsPerWeek,
    fitnessGoal,
    weeklyRateKg,
    profileConfigured,
    targetDailyCarbs,
    targetDailyFat,
    macroOverrideEnabled,
    mealDistributionJson,
    postWorkoutMealType,
    eatingStyle,
    preferredFoodGroupsJson,
    dislikedCategoriesJson,
    boostedTagsJson,
    penalizedTagsJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPreferencesTableData &&
          other.id == this.id &&
          other.householdSize == this.householdSize &&
          other.dietsJson == this.dietsJson &&
          other.excludedAllergensJson == this.excludedAllergensJson &&
          other.excludedIngredientsJson == this.excludedIngredientsJson &&
          other.enabledMealTypesJson == this.enabledMealTypesJson &&
          other.maxCookMinutesPerDay == this.maxCookMinutesPerDay &&
          other.weeklyBudgetRon == this.weeklyBudgetRon &&
          other.favoriteCuisinesJson == this.favoriteCuisinesJson &&
          other.dislikedCuisinesJson == this.dislikedCuisinesJson &&
          other.favoriteIngredientsJson == this.favoriteIngredientsJson &&
          other.dislikedIngredientsJson == this.dislikedIngredientsJson &&
          other.targetDailyKcal == this.targetDailyKcal &&
          other.targetDailyProtein == this.targetDailyProtein &&
          other.themeMode == this.themeMode &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.notifSundayPlanEnabled == this.notifSundayPlanEnabled &&
          other.notifSundayPlanHour == this.notifSundayPlanHour &&
          other.notifDefrostEnabled == this.notifDefrostEnabled &&
          other.notifShoppingEnabled == this.notifShoppingEnabled &&
          other.notifShoppingWeekday == this.notifShoppingWeekday &&
          other.notifExpiryDaysBefore == this.notifExpiryDaysBefore &&
          other.sex == this.sex &&
          other.age == this.age &&
          other.heightCm == this.heightCm &&
          other.weightKg == this.weightKg &&
          other.bodyFatPercent == this.bodyFatPercent &&
          other.useKatchMcArdle == this.useKatchMcArdle &&
          other.activityLevel == this.activityLevel &&
          other.gymWorkoutsPerWeek == this.gymWorkoutsPerWeek &&
          other.fitnessGoal == this.fitnessGoal &&
          other.weeklyRateKg == this.weeklyRateKg &&
          other.profileConfigured == this.profileConfigured &&
          other.targetDailyCarbs == this.targetDailyCarbs &&
          other.targetDailyFat == this.targetDailyFat &&
          other.macroOverrideEnabled == this.macroOverrideEnabled &&
          other.mealDistributionJson == this.mealDistributionJson &&
          other.postWorkoutMealType == this.postWorkoutMealType &&
          other.eatingStyle == this.eatingStyle &&
          other.preferredFoodGroupsJson == this.preferredFoodGroupsJson &&
          other.dislikedCategoriesJson == this.dislikedCategoriesJson &&
          other.boostedTagsJson == this.boostedTagsJson &&
          other.penalizedTagsJson == this.penalizedTagsJson);
}

class UserPreferencesTableCompanion
    extends UpdateCompanion<UserPreferencesTableData> {
  final Value<int> id;
  final Value<int> householdSize;
  final Value<String> dietsJson;
  final Value<String> excludedAllergensJson;
  final Value<String> excludedIngredientsJson;
  final Value<String> enabledMealTypesJson;
  final Value<int> maxCookMinutesPerDay;
  final Value<double?> weeklyBudgetRon;
  final Value<String> favoriteCuisinesJson;
  final Value<String> dislikedCuisinesJson;
  final Value<String> favoriteIngredientsJson;
  final Value<String> dislikedIngredientsJson;
  final Value<int?> targetDailyKcal;
  final Value<int?> targetDailyProtein;
  final Value<String> themeMode;
  final Value<bool> onboardingCompleted;
  final Value<bool> notifSundayPlanEnabled;
  final Value<int> notifSundayPlanHour;
  final Value<bool> notifDefrostEnabled;
  final Value<bool> notifShoppingEnabled;
  final Value<int> notifShoppingWeekday;
  final Value<int> notifExpiryDaysBefore;
  final Value<String> sex;
  final Value<int> age;
  final Value<double> heightCm;
  final Value<double> weightKg;
  final Value<double?> bodyFatPercent;
  final Value<bool> useKatchMcArdle;
  final Value<String> activityLevel;
  final Value<int> gymWorkoutsPerWeek;
  final Value<String> fitnessGoal;
  final Value<double> weeklyRateKg;
  final Value<bool> profileConfigured;
  final Value<int?> targetDailyCarbs;
  final Value<int?> targetDailyFat;
  final Value<bool> macroOverrideEnabled;
  final Value<String> mealDistributionJson;
  final Value<String?> postWorkoutMealType;
  final Value<String> eatingStyle;
  final Value<String> preferredFoodGroupsJson;
  final Value<String> dislikedCategoriesJson;
  final Value<String> boostedTagsJson;
  final Value<String> penalizedTagsJson;
  const UserPreferencesTableCompanion({
    this.id = const Value.absent(),
    this.householdSize = const Value.absent(),
    this.dietsJson = const Value.absent(),
    this.excludedAllergensJson = const Value.absent(),
    this.excludedIngredientsJson = const Value.absent(),
    this.enabledMealTypesJson = const Value.absent(),
    this.maxCookMinutesPerDay = const Value.absent(),
    this.weeklyBudgetRon = const Value.absent(),
    this.favoriteCuisinesJson = const Value.absent(),
    this.dislikedCuisinesJson = const Value.absent(),
    this.favoriteIngredientsJson = const Value.absent(),
    this.dislikedIngredientsJson = const Value.absent(),
    this.targetDailyKcal = const Value.absent(),
    this.targetDailyProtein = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.notifSundayPlanEnabled = const Value.absent(),
    this.notifSundayPlanHour = const Value.absent(),
    this.notifDefrostEnabled = const Value.absent(),
    this.notifShoppingEnabled = const Value.absent(),
    this.notifShoppingWeekday = const Value.absent(),
    this.notifExpiryDaysBefore = const Value.absent(),
    this.sex = const Value.absent(),
    this.age = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.bodyFatPercent = const Value.absent(),
    this.useKatchMcArdle = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.gymWorkoutsPerWeek = const Value.absent(),
    this.fitnessGoal = const Value.absent(),
    this.weeklyRateKg = const Value.absent(),
    this.profileConfigured = const Value.absent(),
    this.targetDailyCarbs = const Value.absent(),
    this.targetDailyFat = const Value.absent(),
    this.macroOverrideEnabled = const Value.absent(),
    this.mealDistributionJson = const Value.absent(),
    this.postWorkoutMealType = const Value.absent(),
    this.eatingStyle = const Value.absent(),
    this.preferredFoodGroupsJson = const Value.absent(),
    this.dislikedCategoriesJson = const Value.absent(),
    this.boostedTagsJson = const Value.absent(),
    this.penalizedTagsJson = const Value.absent(),
  });
  UserPreferencesTableCompanion.insert({
    this.id = const Value.absent(),
    this.householdSize = const Value.absent(),
    this.dietsJson = const Value.absent(),
    this.excludedAllergensJson = const Value.absent(),
    this.excludedIngredientsJson = const Value.absent(),
    this.enabledMealTypesJson = const Value.absent(),
    this.maxCookMinutesPerDay = const Value.absent(),
    this.weeklyBudgetRon = const Value.absent(),
    this.favoriteCuisinesJson = const Value.absent(),
    this.dislikedCuisinesJson = const Value.absent(),
    this.favoriteIngredientsJson = const Value.absent(),
    this.dislikedIngredientsJson = const Value.absent(),
    this.targetDailyKcal = const Value.absent(),
    this.targetDailyProtein = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.notifSundayPlanEnabled = const Value.absent(),
    this.notifSundayPlanHour = const Value.absent(),
    this.notifDefrostEnabled = const Value.absent(),
    this.notifShoppingEnabled = const Value.absent(),
    this.notifShoppingWeekday = const Value.absent(),
    this.notifExpiryDaysBefore = const Value.absent(),
    this.sex = const Value.absent(),
    this.age = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.bodyFatPercent = const Value.absent(),
    this.useKatchMcArdle = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.gymWorkoutsPerWeek = const Value.absent(),
    this.fitnessGoal = const Value.absent(),
    this.weeklyRateKg = const Value.absent(),
    this.profileConfigured = const Value.absent(),
    this.targetDailyCarbs = const Value.absent(),
    this.targetDailyFat = const Value.absent(),
    this.macroOverrideEnabled = const Value.absent(),
    this.mealDistributionJson = const Value.absent(),
    this.postWorkoutMealType = const Value.absent(),
    this.eatingStyle = const Value.absent(),
    this.preferredFoodGroupsJson = const Value.absent(),
    this.dislikedCategoriesJson = const Value.absent(),
    this.boostedTagsJson = const Value.absent(),
    this.penalizedTagsJson = const Value.absent(),
  });
  static Insertable<UserPreferencesTableData> custom({
    Expression<int>? id,
    Expression<int>? householdSize,
    Expression<String>? dietsJson,
    Expression<String>? excludedAllergensJson,
    Expression<String>? excludedIngredientsJson,
    Expression<String>? enabledMealTypesJson,
    Expression<int>? maxCookMinutesPerDay,
    Expression<double>? weeklyBudgetRon,
    Expression<String>? favoriteCuisinesJson,
    Expression<String>? dislikedCuisinesJson,
    Expression<String>? favoriteIngredientsJson,
    Expression<String>? dislikedIngredientsJson,
    Expression<int>? targetDailyKcal,
    Expression<int>? targetDailyProtein,
    Expression<String>? themeMode,
    Expression<bool>? onboardingCompleted,
    Expression<bool>? notifSundayPlanEnabled,
    Expression<int>? notifSundayPlanHour,
    Expression<bool>? notifDefrostEnabled,
    Expression<bool>? notifShoppingEnabled,
    Expression<int>? notifShoppingWeekday,
    Expression<int>? notifExpiryDaysBefore,
    Expression<String>? sex,
    Expression<int>? age,
    Expression<double>? heightCm,
    Expression<double>? weightKg,
    Expression<double>? bodyFatPercent,
    Expression<bool>? useKatchMcArdle,
    Expression<String>? activityLevel,
    Expression<int>? gymWorkoutsPerWeek,
    Expression<String>? fitnessGoal,
    Expression<double>? weeklyRateKg,
    Expression<bool>? profileConfigured,
    Expression<int>? targetDailyCarbs,
    Expression<int>? targetDailyFat,
    Expression<bool>? macroOverrideEnabled,
    Expression<String>? mealDistributionJson,
    Expression<String>? postWorkoutMealType,
    Expression<String>? eatingStyle,
    Expression<String>? preferredFoodGroupsJson,
    Expression<String>? dislikedCategoriesJson,
    Expression<String>? boostedTagsJson,
    Expression<String>? penalizedTagsJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (householdSize != null) 'household_size': householdSize,
      if (dietsJson != null) 'diets_json': dietsJson,
      if (excludedAllergensJson != null)
        'excluded_allergens_json': excludedAllergensJson,
      if (excludedIngredientsJson != null)
        'excluded_ingredients_json': excludedIngredientsJson,
      if (enabledMealTypesJson != null)
        'enabled_meal_types_json': enabledMealTypesJson,
      if (maxCookMinutesPerDay != null)
        'max_cook_minutes_per_day': maxCookMinutesPerDay,
      if (weeklyBudgetRon != null) 'weekly_budget_ron': weeklyBudgetRon,
      if (favoriteCuisinesJson != null)
        'favorite_cuisines_json': favoriteCuisinesJson,
      if (dislikedCuisinesJson != null)
        'disliked_cuisines_json': dislikedCuisinesJson,
      if (favoriteIngredientsJson != null)
        'favorite_ingredients_json': favoriteIngredientsJson,
      if (dislikedIngredientsJson != null)
        'disliked_ingredients_json': dislikedIngredientsJson,
      if (targetDailyKcal != null) 'target_daily_kcal': targetDailyKcal,
      if (targetDailyProtein != null)
        'target_daily_protein': targetDailyProtein,
      if (themeMode != null) 'theme_mode': themeMode,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (notifSundayPlanEnabled != null)
        'notif_sunday_plan_enabled': notifSundayPlanEnabled,
      if (notifSundayPlanHour != null)
        'notif_sunday_plan_hour': notifSundayPlanHour,
      if (notifDefrostEnabled != null)
        'notif_defrost_enabled': notifDefrostEnabled,
      if (notifShoppingEnabled != null)
        'notif_shopping_enabled': notifShoppingEnabled,
      if (notifShoppingWeekday != null)
        'notif_shopping_weekday': notifShoppingWeekday,
      if (notifExpiryDaysBefore != null)
        'notif_expiry_days_before': notifExpiryDaysBefore,
      if (sex != null) 'sex': sex,
      if (age != null) 'age': age,
      if (heightCm != null) 'height_cm': heightCm,
      if (weightKg != null) 'weight_kg': weightKg,
      if (bodyFatPercent != null) 'body_fat_percent': bodyFatPercent,
      if (useKatchMcArdle != null) 'use_katch_mc_ardle': useKatchMcArdle,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (gymWorkoutsPerWeek != null)
        'gym_workouts_per_week': gymWorkoutsPerWeek,
      if (fitnessGoal != null) 'fitness_goal': fitnessGoal,
      if (weeklyRateKg != null) 'weekly_rate_kg': weeklyRateKg,
      if (profileConfigured != null) 'profile_configured': profileConfigured,
      if (targetDailyCarbs != null) 'target_daily_carbs': targetDailyCarbs,
      if (targetDailyFat != null) 'target_daily_fat': targetDailyFat,
      if (macroOverrideEnabled != null)
        'macro_override_enabled': macroOverrideEnabled,
      if (mealDistributionJson != null)
        'meal_distribution_json': mealDistributionJson,
      if (postWorkoutMealType != null)
        'post_workout_meal_type': postWorkoutMealType,
      if (eatingStyle != null) 'eating_style': eatingStyle,
      if (preferredFoodGroupsJson != null)
        'preferred_food_groups_json': preferredFoodGroupsJson,
      if (dislikedCategoriesJson != null)
        'disliked_categories_json': dislikedCategoriesJson,
      if (boostedTagsJson != null) 'boosted_tags_json': boostedTagsJson,
      if (penalizedTagsJson != null) 'penalized_tags_json': penalizedTagsJson,
    });
  }

  UserPreferencesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? householdSize,
    Value<String>? dietsJson,
    Value<String>? excludedAllergensJson,
    Value<String>? excludedIngredientsJson,
    Value<String>? enabledMealTypesJson,
    Value<int>? maxCookMinutesPerDay,
    Value<double?>? weeklyBudgetRon,
    Value<String>? favoriteCuisinesJson,
    Value<String>? dislikedCuisinesJson,
    Value<String>? favoriteIngredientsJson,
    Value<String>? dislikedIngredientsJson,
    Value<int?>? targetDailyKcal,
    Value<int?>? targetDailyProtein,
    Value<String>? themeMode,
    Value<bool>? onboardingCompleted,
    Value<bool>? notifSundayPlanEnabled,
    Value<int>? notifSundayPlanHour,
    Value<bool>? notifDefrostEnabled,
    Value<bool>? notifShoppingEnabled,
    Value<int>? notifShoppingWeekday,
    Value<int>? notifExpiryDaysBefore,
    Value<String>? sex,
    Value<int>? age,
    Value<double>? heightCm,
    Value<double>? weightKg,
    Value<double?>? bodyFatPercent,
    Value<bool>? useKatchMcArdle,
    Value<String>? activityLevel,
    Value<int>? gymWorkoutsPerWeek,
    Value<String>? fitnessGoal,
    Value<double>? weeklyRateKg,
    Value<bool>? profileConfigured,
    Value<int?>? targetDailyCarbs,
    Value<int?>? targetDailyFat,
    Value<bool>? macroOverrideEnabled,
    Value<String>? mealDistributionJson,
    Value<String?>? postWorkoutMealType,
    Value<String>? eatingStyle,
    Value<String>? preferredFoodGroupsJson,
    Value<String>? dislikedCategoriesJson,
    Value<String>? boostedTagsJson,
    Value<String>? penalizedTagsJson,
  }) {
    return UserPreferencesTableCompanion(
      id: id ?? this.id,
      householdSize: householdSize ?? this.householdSize,
      dietsJson: dietsJson ?? this.dietsJson,
      excludedAllergensJson:
          excludedAllergensJson ?? this.excludedAllergensJson,
      excludedIngredientsJson:
          excludedIngredientsJson ?? this.excludedIngredientsJson,
      enabledMealTypesJson: enabledMealTypesJson ?? this.enabledMealTypesJson,
      maxCookMinutesPerDay: maxCookMinutesPerDay ?? this.maxCookMinutesPerDay,
      weeklyBudgetRon: weeklyBudgetRon ?? this.weeklyBudgetRon,
      favoriteCuisinesJson: favoriteCuisinesJson ?? this.favoriteCuisinesJson,
      dislikedCuisinesJson: dislikedCuisinesJson ?? this.dislikedCuisinesJson,
      favoriteIngredientsJson:
          favoriteIngredientsJson ?? this.favoriteIngredientsJson,
      dislikedIngredientsJson:
          dislikedIngredientsJson ?? this.dislikedIngredientsJson,
      targetDailyKcal: targetDailyKcal ?? this.targetDailyKcal,
      targetDailyProtein: targetDailyProtein ?? this.targetDailyProtein,
      themeMode: themeMode ?? this.themeMode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      notifSundayPlanEnabled:
          notifSundayPlanEnabled ?? this.notifSundayPlanEnabled,
      notifSundayPlanHour: notifSundayPlanHour ?? this.notifSundayPlanHour,
      notifDefrostEnabled: notifDefrostEnabled ?? this.notifDefrostEnabled,
      notifShoppingEnabled: notifShoppingEnabled ?? this.notifShoppingEnabled,
      notifShoppingWeekday: notifShoppingWeekday ?? this.notifShoppingWeekday,
      notifExpiryDaysBefore:
          notifExpiryDaysBefore ?? this.notifExpiryDaysBefore,
      sex: sex ?? this.sex,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      bodyFatPercent: bodyFatPercent ?? this.bodyFatPercent,
      useKatchMcArdle: useKatchMcArdle ?? this.useKatchMcArdle,
      activityLevel: activityLevel ?? this.activityLevel,
      gymWorkoutsPerWeek: gymWorkoutsPerWeek ?? this.gymWorkoutsPerWeek,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      weeklyRateKg: weeklyRateKg ?? this.weeklyRateKg,
      profileConfigured: profileConfigured ?? this.profileConfigured,
      targetDailyCarbs: targetDailyCarbs ?? this.targetDailyCarbs,
      targetDailyFat: targetDailyFat ?? this.targetDailyFat,
      macroOverrideEnabled: macroOverrideEnabled ?? this.macroOverrideEnabled,
      mealDistributionJson: mealDistributionJson ?? this.mealDistributionJson,
      postWorkoutMealType: postWorkoutMealType ?? this.postWorkoutMealType,
      eatingStyle: eatingStyle ?? this.eatingStyle,
      preferredFoodGroupsJson:
          preferredFoodGroupsJson ?? this.preferredFoodGroupsJson,
      dislikedCategoriesJson:
          dislikedCategoriesJson ?? this.dislikedCategoriesJson,
      boostedTagsJson: boostedTagsJson ?? this.boostedTagsJson,
      penalizedTagsJson: penalizedTagsJson ?? this.penalizedTagsJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (householdSize.present) {
      map['household_size'] = Variable<int>(householdSize.value);
    }
    if (dietsJson.present) {
      map['diets_json'] = Variable<String>(dietsJson.value);
    }
    if (excludedAllergensJson.present) {
      map['excluded_allergens_json'] = Variable<String>(
        excludedAllergensJson.value,
      );
    }
    if (excludedIngredientsJson.present) {
      map['excluded_ingredients_json'] = Variable<String>(
        excludedIngredientsJson.value,
      );
    }
    if (enabledMealTypesJson.present) {
      map['enabled_meal_types_json'] = Variable<String>(
        enabledMealTypesJson.value,
      );
    }
    if (maxCookMinutesPerDay.present) {
      map['max_cook_minutes_per_day'] = Variable<int>(
        maxCookMinutesPerDay.value,
      );
    }
    if (weeklyBudgetRon.present) {
      map['weekly_budget_ron'] = Variable<double>(weeklyBudgetRon.value);
    }
    if (favoriteCuisinesJson.present) {
      map['favorite_cuisines_json'] = Variable<String>(
        favoriteCuisinesJson.value,
      );
    }
    if (dislikedCuisinesJson.present) {
      map['disliked_cuisines_json'] = Variable<String>(
        dislikedCuisinesJson.value,
      );
    }
    if (favoriteIngredientsJson.present) {
      map['favorite_ingredients_json'] = Variable<String>(
        favoriteIngredientsJson.value,
      );
    }
    if (dislikedIngredientsJson.present) {
      map['disliked_ingredients_json'] = Variable<String>(
        dislikedIngredientsJson.value,
      );
    }
    if (targetDailyKcal.present) {
      map['target_daily_kcal'] = Variable<int>(targetDailyKcal.value);
    }
    if (targetDailyProtein.present) {
      map['target_daily_protein'] = Variable<int>(targetDailyProtein.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (notifSundayPlanEnabled.present) {
      map['notif_sunday_plan_enabled'] = Variable<bool>(
        notifSundayPlanEnabled.value,
      );
    }
    if (notifSundayPlanHour.present) {
      map['notif_sunday_plan_hour'] = Variable<int>(notifSundayPlanHour.value);
    }
    if (notifDefrostEnabled.present) {
      map['notif_defrost_enabled'] = Variable<bool>(notifDefrostEnabled.value);
    }
    if (notifShoppingEnabled.present) {
      map['notif_shopping_enabled'] = Variable<bool>(
        notifShoppingEnabled.value,
      );
    }
    if (notifShoppingWeekday.present) {
      map['notif_shopping_weekday'] = Variable<int>(notifShoppingWeekday.value);
    }
    if (notifExpiryDaysBefore.present) {
      map['notif_expiry_days_before'] = Variable<int>(
        notifExpiryDaysBefore.value,
      );
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (bodyFatPercent.present) {
      map['body_fat_percent'] = Variable<double>(bodyFatPercent.value);
    }
    if (useKatchMcArdle.present) {
      map['use_katch_mc_ardle'] = Variable<bool>(useKatchMcArdle.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (gymWorkoutsPerWeek.present) {
      map['gym_workouts_per_week'] = Variable<int>(gymWorkoutsPerWeek.value);
    }
    if (fitnessGoal.present) {
      map['fitness_goal'] = Variable<String>(fitnessGoal.value);
    }
    if (weeklyRateKg.present) {
      map['weekly_rate_kg'] = Variable<double>(weeklyRateKg.value);
    }
    if (profileConfigured.present) {
      map['profile_configured'] = Variable<bool>(profileConfigured.value);
    }
    if (targetDailyCarbs.present) {
      map['target_daily_carbs'] = Variable<int>(targetDailyCarbs.value);
    }
    if (targetDailyFat.present) {
      map['target_daily_fat'] = Variable<int>(targetDailyFat.value);
    }
    if (macroOverrideEnabled.present) {
      map['macro_override_enabled'] = Variable<bool>(
        macroOverrideEnabled.value,
      );
    }
    if (mealDistributionJson.present) {
      map['meal_distribution_json'] = Variable<String>(
        mealDistributionJson.value,
      );
    }
    if (postWorkoutMealType.present) {
      map['post_workout_meal_type'] = Variable<String>(
        postWorkoutMealType.value,
      );
    }
    if (eatingStyle.present) {
      map['eating_style'] = Variable<String>(eatingStyle.value);
    }
    if (preferredFoodGroupsJson.present) {
      map['preferred_food_groups_json'] = Variable<String>(
        preferredFoodGroupsJson.value,
      );
    }
    if (dislikedCategoriesJson.present) {
      map['disliked_categories_json'] = Variable<String>(
        dislikedCategoriesJson.value,
      );
    }
    if (boostedTagsJson.present) {
      map['boosted_tags_json'] = Variable<String>(boostedTagsJson.value);
    }
    if (penalizedTagsJson.present) {
      map['penalized_tags_json'] = Variable<String>(penalizedTagsJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesTableCompanion(')
          ..write('id: $id, ')
          ..write('householdSize: $householdSize, ')
          ..write('dietsJson: $dietsJson, ')
          ..write('excludedAllergensJson: $excludedAllergensJson, ')
          ..write('excludedIngredientsJson: $excludedIngredientsJson, ')
          ..write('enabledMealTypesJson: $enabledMealTypesJson, ')
          ..write('maxCookMinutesPerDay: $maxCookMinutesPerDay, ')
          ..write('weeklyBudgetRon: $weeklyBudgetRon, ')
          ..write('favoriteCuisinesJson: $favoriteCuisinesJson, ')
          ..write('dislikedCuisinesJson: $dislikedCuisinesJson, ')
          ..write('favoriteIngredientsJson: $favoriteIngredientsJson, ')
          ..write('dislikedIngredientsJson: $dislikedIngredientsJson, ')
          ..write('targetDailyKcal: $targetDailyKcal, ')
          ..write('targetDailyProtein: $targetDailyProtein, ')
          ..write('themeMode: $themeMode, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('notifSundayPlanEnabled: $notifSundayPlanEnabled, ')
          ..write('notifSundayPlanHour: $notifSundayPlanHour, ')
          ..write('notifDefrostEnabled: $notifDefrostEnabled, ')
          ..write('notifShoppingEnabled: $notifShoppingEnabled, ')
          ..write('notifShoppingWeekday: $notifShoppingWeekday, ')
          ..write('notifExpiryDaysBefore: $notifExpiryDaysBefore, ')
          ..write('sex: $sex, ')
          ..write('age: $age, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('bodyFatPercent: $bodyFatPercent, ')
          ..write('useKatchMcArdle: $useKatchMcArdle, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('gymWorkoutsPerWeek: $gymWorkoutsPerWeek, ')
          ..write('fitnessGoal: $fitnessGoal, ')
          ..write('weeklyRateKg: $weeklyRateKg, ')
          ..write('profileConfigured: $profileConfigured, ')
          ..write('targetDailyCarbs: $targetDailyCarbs, ')
          ..write('targetDailyFat: $targetDailyFat, ')
          ..write('macroOverrideEnabled: $macroOverrideEnabled, ')
          ..write('mealDistributionJson: $mealDistributionJson, ')
          ..write('postWorkoutMealType: $postWorkoutMealType, ')
          ..write('eatingStyle: $eatingStyle, ')
          ..write('preferredFoodGroupsJson: $preferredFoodGroupsJson, ')
          ..write('dislikedCategoriesJson: $dislikedCategoriesJson, ')
          ..write('boostedTagsJson: $boostedTagsJson, ')
          ..write('penalizedTagsJson: $penalizedTagsJson')
          ..write(')'))
        .toString();
  }
}

class $CookingHistoryEntriesTable extends CookingHistoryEntries
    with TableInfo<$CookingHistoryEntriesTable, CookingHistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CookingHistoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _cookedAtMeta = const VerificationMeta(
    'cookedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cookedAt = GeneratedColumn<DateTime>(
    'cooked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    cookedAt,
    servings,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cooking_history_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CookingHistoryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('cooked_at')) {
      context.handle(
        _cookedAtMeta,
        cookedAt.isAcceptableOrUnknown(data['cooked_at']!, _cookedAtMeta),
      );
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CookingHistoryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CookingHistoryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      cookedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cooked_at'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CookingHistoryEntriesTable createAlias(String alias) {
    return $CookingHistoryEntriesTable(attachedDatabase, alias);
  }
}

class CookingHistoryEntry extends DataClass
    implements Insertable<CookingHistoryEntry> {
  final int id;
  final String recipeId;
  final DateTime cookedAt;
  final int servings;
  final String? notes;
  const CookingHistoryEntry({
    required this.id,
    required this.recipeId,
    required this.cookedAt,
    required this.servings,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['cooked_at'] = Variable<DateTime>(cookedAt);
    map['servings'] = Variable<int>(servings);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CookingHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return CookingHistoryEntriesCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      cookedAt: Value(cookedAt),
      servings: Value(servings),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory CookingHistoryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CookingHistoryEntry(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      cookedAt: serializer.fromJson<DateTime>(json['cookedAt']),
      servings: serializer.fromJson<int>(json['servings']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'cookedAt': serializer.toJson<DateTime>(cookedAt),
      'servings': serializer.toJson<int>(servings),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  CookingHistoryEntry copyWith({
    int? id,
    String? recipeId,
    DateTime? cookedAt,
    int? servings,
    Value<String?> notes = const Value.absent(),
  }) => CookingHistoryEntry(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    cookedAt: cookedAt ?? this.cookedAt,
    servings: servings ?? this.servings,
    notes: notes.present ? notes.value : this.notes,
  );
  CookingHistoryEntry copyWithCompanion(CookingHistoryEntriesCompanion data) {
    return CookingHistoryEntry(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      cookedAt: data.cookedAt.present ? data.cookedAt.value : this.cookedAt,
      servings: data.servings.present ? data.servings.value : this.servings,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CookingHistoryEntry(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('cookedAt: $cookedAt, ')
          ..write('servings: $servings, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recipeId, cookedAt, servings, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CookingHistoryEntry &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.cookedAt == this.cookedAt &&
          other.servings == this.servings &&
          other.notes == this.notes);
}

class CookingHistoryEntriesCompanion
    extends UpdateCompanion<CookingHistoryEntry> {
  final Value<int> id;
  final Value<String> recipeId;
  final Value<DateTime> cookedAt;
  final Value<int> servings;
  final Value<String?> notes;
  const CookingHistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.cookedAt = const Value.absent(),
    this.servings = const Value.absent(),
    this.notes = const Value.absent(),
  });
  CookingHistoryEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String recipeId,
    this.cookedAt = const Value.absent(),
    this.servings = const Value.absent(),
    this.notes = const Value.absent(),
  }) : recipeId = Value(recipeId);
  static Insertable<CookingHistoryEntry> custom({
    Expression<int>? id,
    Expression<String>? recipeId,
    Expression<DateTime>? cookedAt,
    Expression<int>? servings,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (cookedAt != null) 'cooked_at': cookedAt,
      if (servings != null) 'servings': servings,
      if (notes != null) 'notes': notes,
    });
  }

  CookingHistoryEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? recipeId,
    Value<DateTime>? cookedAt,
    Value<int>? servings,
    Value<String?>? notes,
  }) {
    return CookingHistoryEntriesCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      cookedAt: cookedAt ?? this.cookedAt,
      servings: servings ?? this.servings,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (cookedAt.present) {
      map['cooked_at'] = Variable<DateTime>(cookedAt.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CookingHistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('cookedAt: $cookedAt, ')
          ..write('servings: $servings, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $WeightLogsTable extends WeightLogs
    with TableInfo<$WeightLogsTable, WeightLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyFatPercentMeta = const VerificationMeta(
    'bodyFatPercent',
  );
  @override
  late final GeneratedColumn<double> bodyFatPercent = GeneratedColumn<double>(
    'body_fat_percent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    weightKg,
    bodyFatPercent,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('body_fat_percent')) {
      context.handle(
        _bodyFatPercentMeta,
        bodyFatPercent.isAcceptableOrUnknown(
          data['body_fat_percent']!,
          _bodyFatPercentMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      bodyFatPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_fat_percent'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $WeightLogsTable createAlias(String alias) {
    return $WeightLogsTable(attachedDatabase, alias);
  }
}

class WeightLog extends DataClass implements Insertable<WeightLog> {
  final int id;
  final DateTime date;
  final double weightKg;
  final double? bodyFatPercent;
  final String? notes;
  const WeightLog({
    required this.id,
    required this.date,
    required this.weightKg,
    this.bodyFatPercent,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['weight_kg'] = Variable<double>(weightKg);
    if (!nullToAbsent || bodyFatPercent != null) {
      map['body_fat_percent'] = Variable<double>(bodyFatPercent);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  WeightLogsCompanion toCompanion(bool nullToAbsent) {
    return WeightLogsCompanion(
      id: Value(id),
      date: Value(date),
      weightKg: Value(weightKg),
      bodyFatPercent: bodyFatPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyFatPercent),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory WeightLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightLog(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      bodyFatPercent: serializer.fromJson<double?>(json['bodyFatPercent']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'weightKg': serializer.toJson<double>(weightKg),
      'bodyFatPercent': serializer.toJson<double?>(bodyFatPercent),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  WeightLog copyWith({
    int? id,
    DateTime? date,
    double? weightKg,
    Value<double?> bodyFatPercent = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => WeightLog(
    id: id ?? this.id,
    date: date ?? this.date,
    weightKg: weightKg ?? this.weightKg,
    bodyFatPercent: bodyFatPercent.present
        ? bodyFatPercent.value
        : this.bodyFatPercent,
    notes: notes.present ? notes.value : this.notes,
  );
  WeightLog copyWithCompanion(WeightLogsCompanion data) {
    return WeightLog(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      bodyFatPercent: data.bodyFatPercent.present
          ? data.bodyFatPercent.value
          : this.bodyFatPercent,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightLog(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('weightKg: $weightKg, ')
          ..write('bodyFatPercent: $bodyFatPercent, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, weightKg, bodyFatPercent, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightLog &&
          other.id == this.id &&
          other.date == this.date &&
          other.weightKg == this.weightKg &&
          other.bodyFatPercent == this.bodyFatPercent &&
          other.notes == this.notes);
}

class WeightLogsCompanion extends UpdateCompanion<WeightLog> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<double> weightKg;
  final Value<double?> bodyFatPercent;
  final Value<String?> notes;
  const WeightLogsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.bodyFatPercent = const Value.absent(),
    this.notes = const Value.absent(),
  });
  WeightLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required double weightKg,
    this.bodyFatPercent = const Value.absent(),
    this.notes = const Value.absent(),
  }) : date = Value(date),
       weightKg = Value(weightKg);
  static Insertable<WeightLog> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<double>? weightKg,
    Expression<double>? bodyFatPercent,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (weightKg != null) 'weight_kg': weightKg,
      if (bodyFatPercent != null) 'body_fat_percent': bodyFatPercent,
      if (notes != null) 'notes': notes,
    });
  }

  WeightLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<double>? weightKg,
    Value<double?>? bodyFatPercent,
    Value<String?>? notes,
  }) {
    return WeightLogsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      weightKg: weightKg ?? this.weightKg,
      bodyFatPercent: bodyFatPercent ?? this.bodyFatPercent,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (bodyFatPercent.present) {
      map['body_fat_percent'] = Variable<double>(bodyFatPercent.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightLogsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('weightKg: $weightKg, ')
          ..write('bodyFatPercent: $bodyFatPercent, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RecipesTable recipes = $RecipesTable(this);
  late final $IngredientsTable ingredients = $IngredientsTable(this);
  late final $RecipeIngredientsTable recipeIngredients =
      $RecipeIngredientsTable(this);
  late final $MealPlansTable mealPlans = $MealPlansTable(this);
  late final $PlannedMealsTable plannedMeals = $PlannedMealsTable(this);
  late final $ShoppingItemsTable shoppingItems = $ShoppingItemsTable(this);
  late final $PantryItemsTable pantryItems = $PantryItemsTable(this);
  late final $UserPreferencesTableTable userPreferencesTable =
      $UserPreferencesTableTable(this);
  late final $CookingHistoryEntriesTable cookingHistoryEntries =
      $CookingHistoryEntriesTable(this);
  late final $WeightLogsTable weightLogs = $WeightLogsTable(this);
  late final Index idxRecipesBlockedFav = Index(
    'idx_recipes_blocked_fav',
    'CREATE INDEX idx_recipes_blocked_fav ON recipes (is_blocked, is_favorite)',
  );
  late final Index idxRecipesCuisine = Index(
    'idx_recipes_cuisine',
    'CREATE INDEX idx_recipes_cuisine ON recipes (cuisine)',
  );
  late final Index idxRecipesCategory = Index(
    'idx_recipes_category',
    'CREATE INDEX idx_recipes_category ON recipes (image_category)',
  );
  late final Index idxRecipesNutrition = Index(
    'idx_recipes_nutrition',
    'CREATE INDEX idx_recipes_nutrition ON recipes (kcal_per_serving, protein_per_serving)',
  );
  late final Index idxRecipeIngsRecipe = Index(
    'idx_recipe_ings_recipe',
    'CREATE INDEX idx_recipe_ings_recipe ON recipe_ingredients (recipe_id)',
  );
  late final Index idxRecipeIngsIngredient = Index(
    'idx_recipe_ings_ingredient',
    'CREATE INDEX idx_recipe_ings_ingredient ON recipe_ingredients (ingredient_id)',
  );
  late final Index idxPlannedMealsPlan = Index(
    'idx_planned_meals_plan',
    'CREATE INDEX idx_planned_meals_plan ON planned_meals (meal_plan_id)',
  );
  late final Index idxPlannedMealsDate = Index(
    'idx_planned_meals_date',
    'CREATE INDEX idx_planned_meals_date ON planned_meals (date)',
  );
  late final Index idxShoppingItemsPlan = Index(
    'idx_shopping_items_plan',
    'CREATE INDEX idx_shopping_items_plan ON shopping_items (meal_plan_id)',
  );
  late final Index idxWeightLogsDate = Index(
    'idx_weight_logs_date',
    'CREATE INDEX idx_weight_logs_date ON weight_logs (date)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    recipes,
    ingredients,
    recipeIngredients,
    mealPlans,
    plannedMeals,
    shoppingItems,
    pantryItems,
    userPreferencesTable,
    cookingHistoryEntries,
    weightLogs,
    idxRecipesBlockedFav,
    idxRecipesCuisine,
    idxRecipesCategory,
    idxRecipesNutrition,
    idxRecipeIngsRecipe,
    idxRecipeIngsIngredient,
    idxPlannedMealsPlan,
    idxPlannedMealsDate,
    idxShoppingItemsPlan,
    idxWeightLogsDate,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_ingredients', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('planned_meals', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('planned_meals', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('shopping_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ingredients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('shopping_items', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ingredients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pantry_items', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cooking_history_entries', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$RecipesTableCreateCompanionBuilder = RecipesCompanion Function({
  required String id,
  required String title,
  Value<String> description,
  Value<String?> imagePath,
  Value<String> imageCategory,
  Value<int> prepMinutes,
  Value<int> cookMinutes,
  Value<int> defaultServings,
  Value<String> difficulty,
  Value<String> cuisine,
  Value<String> mealTypesJson,
  Value<String> dietTagsJson,
  Value<String> proteinSource,
  Value<int> kcalPerServing,
  Value<double> proteinPerServing,
  Value<double> carbsPerServing,
  Value<double> fatPerServing,
  Value<String> stepsJson,
  Value<bool> isCustom,
  Value<bool> isFavorite,
  Value<int> rating,
  Value<bool> isBlocked,
  Value<int> timesCooked,
  Value<DateTime?> lastCookedAt,
  Value<String?> sourceUrl,
  Value<DateTime> createdAt,
  Value<String> fitnessTagsJson,
  Value<String> foodGroupsJson,
  Value<int> seedVersion,
  Value<int> rowid,
});
typedef $$RecipesTableUpdateCompanionBuilder = RecipesCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> description,
  Value<String?> imagePath,
  Value<String> imageCategory,
  Value<int> prepMinutes,
  Value<int> cookMinutes,
  Value<int> defaultServings,
  Value<String> difficulty,
  Value<String> cuisine,
  Value<String> mealTypesJson,
  Value<String> dietTagsJson,
  Value<String> proteinSource,
  Value<int> kcalPerServing,
  Value<double> proteinPerServing,
  Value<double> carbsPerServing,
  Value<double> fatPerServing,
  Value<String> stepsJson,
  Value<bool> isCustom,
  Value<bool> isFavorite,
  Value<int> rating,
  Value<bool> isBlocked,
  Value<int> timesCooked,
  Value<DateTime?> lastCookedAt,
  Value<String?> sourceUrl,
  Value<DateTime> createdAt,
  Value<String> fitnessTagsJson,
  Value<String> foodGroupsJson,
  Value<int> seedVersion,
  Value<int> rowid,
});

final class $$RecipesTableReferences
    extends BaseReferences<_$AppDatabase, $RecipesTable, Recipe> {
  $$RecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeIngredientsTable, List<RecipeIngredient>>
  _recipeIngredientsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeIngredients,
        aliasName: 'recipes__id__recipe_ingredients__recipe_id',
      );

  $$RecipeIngredientsTableProcessedTableManager get recipeIngredientsRefs {
    final manager = $$RecipeIngredientsTableTableManager(
      $_db,
      $_db.recipeIngredients,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeIngredientsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlannedMealsTable, List<PlannedMeal>>
  _plannedMealsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.plannedMeals,
    aliasName: 'recipes__id__planned_meals__recipe_id',
  );

  $$PlannedMealsTableProcessedTableManager get plannedMealsRefs {
    final manager = $$PlannedMealsTableTableManager(
      $_db,
      $_db.plannedMeals,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plannedMealsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CookingHistoryEntriesTable,
    List<CookingHistoryEntry>
  >
  _cookingHistoryEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.cookingHistoryEntries,
        aliasName: 'recipes__id__cooking_history_entries__recipe_id',
      );

  $$CookingHistoryEntriesTableProcessedTableManager
  get cookingHistoryEntriesRefs {
    final manager = $$CookingHistoryEntriesTableTableManager(
      $_db,
      $_db.cookingHistoryEntries,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _cookingHistoryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipesTableFilterComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageCategory => $composableBuilder(
    column: $table.imageCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultServings => $composableBuilder(
    column: $table.defaultServings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cuisine => $composableBuilder(
    column: $table.cuisine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealTypesJson => $composableBuilder(
    column: $table.mealTypesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dietTagsJson => $composableBuilder(
    column: $table.dietTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proteinSource => $composableBuilder(
    column: $table.proteinSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kcalPerServing => $composableBuilder(
    column: $table.kcalPerServing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinPerServing => $composableBuilder(
    column: $table.proteinPerServing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsPerServing => $composableBuilder(
    column: $table.carbsPerServing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatPerServing => $composableBuilder(
    column: $table.fatPerServing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timesCooked => $composableBuilder(
    column: $table.timesCooked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCookedAt => $composableBuilder(
    column: $table.lastCookedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fitnessTagsJson => $composableBuilder(
    column: $table.fitnessTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodGroupsJson => $composableBuilder(
    column: $table.foodGroupsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seedVersion => $composableBuilder(
    column: $table.seedVersion,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recipeIngredientsRefs(
    Expression<bool> Function($$RecipeIngredientsTableFilterComposer f) f,
  ) {
    final $$RecipeIngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeIngredients,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeIngredientsTableFilterComposer(
            $db: $db,
            $table: $db.recipeIngredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> plannedMealsRefs(
    Expression<bool> Function($$PlannedMealsTableFilterComposer f) f,
  ) {
    final $$PlannedMealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableFilterComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cookingHistoryEntriesRefs(
    Expression<bool> Function($$CookingHistoryEntriesTableFilterComposer f) f,
  ) {
    final $$CookingHistoryEntriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.cookingHistoryEntries,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CookingHistoryEntriesTableFilterComposer(
                $db: $db,
                $table: $db.cookingHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageCategory => $composableBuilder(
    column: $table.imageCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultServings => $composableBuilder(
    column: $table.defaultServings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cuisine => $composableBuilder(
    column: $table.cuisine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealTypesJson => $composableBuilder(
    column: $table.mealTypesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietTagsJson => $composableBuilder(
    column: $table.dietTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proteinSource => $composableBuilder(
    column: $table.proteinSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kcalPerServing => $composableBuilder(
    column: $table.kcalPerServing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinPerServing => $composableBuilder(
    column: $table.proteinPerServing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsPerServing => $composableBuilder(
    column: $table.carbsPerServing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatPerServing => $composableBuilder(
    column: $table.fatPerServing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timesCooked => $composableBuilder(
    column: $table.timesCooked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCookedAt => $composableBuilder(
    column: $table.lastCookedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fitnessTagsJson => $composableBuilder(
    column: $table.fitnessTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodGroupsJson => $composableBuilder(
    column: $table.foodGroupsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seedVersion => $composableBuilder(
    column: $table.seedVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get imageCategory => $composableBuilder(
    column: $table.imageCategory,
    builder: (column) => column,
  );

  GeneratedColumn<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultServings => $composableBuilder(
    column: $table.defaultServings,
    builder: (column) => column,
  );

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cuisine =>
      $composableBuilder(column: $table.cuisine, builder: (column) => column);

  GeneratedColumn<String> get mealTypesJson => $composableBuilder(
    column: $table.mealTypesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dietTagsJson => $composableBuilder(
    column: $table.dietTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get proteinSource => $composableBuilder(
    column: $table.proteinSource,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kcalPerServing => $composableBuilder(
    column: $table.kcalPerServing,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinPerServing => $composableBuilder(
    column: $table.proteinPerServing,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbsPerServing => $composableBuilder(
    column: $table.carbsPerServing,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatPerServing => $composableBuilder(
    column: $table.fatPerServing,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stepsJson =>
      $composableBuilder(column: $table.stepsJson, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<bool> get isBlocked =>
      $composableBuilder(column: $table.isBlocked, builder: (column) => column);

  GeneratedColumn<int> get timesCooked => $composableBuilder(
    column: $table.timesCooked,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCookedAt => $composableBuilder(
    column: $table.lastCookedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get fitnessTagsJson => $composableBuilder(
    column: $table.fitnessTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get foodGroupsJson => $composableBuilder(
    column: $table.foodGroupsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seedVersion => $composableBuilder(
    column: $table.seedVersion,
    builder: (column) => column,
  );

  Expression<T> recipeIngredientsRefs<T extends Object>(
    Expression<T> Function($$RecipeIngredientsTableAnnotationComposer a) f,
  ) {
    final $$RecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredients,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableAnnotationComposer(
                $db: $db,
                $table: $db.recipeIngredients,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> plannedMealsRefs<T extends Object>(
    Expression<T> Function($$PlannedMealsTableAnnotationComposer a) f,
  ) {
    final $$PlannedMealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableAnnotationComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cookingHistoryEntriesRefs<T extends Object>(
    Expression<T> Function($$CookingHistoryEntriesTableAnnotationComposer a) f,
  ) {
    final $$CookingHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.cookingHistoryEntries,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CookingHistoryEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.cookingHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTable,
          Recipe,
          $$RecipesTableFilterComposer,
          $$RecipesTableOrderingComposer,
          $$RecipesTableAnnotationComposer,
          $$RecipesTableCreateCompanionBuilder,
          $$RecipesTableUpdateCompanionBuilder,
          (Recipe, $$RecipesTableReferences),
          Recipe,
          PrefetchHooks Function({
            bool recipeIngredientsRefs,
            bool plannedMealsRefs,
            bool cookingHistoryEntriesRefs,
          })
        > {
  $$RecipesTableTableManager(_$AppDatabase db, $RecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> imageCategory = const Value.absent(),
                Value<int> prepMinutes = const Value.absent(),
                Value<int> cookMinutes = const Value.absent(),
                Value<int> defaultServings = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<String> cuisine = const Value.absent(),
                Value<String> mealTypesJson = const Value.absent(),
                Value<String> dietTagsJson = const Value.absent(),
                Value<String> proteinSource = const Value.absent(),
                Value<int> kcalPerServing = const Value.absent(),
                Value<double> proteinPerServing = const Value.absent(),
                Value<double> carbsPerServing = const Value.absent(),
                Value<double> fatPerServing = const Value.absent(),
                Value<String> stepsJson = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<int> timesCooked = const Value.absent(),
                Value<DateTime?> lastCookedAt = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> fitnessTagsJson = const Value.absent(),
                Value<String> foodGroupsJson = const Value.absent(),
                Value<int> seedVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion(
                id: id,
                title: title,
                description: description,
                imagePath: imagePath,
                imageCategory: imageCategory,
                prepMinutes: prepMinutes,
                cookMinutes: cookMinutes,
                defaultServings: defaultServings,
                difficulty: difficulty,
                cuisine: cuisine,
                mealTypesJson: mealTypesJson,
                dietTagsJson: dietTagsJson,
                proteinSource: proteinSource,
                kcalPerServing: kcalPerServing,
                proteinPerServing: proteinPerServing,
                carbsPerServing: carbsPerServing,
                fatPerServing: fatPerServing,
                stepsJson: stepsJson,
                isCustom: isCustom,
                isFavorite: isFavorite,
                rating: rating,
                isBlocked: isBlocked,
                timesCooked: timesCooked,
                lastCookedAt: lastCookedAt,
                sourceUrl: sourceUrl,
                createdAt: createdAt,
                fitnessTagsJson: fitnessTagsJson,
                foodGroupsJson: foodGroupsJson,
                seedVersion: seedVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> description = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> imageCategory = const Value.absent(),
                Value<int> prepMinutes = const Value.absent(),
                Value<int> cookMinutes = const Value.absent(),
                Value<int> defaultServings = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<String> cuisine = const Value.absent(),
                Value<String> mealTypesJson = const Value.absent(),
                Value<String> dietTagsJson = const Value.absent(),
                Value<String> proteinSource = const Value.absent(),
                Value<int> kcalPerServing = const Value.absent(),
                Value<double> proteinPerServing = const Value.absent(),
                Value<double> carbsPerServing = const Value.absent(),
                Value<double> fatPerServing = const Value.absent(),
                Value<String> stepsJson = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<int> timesCooked = const Value.absent(),
                Value<DateTime?> lastCookedAt = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> fitnessTagsJson = const Value.absent(),
                Value<String> foodGroupsJson = const Value.absent(),
                Value<int> seedVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion.insert(
                id: id,
                title: title,
                description: description,
                imagePath: imagePath,
                imageCategory: imageCategory,
                prepMinutes: prepMinutes,
                cookMinutes: cookMinutes,
                defaultServings: defaultServings,
                difficulty: difficulty,
                cuisine: cuisine,
                mealTypesJson: mealTypesJson,
                dietTagsJson: dietTagsJson,
                proteinSource: proteinSource,
                kcalPerServing: kcalPerServing,
                proteinPerServing: proteinPerServing,
                carbsPerServing: carbsPerServing,
                fatPerServing: fatPerServing,
                stepsJson: stepsJson,
                isCustom: isCustom,
                isFavorite: isFavorite,
                rating: rating,
                isBlocked: isBlocked,
                timesCooked: timesCooked,
                lastCookedAt: lastCookedAt,
                sourceUrl: sourceUrl,
                createdAt: createdAt,
                fitnessTagsJson: fitnessTagsJson,
                foodGroupsJson: foodGroupsJson,
                seedVersion: seedVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipesTable, Recipe>(table),
                  $$RecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                recipeIngredientsRefs = false,
                plannedMealsRefs = false,
                cookingHistoryEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recipeIngredientsRefs) db.recipeIngredients,
                    if (plannedMealsRefs) db.plannedMeals,
                    if (cookingHistoryEntriesRefs) db.cookingHistoryEntries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recipeIngredientsRefs)
                        await $_getPrefetchedDataByColumns<
                          Recipe,
                          $RecipesTable,
                          RecipeIngredient,
                          $RecipeIngredientsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._recipeIngredientsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeIngredientsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                      if (plannedMealsRefs)
                        await $_getPrefetchedDataByColumns<
                          Recipe,
                          $RecipesTable,
                          PlannedMeal,
                          $PlannedMealsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._plannedMealsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).plannedMealsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                      if (cookingHistoryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Recipe,
                          $RecipesTable,
                          CookingHistoryEntry,
                          $CookingHistoryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._cookingHistoryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).cookingHistoryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTable,
      Recipe,
      $$RecipesTableFilterComposer,
      $$RecipesTableOrderingComposer,
      $$RecipesTableAnnotationComposer,
      $$RecipesTableCreateCompanionBuilder,
      $$RecipesTableUpdateCompanionBuilder,
      (Recipe, $$RecipesTableReferences),
      Recipe,
      PrefetchHooks Function({
        bool recipeIngredientsRefs,
        bool plannedMealsRefs,
        bool cookingHistoryEntriesRefs,
      })
    >;
typedef $$IngredientsTableCreateCompanionBuilder =
    IngredientsCompanion Function({
      required String id,
      required String canonicalName,
      required String normalizedName,
      Value<String> defaultLidlAisle,
      Value<String> defaultUnit,
      Value<String> allergenTagsJson,
      Value<double?> estimatedPrice,
      Value<double?> priceReferenceQty,
      Value<String?> priceReferenceUnit,
      Value<bool> isUserPrice,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$IngredientsTableUpdateCompanionBuilder =
    IngredientsCompanion Function({
      Value<String> id,
      Value<String> canonicalName,
      Value<String> normalizedName,
      Value<String> defaultLidlAisle,
      Value<String> defaultUnit,
      Value<String> allergenTagsJson,
      Value<double?> estimatedPrice,
      Value<double?> priceReferenceQty,
      Value<String?> priceReferenceUnit,
      Value<bool> isUserPrice,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$IngredientsTableReferences
    extends BaseReferences<_$AppDatabase, $IngredientsTable, Ingredient> {
  $$IngredientsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeIngredientsTable, List<RecipeIngredient>>
  _recipeIngredientsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeIngredients,
        aliasName: 'ingredients__id__recipe_ingredients__ingredient_id',
      );

  $$RecipeIngredientsTableProcessedTableManager get recipeIngredientsRefs {
    final manager = $$RecipeIngredientsTableTableManager(
      $_db,
      $_db.recipeIngredients,
    ).filter((f) => f.ingredientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeIngredientsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShoppingItemsTable, List<ShoppingItem>>
  _shoppingItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.shoppingItems,
    aliasName: 'ingredients__id__shopping_items__ingredient_id',
  );

  $$ShoppingItemsTableProcessedTableManager get shoppingItemsRefs {
    final manager = $$ShoppingItemsTableTableManager(
      $_db,
      $_db.shoppingItems,
    ).filter((f) => f.ingredientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shoppingItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PantryItemsTable, List<PantryItem>>
  _pantryItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pantryItems,
    aliasName: 'ingredients__id__pantry_items__ingredient_id',
  );

  $$PantryItemsTableProcessedTableManager get pantryItemsRefs {
    final manager = $$PantryItemsTableTableManager(
      $_db,
      $_db.pantryItems,
    ).filter((f) => f.ingredientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pantryItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $IngredientsTable> {
  $$IngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonicalName => $composableBuilder(
    column: $table.canonicalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultLidlAisle => $composableBuilder(
    column: $table.defaultLidlAisle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergenTagsJson => $composableBuilder(
    column: $table.allergenTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get priceReferenceQty => $composableBuilder(
    column: $table.priceReferenceQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceReferenceUnit => $composableBuilder(
    column: $table.priceReferenceUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUserPrice => $composableBuilder(
    column: $table.isUserPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recipeIngredientsRefs(
    Expression<bool> Function($$RecipeIngredientsTableFilterComposer f) f,
  ) {
    final $$RecipeIngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeIngredients,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeIngredientsTableFilterComposer(
            $db: $db,
            $table: $db.recipeIngredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shoppingItemsRefs(
    Expression<bool> Function($$ShoppingItemsTableFilterComposer f) f,
  ) {
    final $$ShoppingItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shoppingItems,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShoppingItemsTableFilterComposer(
            $db: $db,
            $table: $db.shoppingItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pantryItemsRefs(
    Expression<bool> Function($$PantryItemsTableFilterComposer f) f,
  ) {
    final $$PantryItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pantryItems,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PantryItemsTableFilterComposer(
            $db: $db,
            $table: $db.pantryItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $IngredientsTable> {
  $$IngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonicalName => $composableBuilder(
    column: $table.canonicalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultLidlAisle => $composableBuilder(
    column: $table.defaultLidlAisle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergenTagsJson => $composableBuilder(
    column: $table.allergenTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get priceReferenceQty => $composableBuilder(
    column: $table.priceReferenceQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceReferenceUnit => $composableBuilder(
    column: $table.priceReferenceUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUserPrice => $composableBuilder(
    column: $table.isUserPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IngredientsTable> {
  $$IngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get canonicalName => $composableBuilder(
    column: $table.canonicalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultLidlAisle => $composableBuilder(
    column: $table.defaultLidlAisle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergenTagsJson => $composableBuilder(
    column: $table.allergenTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get priceReferenceQty => $composableBuilder(
    column: $table.priceReferenceQty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priceReferenceUnit => $composableBuilder(
    column: $table.priceReferenceUnit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isUserPrice => $composableBuilder(
    column: $table.isUserPrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> recipeIngredientsRefs<T extends Object>(
    Expression<T> Function($$RecipeIngredientsTableAnnotationComposer a) f,
  ) {
    final $$RecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredients,
          getReferencedColumn: (t) => t.ingredientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableAnnotationComposer(
                $db: $db,
                $table: $db.recipeIngredients,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> shoppingItemsRefs<T extends Object>(
    Expression<T> Function($$ShoppingItemsTableAnnotationComposer a) f,
  ) {
    final $$ShoppingItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shoppingItems,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShoppingItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.shoppingItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pantryItemsRefs<T extends Object>(
    Expression<T> Function($$PantryItemsTableAnnotationComposer a) f,
  ) {
    final $$PantryItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pantryItems,
      getReferencedColumn: (t) => t.ingredientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PantryItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.pantryItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IngredientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IngredientsTable,
          Ingredient,
          $$IngredientsTableFilterComposer,
          $$IngredientsTableOrderingComposer,
          $$IngredientsTableAnnotationComposer,
          $$IngredientsTableCreateCompanionBuilder,
          $$IngredientsTableUpdateCompanionBuilder,
          (Ingredient, $$IngredientsTableReferences),
          Ingredient,
          PrefetchHooks Function({
            bool recipeIngredientsRefs,
            bool shoppingItemsRefs,
            bool pantryItemsRefs,
          })
        > {
  $$IngredientsTableTableManager(_$AppDatabase db, $IngredientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngredientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IngredientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> canonicalName = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String> defaultLidlAisle = const Value.absent(),
                Value<String> defaultUnit = const Value.absent(),
                Value<String> allergenTagsJson = const Value.absent(),
                Value<double?> estimatedPrice = const Value.absent(),
                Value<double?> priceReferenceQty = const Value.absent(),
                Value<String?> priceReferenceUnit = const Value.absent(),
                Value<bool> isUserPrice = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IngredientsCompanion(
                id: id,
                canonicalName: canonicalName,
                normalizedName: normalizedName,
                defaultLidlAisle: defaultLidlAisle,
                defaultUnit: defaultUnit,
                allergenTagsJson: allergenTagsJson,
                estimatedPrice: estimatedPrice,
                priceReferenceQty: priceReferenceQty,
                priceReferenceUnit: priceReferenceUnit,
                isUserPrice: isUserPrice,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String canonicalName,
                required String normalizedName,
                Value<String> defaultLidlAisle = const Value.absent(),
                Value<String> defaultUnit = const Value.absent(),
                Value<String> allergenTagsJson = const Value.absent(),
                Value<double?> estimatedPrice = const Value.absent(),
                Value<double?> priceReferenceQty = const Value.absent(),
                Value<String?> priceReferenceUnit = const Value.absent(),
                Value<bool> isUserPrice = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IngredientsCompanion.insert(
                id: id,
                canonicalName: canonicalName,
                normalizedName: normalizedName,
                defaultLidlAisle: defaultLidlAisle,
                defaultUnit: defaultUnit,
                allergenTagsJson: allergenTagsJson,
                estimatedPrice: estimatedPrice,
                priceReferenceQty: priceReferenceQty,
                priceReferenceUnit: priceReferenceUnit,
                isUserPrice: isUserPrice,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IngredientsTable, Ingredient>(table),
                  $$IngredientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                recipeIngredientsRefs = false,
                shoppingItemsRefs = false,
                pantryItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recipeIngredientsRefs) db.recipeIngredients,
                    if (shoppingItemsRefs) db.shoppingItems,
                    if (pantryItemsRefs) db.pantryItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recipeIngredientsRefs)
                        await $_getPrefetchedDataByColumns<
                          Ingredient,
                          $IngredientsTable,
                          RecipeIngredient,
                          $RecipeIngredientsTable
                        >(
                          currentTable: table,
                          referencedTable: $$IngredientsTableReferences
                              ._recipeIngredientsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IngredientsTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeIngredientsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ingredient_id',
                          typedResults: items,
                        ),
                      if (shoppingItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Ingredient,
                          $IngredientsTable,
                          ShoppingItem,
                          $ShoppingItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$IngredientsTableReferences
                              ._shoppingItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IngredientsTableReferences(
                                db,
                                table,
                                p0,
                              ).shoppingItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ingredient_id',
                          typedResults: items,
                        ),
                      if (pantryItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Ingredient,
                          $IngredientsTable,
                          PantryItem,
                          $PantryItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$IngredientsTableReferences
                              ._pantryItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IngredientsTableReferences(
                                db,
                                table,
                                p0,
                              ).pantryItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ingredient_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$IngredientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IngredientsTable,
      Ingredient,
      $$IngredientsTableFilterComposer,
      $$IngredientsTableOrderingComposer,
      $$IngredientsTableAnnotationComposer,
      $$IngredientsTableCreateCompanionBuilder,
      $$IngredientsTableUpdateCompanionBuilder,
      (Ingredient, $$IngredientsTableReferences),
      Ingredient,
      PrefetchHooks Function({
        bool recipeIngredientsRefs,
        bool shoppingItemsRefs,
        bool pantryItemsRefs,
      })
    >;
typedef $$RecipeIngredientsTableCreateCompanionBuilder =
    RecipeIngredientsCompanion Function({
      Value<int> id,
      required String recipeId,
      required String ingredientId,
      required String displayName,
      required double quantity,
      required String unit,
      Value<String?> notes,
      Value<bool> isOptional,
    });
typedef $$RecipeIngredientsTableUpdateCompanionBuilder =
    RecipeIngredientsCompanion Function({
      Value<int> id,
      Value<String> recipeId,
      Value<String> ingredientId,
      Value<String> displayName,
      Value<double> quantity,
      Value<String> unit,
      Value<String?> notes,
      Value<bool> isOptional,
    });

final class $$RecipeIngredientsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecipeIngredientsTable,
          RecipeIngredient
        > {
  $$RecipeIngredientsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('recipe_ingredients__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IngredientsTable _ingredientIdTable(_$AppDatabase db) => db
      .ingredients
      .createAlias('recipe_ingredients__ingredient_id__ingredients__id');

  $$IngredientsTableProcessedTableManager get ingredientId {
    final $_column = $_itemColumn<String>('ingredient_id')!;

    final manager = $$IngredientsTableTableManager(
      $_db,
      $_db.ingredients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ingredientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeIngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTable> {
  $$RecipeIngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOptional => $composableBuilder(
    column: $table.isOptional,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableFilterComposer get ingredientId {
    final $$IngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableFilterComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTable> {
  $$RecipeIngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOptional => $composableBuilder(
    column: $table.isOptional,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableOrderingComposer get ingredientId {
    final $$IngredientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableOrderingComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTable> {
  $$RecipeIngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isOptional => $composableBuilder(
    column: $table.isOptional,
    builder: (column) => column,
  );

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableAnnotationComposer get ingredientId {
    final $$IngredientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeIngredientsTable,
          RecipeIngredient,
          $$RecipeIngredientsTableFilterComposer,
          $$RecipeIngredientsTableOrderingComposer,
          $$RecipeIngredientsTableAnnotationComposer,
          $$RecipeIngredientsTableCreateCompanionBuilder,
          $$RecipeIngredientsTableUpdateCompanionBuilder,
          (RecipeIngredient, $$RecipeIngredientsTableReferences),
          RecipeIngredient,
          PrefetchHooks Function({bool recipeId, bool ingredientId})
        > {
  $$RecipeIngredientsTableTableManager(
    _$AppDatabase db,
    $RecipeIngredientsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeIngredientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeIngredientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeIngredientsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<String> ingredientId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isOptional = const Value.absent(),
              }) => RecipeIngredientsCompanion(
                id: id,
                recipeId: recipeId,
                ingredientId: ingredientId,
                displayName: displayName,
                quantity: quantity,
                unit: unit,
                notes: notes,
                isOptional: isOptional,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String recipeId,
                required String ingredientId,
                required String displayName,
                required double quantity,
                required String unit,
                Value<String?> notes = const Value.absent(),
                Value<bool> isOptional = const Value.absent(),
              }) => RecipeIngredientsCompanion.insert(
                id: id,
                recipeId: recipeId,
                ingredientId: ingredientId,
                displayName: displayName,
                quantity: quantity,
                unit: unit,
                notes: notes,
                isOptional: isOptional,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipeIngredientsTable, RecipeIngredient>(table),
                  $$RecipeIngredientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false, ingredientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$RecipeIngredientsTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$RecipeIngredientsTableReferences
                            ._recipeIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (ingredientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ingredientId,
                        referencedTable: $$RecipeIngredientsTableReferences
                            ._ingredientIdTable(db),
                        referencedColumn: $$RecipeIngredientsTableReferences
                            ._ingredientIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeIngredientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeIngredientsTable,
      RecipeIngredient,
      $$RecipeIngredientsTableFilterComposer,
      $$RecipeIngredientsTableOrderingComposer,
      $$RecipeIngredientsTableAnnotationComposer,
      $$RecipeIngredientsTableCreateCompanionBuilder,
      $$RecipeIngredientsTableUpdateCompanionBuilder,
      (RecipeIngredient, $$RecipeIngredientsTableReferences),
      RecipeIngredient,
      PrefetchHooks Function({bool recipeId, bool ingredientId})
    >;
typedef $$MealPlansTableCreateCompanionBuilder = MealPlansCompanion Function({
  required String id,
  required DateTime weekStartDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$MealPlansTableUpdateCompanionBuilder = MealPlansCompanion Function({
  Value<String> id,
  Value<DateTime> weekStartDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$MealPlansTableReferences
    extends BaseReferences<_$AppDatabase, $MealPlansTable, MealPlan> {
  $$MealPlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlannedMealsTable, List<PlannedMeal>>
  _plannedMealsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.plannedMeals,
    aliasName: 'meal_plans__id__planned_meals__meal_plan_id',
  );

  $$PlannedMealsTableProcessedTableManager get plannedMealsRefs {
    final manager = $$PlannedMealsTableTableManager(
      $_db,
      $_db.plannedMeals,
    ).filter((f) => f.mealPlanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plannedMealsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShoppingItemsTable, List<ShoppingItem>>
  _shoppingItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.shoppingItems,
    aliasName: 'meal_plans__id__shopping_items__meal_plan_id',
  );

  $$ShoppingItemsTableProcessedTableManager get shoppingItemsRefs {
    final manager = $$ShoppingItemsTableTableManager(
      $_db,
      $_db.shoppingItems,
    ).filter((f) => f.mealPlanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shoppingItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealPlansTableFilterComposer
    extends Composer<_$AppDatabase, $MealPlansTable> {
  $$MealPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get weekStartDate => $composableBuilder(
    column: $table.weekStartDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> plannedMealsRefs(
    Expression<bool> Function($$PlannedMealsTableFilterComposer f) f,
  ) {
    final $$PlannedMealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.mealPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableFilterComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shoppingItemsRefs(
    Expression<bool> Function($$ShoppingItemsTableFilterComposer f) f,
  ) {
    final $$ShoppingItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shoppingItems,
      getReferencedColumn: (t) => t.mealPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShoppingItemsTableFilterComposer(
            $db: $db,
            $table: $db.shoppingItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPlansTable> {
  $$MealPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get weekStartDate => $composableBuilder(
    column: $table.weekStartDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPlansTable> {
  $$MealPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get weekStartDate => $composableBuilder(
    column: $table.weekStartDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> plannedMealsRefs<T extends Object>(
    Expression<T> Function($$PlannedMealsTableAnnotationComposer a) f,
  ) {
    final $$PlannedMealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.mealPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableAnnotationComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shoppingItemsRefs<T extends Object>(
    Expression<T> Function($$ShoppingItemsTableAnnotationComposer a) f,
  ) {
    final $$ShoppingItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shoppingItems,
      getReferencedColumn: (t) => t.mealPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShoppingItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.shoppingItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPlansTable,
          MealPlan,
          $$MealPlansTableFilterComposer,
          $$MealPlansTableOrderingComposer,
          $$MealPlansTableAnnotationComposer,
          $$MealPlansTableCreateCompanionBuilder,
          $$MealPlansTableUpdateCompanionBuilder,
          (MealPlan, $$MealPlansTableReferences),
          MealPlan,
          PrefetchHooks Function({
            bool plannedMealsRefs,
            bool shoppingItemsRefs,
          })
        > {
  $$MealPlansTableTableManager(_$AppDatabase db, $MealPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> weekStartDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlansCompanion(
                id: id,
                weekStartDate: weekStartDate,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime weekStartDate,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlansCompanion.insert(
                id: id,
                weekStartDate: weekStartDate,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealPlansTable, MealPlan>(table),
                  $$MealPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({plannedMealsRefs = false, shoppingItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (plannedMealsRefs) db.plannedMeals,
                    if (shoppingItemsRefs) db.shoppingItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (plannedMealsRefs)
                        await $_getPrefetchedDataByColumns<
                          MealPlan,
                          $MealPlansTable,
                          PlannedMeal,
                          $PlannedMealsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealPlansTableReferences
                              ._plannedMealsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealPlansTableReferences(
                                db,
                                table,
                                p0,
                              ).plannedMealsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_plan_id',
                          typedResults: items,
                        ),
                      if (shoppingItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          MealPlan,
                          $MealPlansTable,
                          ShoppingItem,
                          $ShoppingItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealPlansTableReferences
                              ._shoppingItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealPlansTableReferences(
                                db,
                                table,
                                p0,
                              ).shoppingItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_plan_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MealPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPlansTable,
      MealPlan,
      $$MealPlansTableFilterComposer,
      $$MealPlansTableOrderingComposer,
      $$MealPlansTableAnnotationComposer,
      $$MealPlansTableCreateCompanionBuilder,
      $$MealPlansTableUpdateCompanionBuilder,
      (MealPlan, $$MealPlansTableReferences),
      MealPlan,
      PrefetchHooks Function({bool plannedMealsRefs, bool shoppingItemsRefs})
    >;
typedef $$PlannedMealsTableCreateCompanionBuilder =
    PlannedMealsCompanion Function({
      required String id,
      required String mealPlanId,
      required DateTime date,
      required String mealType,
      Value<String?> recipeId,
      Value<String?> customTitle,
      Value<int> servings,
      Value<bool> isLocked,
      Value<bool> isCooked,
      Value<bool> isLeftover,
      Value<String?> sourcePlannedMealId,
      Value<int> sortOrder,
      Value<double> servingsScale,
      Value<int> rowid,
    });
typedef $$PlannedMealsTableUpdateCompanionBuilder =
    PlannedMealsCompanion Function({
      Value<String> id,
      Value<String> mealPlanId,
      Value<DateTime> date,
      Value<String> mealType,
      Value<String?> recipeId,
      Value<String?> customTitle,
      Value<int> servings,
      Value<bool> isLocked,
      Value<bool> isCooked,
      Value<bool> isLeftover,
      Value<String?> sourcePlannedMealId,
      Value<int> sortOrder,
      Value<double> servingsScale,
      Value<int> rowid,
    });

final class $$PlannedMealsTableReferences
    extends BaseReferences<_$AppDatabase, $PlannedMealsTable, PlannedMeal> {
  $$PlannedMealsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MealPlansTable _mealPlanIdTable(_$AppDatabase db) =>
      db.mealPlans.createAlias('planned_meals__meal_plan_id__meal_plans__id');

  $$MealPlansTableProcessedTableManager get mealPlanId {
    final $_column = $_itemColumn<String>('meal_plan_id')!;

    final manager = $$MealPlansTableTableManager(
      $_db,
      $_db.mealPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealPlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('planned_meals__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager? get recipeId {
    final $_column = $_itemColumn<String>('recipe_id');
    if ($_column == null) return null;
    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlannedMealsTableFilterComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLocked => $composableBuilder(
    column: $table.isLocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCooked => $composableBuilder(
    column: $table.isCooked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLeftover => $composableBuilder(
    column: $table.isLeftover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourcePlannedMealId => $composableBuilder(
    column: $table.sourcePlannedMealId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servingsScale => $composableBuilder(
    column: $table.servingsScale,
    builder: (column) => ColumnFilters(column),
  );

  $$MealPlansTableFilterComposer get mealPlanId {
    final $$MealPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableFilterComposer(
            $db: $db,
            $table: $db.mealPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLocked => $composableBuilder(
    column: $table.isLocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCooked => $composableBuilder(
    column: $table.isCooked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLeftover => $composableBuilder(
    column: $table.isLeftover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourcePlannedMealId => $composableBuilder(
    column: $table.sourcePlannedMealId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servingsScale => $composableBuilder(
    column: $table.servingsScale,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealPlansTableOrderingComposer get mealPlanId {
    final $$MealPlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableOrderingComposer(
            $db: $db,
            $table: $db.mealPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => column,
  );

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<bool> get isLocked =>
      $composableBuilder(column: $table.isLocked, builder: (column) => column);

  GeneratedColumn<bool> get isCooked =>
      $composableBuilder(column: $table.isCooked, builder: (column) => column);

  GeneratedColumn<bool> get isLeftover => $composableBuilder(
    column: $table.isLeftover,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourcePlannedMealId => $composableBuilder(
    column: $table.sourcePlannedMealId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<double> get servingsScale => $composableBuilder(
    column: $table.servingsScale,
    builder: (column) => column,
  );

  $$MealPlansTableAnnotationComposer get mealPlanId {
    final $$MealPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlannedMealsTable,
          PlannedMeal,
          $$PlannedMealsTableFilterComposer,
          $$PlannedMealsTableOrderingComposer,
          $$PlannedMealsTableAnnotationComposer,
          $$PlannedMealsTableCreateCompanionBuilder,
          $$PlannedMealsTableUpdateCompanionBuilder,
          (PlannedMeal, $$PlannedMealsTableReferences),
          PlannedMeal,
          PrefetchHooks Function({bool mealPlanId, bool recipeId})
        > {
  $$PlannedMealsTableTableManager(_$AppDatabase db, $PlannedMealsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannedMealsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlannedMealsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlannedMealsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mealPlanId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                Value<String?> customTitle = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<bool> isLocked = const Value.absent(),
                Value<bool> isCooked = const Value.absent(),
                Value<bool> isLeftover = const Value.absent(),
                Value<String?> sourcePlannedMealId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<double> servingsScale = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealsCompanion(
                id: id,
                mealPlanId: mealPlanId,
                date: date,
                mealType: mealType,
                recipeId: recipeId,
                customTitle: customTitle,
                servings: servings,
                isLocked: isLocked,
                isCooked: isCooked,
                isLeftover: isLeftover,
                sourcePlannedMealId: sourcePlannedMealId,
                sortOrder: sortOrder,
                servingsScale: servingsScale,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mealPlanId,
                required DateTime date,
                required String mealType,
                Value<String?> recipeId = const Value.absent(),
                Value<String?> customTitle = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<bool> isLocked = const Value.absent(),
                Value<bool> isCooked = const Value.absent(),
                Value<bool> isLeftover = const Value.absent(),
                Value<String?> sourcePlannedMealId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<double> servingsScale = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealsCompanion.insert(
                id: id,
                mealPlanId: mealPlanId,
                date: date,
                mealType: mealType,
                recipeId: recipeId,
                customTitle: customTitle,
                servings: servings,
                isLocked: isLocked,
                isCooked: isCooked,
                isLeftover: isLeftover,
                sourcePlannedMealId: sourcePlannedMealId,
                sortOrder: sortOrder,
                servingsScale: servingsScale,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlannedMealsTable, PlannedMeal>(table),
                  $$PlannedMealsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealPlanId = false, recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mealPlanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealPlanId,
                        referencedTable: $$PlannedMealsTableReferences
                            ._mealPlanIdTable(db),
                        referencedColumn: $$PlannedMealsTableReferences
                            ._mealPlanIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$PlannedMealsTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$PlannedMealsTableReferences
                            ._recipeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlannedMealsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlannedMealsTable,
      PlannedMeal,
      $$PlannedMealsTableFilterComposer,
      $$PlannedMealsTableOrderingComposer,
      $$PlannedMealsTableAnnotationComposer,
      $$PlannedMealsTableCreateCompanionBuilder,
      $$PlannedMealsTableUpdateCompanionBuilder,
      (PlannedMeal, $$PlannedMealsTableReferences),
      PlannedMeal,
      PrefetchHooks Function({bool mealPlanId, bool recipeId})
    >;
typedef $$ShoppingItemsTableCreateCompanionBuilder =
    ShoppingItemsCompanion Function({
      required String id,
      Value<String?> mealPlanId,
      Value<String?> ingredientId,
      required String name,
      required double quantity,
      required String unit,
      Value<String> lidlAisle,
      Value<bool> isChecked,
      Value<double?> estimatedPrice,
      Value<bool> isManual,
      Value<DateTime?> forDate,
      Value<bool> addedToPantry,
      Value<double?> neededQuantity,
      Value<String?> neededUnit,
      Value<String?> packDescription,
      Value<bool> isPantryStaple,
      Value<bool> haveAtHome,
      Value<bool> isPriceConfirmed,
      Value<int> rowid,
    });
typedef $$ShoppingItemsTableUpdateCompanionBuilder =
    ShoppingItemsCompanion Function({
      Value<String> id,
      Value<String?> mealPlanId,
      Value<String?> ingredientId,
      Value<String> name,
      Value<double> quantity,
      Value<String> unit,
      Value<String> lidlAisle,
      Value<bool> isChecked,
      Value<double?> estimatedPrice,
      Value<bool> isManual,
      Value<DateTime?> forDate,
      Value<bool> addedToPantry,
      Value<double?> neededQuantity,
      Value<String?> neededUnit,
      Value<String?> packDescription,
      Value<bool> isPantryStaple,
      Value<bool> haveAtHome,
      Value<bool> isPriceConfirmed,
      Value<int> rowid,
    });

final class $$ShoppingItemsTableReferences
    extends BaseReferences<_$AppDatabase, $ShoppingItemsTable, ShoppingItem> {
  $$ShoppingItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealPlansTable _mealPlanIdTable(_$AppDatabase db) =>
      db.mealPlans.createAlias('shopping_items__meal_plan_id__meal_plans__id');

  $$MealPlansTableProcessedTableManager? get mealPlanId {
    final $_column = $_itemColumn<String>('meal_plan_id');
    if ($_column == null) return null;
    final manager = $$MealPlansTableTableManager(
      $_db,
      $_db.mealPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealPlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IngredientsTable _ingredientIdTable(_$AppDatabase db) => db
      .ingredients
      .createAlias('shopping_items__ingredient_id__ingredients__id');

  $$IngredientsTableProcessedTableManager? get ingredientId {
    final $_column = $_itemColumn<String>('ingredient_id');
    if ($_column == null) return null;
    final manager = $$IngredientsTableTableManager(
      $_db,
      $_db.ingredients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ingredientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShoppingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lidlAisle => $composableBuilder(
    column: $table.lidlAisle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isManual => $composableBuilder(
    column: $table.isManual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get forDate => $composableBuilder(
    column: $table.forDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get addedToPantry => $composableBuilder(
    column: $table.addedToPantry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get neededQuantity => $composableBuilder(
    column: $table.neededQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get neededUnit => $composableBuilder(
    column: $table.neededUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packDescription => $composableBuilder(
    column: $table.packDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPantryStaple => $composableBuilder(
    column: $table.isPantryStaple,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get haveAtHome => $composableBuilder(
    column: $table.haveAtHome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPriceConfirmed => $composableBuilder(
    column: $table.isPriceConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  $$MealPlansTableFilterComposer get mealPlanId {
    final $$MealPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableFilterComposer(
            $db: $db,
            $table: $db.mealPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableFilterComposer get ingredientId {
    final $$IngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableFilterComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShoppingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lidlAisle => $composableBuilder(
    column: $table.lidlAisle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isManual => $composableBuilder(
    column: $table.isManual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get forDate => $composableBuilder(
    column: $table.forDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get addedToPantry => $composableBuilder(
    column: $table.addedToPantry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get neededQuantity => $composableBuilder(
    column: $table.neededQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get neededUnit => $composableBuilder(
    column: $table.neededUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packDescription => $composableBuilder(
    column: $table.packDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPantryStaple => $composableBuilder(
    column: $table.isPantryStaple,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get haveAtHome => $composableBuilder(
    column: $table.haveAtHome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPriceConfirmed => $composableBuilder(
    column: $table.isPriceConfirmed,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealPlansTableOrderingComposer get mealPlanId {
    final $$MealPlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableOrderingComposer(
            $db: $db,
            $table: $db.mealPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableOrderingComposer get ingredientId {
    final $$IngredientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableOrderingComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShoppingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get lidlAisle =>
      $composableBuilder(column: $table.lidlAisle, builder: (column) => column);

  GeneratedColumn<bool> get isChecked =>
      $composableBuilder(column: $table.isChecked, builder: (column) => column);

  GeneratedColumn<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isManual =>
      $composableBuilder(column: $table.isManual, builder: (column) => column);

  GeneratedColumn<DateTime> get forDate =>
      $composableBuilder(column: $table.forDate, builder: (column) => column);

  GeneratedColumn<bool> get addedToPantry => $composableBuilder(
    column: $table.addedToPantry,
    builder: (column) => column,
  );

  GeneratedColumn<double> get neededQuantity => $composableBuilder(
    column: $table.neededQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get neededUnit => $composableBuilder(
    column: $table.neededUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packDescription => $composableBuilder(
    column: $table.packDescription,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPantryStaple => $composableBuilder(
    column: $table.isPantryStaple,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get haveAtHome => $composableBuilder(
    column: $table.haveAtHome,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPriceConfirmed => $composableBuilder(
    column: $table.isPriceConfirmed,
    builder: (column) => column,
  );

  $$MealPlansTableAnnotationComposer get mealPlanId {
    final $$MealPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealPlanId,
      referencedTable: $db.mealPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.mealPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IngredientsTableAnnotationComposer get ingredientId {
    final $$IngredientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShoppingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShoppingItemsTable,
          ShoppingItem,
          $$ShoppingItemsTableFilterComposer,
          $$ShoppingItemsTableOrderingComposer,
          $$ShoppingItemsTableAnnotationComposer,
          $$ShoppingItemsTableCreateCompanionBuilder,
          $$ShoppingItemsTableUpdateCompanionBuilder,
          (ShoppingItem, $$ShoppingItemsTableReferences),
          ShoppingItem,
          PrefetchHooks Function({bool mealPlanId, bool ingredientId})
        > {
  $$ShoppingItemsTableTableManager(_$AppDatabase db, $ShoppingItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoppingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoppingItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoppingItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> mealPlanId = const Value.absent(),
                Value<String?> ingredientId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> lidlAisle = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                Value<double?> estimatedPrice = const Value.absent(),
                Value<bool> isManual = const Value.absent(),
                Value<DateTime?> forDate = const Value.absent(),
                Value<bool> addedToPantry = const Value.absent(),
                Value<double?> neededQuantity = const Value.absent(),
                Value<String?> neededUnit = const Value.absent(),
                Value<String?> packDescription = const Value.absent(),
                Value<bool> isPantryStaple = const Value.absent(),
                Value<bool> haveAtHome = const Value.absent(),
                Value<bool> isPriceConfirmed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingItemsCompanion(
                id: id,
                mealPlanId: mealPlanId,
                ingredientId: ingredientId,
                name: name,
                quantity: quantity,
                unit: unit,
                lidlAisle: lidlAisle,
                isChecked: isChecked,
                estimatedPrice: estimatedPrice,
                isManual: isManual,
                forDate: forDate,
                addedToPantry: addedToPantry,
                neededQuantity: neededQuantity,
                neededUnit: neededUnit,
                packDescription: packDescription,
                isPantryStaple: isPantryStaple,
                haveAtHome: haveAtHome,
                isPriceConfirmed: isPriceConfirmed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> mealPlanId = const Value.absent(),
                Value<String?> ingredientId = const Value.absent(),
                required String name,
                required double quantity,
                required String unit,
                Value<String> lidlAisle = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                Value<double?> estimatedPrice = const Value.absent(),
                Value<bool> isManual = const Value.absent(),
                Value<DateTime?> forDate = const Value.absent(),
                Value<bool> addedToPantry = const Value.absent(),
                Value<double?> neededQuantity = const Value.absent(),
                Value<String?> neededUnit = const Value.absent(),
                Value<String?> packDescription = const Value.absent(),
                Value<bool> isPantryStaple = const Value.absent(),
                Value<bool> haveAtHome = const Value.absent(),
                Value<bool> isPriceConfirmed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingItemsCompanion.insert(
                id: id,
                mealPlanId: mealPlanId,
                ingredientId: ingredientId,
                name: name,
                quantity: quantity,
                unit: unit,
                lidlAisle: lidlAisle,
                isChecked: isChecked,
                estimatedPrice: estimatedPrice,
                isManual: isManual,
                forDate: forDate,
                addedToPantry: addedToPantry,
                neededQuantity: neededQuantity,
                neededUnit: neededUnit,
                packDescription: packDescription,
                isPantryStaple: isPantryStaple,
                haveAtHome: haveAtHome,
                isPriceConfirmed: isPriceConfirmed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShoppingItemsTable, ShoppingItem>(table),
                  $$ShoppingItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealPlanId = false, ingredientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mealPlanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealPlanId,
                        referencedTable: $$ShoppingItemsTableReferences
                            ._mealPlanIdTable(db),
                        referencedColumn: $$ShoppingItemsTableReferences
                            ._mealPlanIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (ingredientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ingredientId,
                        referencedTable: $$ShoppingItemsTableReferences
                            ._ingredientIdTable(db),
                        referencedColumn: $$ShoppingItemsTableReferences
                            ._ingredientIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ShoppingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShoppingItemsTable,
      ShoppingItem,
      $$ShoppingItemsTableFilterComposer,
      $$ShoppingItemsTableOrderingComposer,
      $$ShoppingItemsTableAnnotationComposer,
      $$ShoppingItemsTableCreateCompanionBuilder,
      $$ShoppingItemsTableUpdateCompanionBuilder,
      (ShoppingItem, $$ShoppingItemsTableReferences),
      ShoppingItem,
      PrefetchHooks Function({bool mealPlanId, bool ingredientId})
    >;
typedef $$PantryItemsTableCreateCompanionBuilder =
    PantryItemsCompanion Function({
      required String id,
      Value<String?> ingredientId,
      required String name,
      required String normalizedName,
      required double quantity,
      required String unit,
      Value<String> lidlAisle,
      Value<DateTime?> expiryDate,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$PantryItemsTableUpdateCompanionBuilder =
    PantryItemsCompanion Function({
      Value<String> id,
      Value<String?> ingredientId,
      Value<String> name,
      Value<String> normalizedName,
      Value<double> quantity,
      Value<String> unit,
      Value<String> lidlAisle,
      Value<DateTime?> expiryDate,
      Value<DateTime> addedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PantryItemsTableReferences
    extends BaseReferences<_$AppDatabase, $PantryItemsTable, PantryItem> {
  $$PantryItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $IngredientsTable _ingredientIdTable(_$AppDatabase db) => db
      .ingredients
      .createAlias('pantry_items__ingredient_id__ingredients__id');

  $$IngredientsTableProcessedTableManager? get ingredientId {
    final $_column = $_itemColumn<String>('ingredient_id');
    if ($_column == null) return null;
    final manager = $$IngredientsTableTableManager(
      $_db,
      $_db.ingredients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ingredientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PantryItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PantryItemsTable> {
  $$PantryItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lidlAisle => $composableBuilder(
    column: $table.lidlAisle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$IngredientsTableFilterComposer get ingredientId {
    final $$IngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableFilterComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PantryItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PantryItemsTable> {
  $$PantryItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lidlAisle => $composableBuilder(
    column: $table.lidlAisle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$IngredientsTableOrderingComposer get ingredientId {
    final $$IngredientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableOrderingComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PantryItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PantryItemsTable> {
  $$PantryItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get lidlAisle =>
      $composableBuilder(column: $table.lidlAisle, builder: (column) => column);

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$IngredientsTableAnnotationComposer get ingredientId {
    final $$IngredientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ingredientId,
      referencedTable: $db.ingredients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientsTableAnnotationComposer(
            $db: $db,
            $table: $db.ingredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PantryItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PantryItemsTable,
          PantryItem,
          $$PantryItemsTableFilterComposer,
          $$PantryItemsTableOrderingComposer,
          $$PantryItemsTableAnnotationComposer,
          $$PantryItemsTableCreateCompanionBuilder,
          $$PantryItemsTableUpdateCompanionBuilder,
          (PantryItem, $$PantryItemsTableReferences),
          PantryItem,
          PrefetchHooks Function({bool ingredientId})
        > {
  $$PantryItemsTableTableManager(_$AppDatabase db, $PantryItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PantryItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PantryItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PantryItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> ingredientId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> lidlAisle = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PantryItemsCompanion(
                id: id,
                ingredientId: ingredientId,
                name: name,
                normalizedName: normalizedName,
                quantity: quantity,
                unit: unit,
                lidlAisle: lidlAisle,
                expiryDate: expiryDate,
                addedAt: addedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> ingredientId = const Value.absent(),
                required String name,
                required String normalizedName,
                required double quantity,
                required String unit,
                Value<String> lidlAisle = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PantryItemsCompanion.insert(
                id: id,
                ingredientId: ingredientId,
                name: name,
                normalizedName: normalizedName,
                quantity: quantity,
                unit: unit,
                lidlAisle: lidlAisle,
                expiryDate: expiryDate,
                addedAt: addedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PantryItemsTable, PantryItem>(table),
                  $$PantryItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ingredientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ingredientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ingredientId,
                        referencedTable: $$PantryItemsTableReferences
                            ._ingredientIdTable(db),
                        referencedColumn: $$PantryItemsTableReferences
                            ._ingredientIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PantryItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PantryItemsTable,
      PantryItem,
      $$PantryItemsTableFilterComposer,
      $$PantryItemsTableOrderingComposer,
      $$PantryItemsTableAnnotationComposer,
      $$PantryItemsTableCreateCompanionBuilder,
      $$PantryItemsTableUpdateCompanionBuilder,
      (PantryItem, $$PantryItemsTableReferences),
      PantryItem,
      PrefetchHooks Function({bool ingredientId})
    >;
typedef $$UserPreferencesTableTableCreateCompanionBuilder =
    UserPreferencesTableCompanion Function({
      Value<int> id,
      Value<int> householdSize,
      Value<String> dietsJson,
      Value<String> excludedAllergensJson,
      Value<String> excludedIngredientsJson,
      Value<String> enabledMealTypesJson,
      Value<int> maxCookMinutesPerDay,
      Value<double?> weeklyBudgetRon,
      Value<String> favoriteCuisinesJson,
      Value<String> dislikedCuisinesJson,
      Value<String> favoriteIngredientsJson,
      Value<String> dislikedIngredientsJson,
      Value<int?> targetDailyKcal,
      Value<int?> targetDailyProtein,
      Value<String> themeMode,
      Value<bool> onboardingCompleted,
      Value<bool> notifSundayPlanEnabled,
      Value<int> notifSundayPlanHour,
      Value<bool> notifDefrostEnabled,
      Value<bool> notifShoppingEnabled,
      Value<int> notifShoppingWeekday,
      Value<int> notifExpiryDaysBefore,
      Value<String> sex,
      Value<int> age,
      Value<double> heightCm,
      Value<double> weightKg,
      Value<double?> bodyFatPercent,
      Value<bool> useKatchMcArdle,
      Value<String> activityLevel,
      Value<int> gymWorkoutsPerWeek,
      Value<String> fitnessGoal,
      Value<double> weeklyRateKg,
      Value<bool> profileConfigured,
      Value<int?> targetDailyCarbs,
      Value<int?> targetDailyFat,
      Value<bool> macroOverrideEnabled,
      Value<String> mealDistributionJson,
      Value<String?> postWorkoutMealType,
      Value<String> eatingStyle,
      Value<String> preferredFoodGroupsJson,
      Value<String> dislikedCategoriesJson,
      Value<String> boostedTagsJson,
      Value<String> penalizedTagsJson,
    });
typedef $$UserPreferencesTableTableUpdateCompanionBuilder =
    UserPreferencesTableCompanion Function({
      Value<int> id,
      Value<int> householdSize,
      Value<String> dietsJson,
      Value<String> excludedAllergensJson,
      Value<String> excludedIngredientsJson,
      Value<String> enabledMealTypesJson,
      Value<int> maxCookMinutesPerDay,
      Value<double?> weeklyBudgetRon,
      Value<String> favoriteCuisinesJson,
      Value<String> dislikedCuisinesJson,
      Value<String> favoriteIngredientsJson,
      Value<String> dislikedIngredientsJson,
      Value<int?> targetDailyKcal,
      Value<int?> targetDailyProtein,
      Value<String> themeMode,
      Value<bool> onboardingCompleted,
      Value<bool> notifSundayPlanEnabled,
      Value<int> notifSundayPlanHour,
      Value<bool> notifDefrostEnabled,
      Value<bool> notifShoppingEnabled,
      Value<int> notifShoppingWeekday,
      Value<int> notifExpiryDaysBefore,
      Value<String> sex,
      Value<int> age,
      Value<double> heightCm,
      Value<double> weightKg,
      Value<double?> bodyFatPercent,
      Value<bool> useKatchMcArdle,
      Value<String> activityLevel,
      Value<int> gymWorkoutsPerWeek,
      Value<String> fitnessGoal,
      Value<double> weeklyRateKg,
      Value<bool> profileConfigured,
      Value<int?> targetDailyCarbs,
      Value<int?> targetDailyFat,
      Value<bool> macroOverrideEnabled,
      Value<String> mealDistributionJson,
      Value<String?> postWorkoutMealType,
      Value<String> eatingStyle,
      Value<String> preferredFoodGroupsJson,
      Value<String> dislikedCategoriesJson,
      Value<String> boostedTagsJson,
      Value<String> penalizedTagsJson,
    });

class $$UserPreferencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserPreferencesTableTable> {
  $$UserPreferencesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get householdSize => $composableBuilder(
    column: $table.householdSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dietsJson => $composableBuilder(
    column: $table.dietsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get excludedAllergensJson => $composableBuilder(
    column: $table.excludedAllergensJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get excludedIngredientsJson => $composableBuilder(
    column: $table.excludedIngredientsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enabledMealTypesJson => $composableBuilder(
    column: $table.enabledMealTypesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxCookMinutesPerDay => $composableBuilder(
    column: $table.maxCookMinutesPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weeklyBudgetRon => $composableBuilder(
    column: $table.weeklyBudgetRon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get favoriteCuisinesJson => $composableBuilder(
    column: $table.favoriteCuisinesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dislikedCuisinesJson => $composableBuilder(
    column: $table.dislikedCuisinesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get favoriteIngredientsJson => $composableBuilder(
    column: $table.favoriteIngredientsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dislikedIngredientsJson => $composableBuilder(
    column: $table.dislikedIngredientsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDailyKcal => $composableBuilder(
    column: $table.targetDailyKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDailyProtein => $composableBuilder(
    column: $table.targetDailyProtein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifSundayPlanEnabled => $composableBuilder(
    column: $table.notifSundayPlanEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notifSundayPlanHour => $composableBuilder(
    column: $table.notifSundayPlanHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifDefrostEnabled => $composableBuilder(
    column: $table.notifDefrostEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifShoppingEnabled => $composableBuilder(
    column: $table.notifShoppingEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notifShoppingWeekday => $composableBuilder(
    column: $table.notifShoppingWeekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notifExpiryDaysBefore => $composableBuilder(
    column: $table.notifExpiryDaysBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyFatPercent => $composableBuilder(
    column: $table.bodyFatPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get useKatchMcArdle => $composableBuilder(
    column: $table.useKatchMcArdle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gymWorkoutsPerWeek => $composableBuilder(
    column: $table.gymWorkoutsPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fitnessGoal => $composableBuilder(
    column: $table.fitnessGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weeklyRateKg => $composableBuilder(
    column: $table.weeklyRateKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get profileConfigured => $composableBuilder(
    column: $table.profileConfigured,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDailyCarbs => $composableBuilder(
    column: $table.targetDailyCarbs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDailyFat => $composableBuilder(
    column: $table.targetDailyFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get macroOverrideEnabled => $composableBuilder(
    column: $table.macroOverrideEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealDistributionJson => $composableBuilder(
    column: $table.mealDistributionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get postWorkoutMealType => $composableBuilder(
    column: $table.postWorkoutMealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eatingStyle => $composableBuilder(
    column: $table.eatingStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredFoodGroupsJson => $composableBuilder(
    column: $table.preferredFoodGroupsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dislikedCategoriesJson => $composableBuilder(
    column: $table.dislikedCategoriesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get boostedTagsJson => $composableBuilder(
    column: $table.boostedTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penalizedTagsJson => $composableBuilder(
    column: $table.penalizedTagsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserPreferencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPreferencesTableTable> {
  $$UserPreferencesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get householdSize => $composableBuilder(
    column: $table.householdSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietsJson => $composableBuilder(
    column: $table.dietsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get excludedAllergensJson => $composableBuilder(
    column: $table.excludedAllergensJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get excludedIngredientsJson => $composableBuilder(
    column: $table.excludedIngredientsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enabledMealTypesJson => $composableBuilder(
    column: $table.enabledMealTypesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxCookMinutesPerDay => $composableBuilder(
    column: $table.maxCookMinutesPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weeklyBudgetRon => $composableBuilder(
    column: $table.weeklyBudgetRon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get favoriteCuisinesJson => $composableBuilder(
    column: $table.favoriteCuisinesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dislikedCuisinesJson => $composableBuilder(
    column: $table.dislikedCuisinesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get favoriteIngredientsJson => $composableBuilder(
    column: $table.favoriteIngredientsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dislikedIngredientsJson => $composableBuilder(
    column: $table.dislikedIngredientsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDailyKcal => $composableBuilder(
    column: $table.targetDailyKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDailyProtein => $composableBuilder(
    column: $table.targetDailyProtein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifSundayPlanEnabled => $composableBuilder(
    column: $table.notifSundayPlanEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notifSundayPlanHour => $composableBuilder(
    column: $table.notifSundayPlanHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifDefrostEnabled => $composableBuilder(
    column: $table.notifDefrostEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifShoppingEnabled => $composableBuilder(
    column: $table.notifShoppingEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notifShoppingWeekday => $composableBuilder(
    column: $table.notifShoppingWeekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notifExpiryDaysBefore => $composableBuilder(
    column: $table.notifExpiryDaysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyFatPercent => $composableBuilder(
    column: $table.bodyFatPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get useKatchMcArdle => $composableBuilder(
    column: $table.useKatchMcArdle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gymWorkoutsPerWeek => $composableBuilder(
    column: $table.gymWorkoutsPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fitnessGoal => $composableBuilder(
    column: $table.fitnessGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weeklyRateKg => $composableBuilder(
    column: $table.weeklyRateKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get profileConfigured => $composableBuilder(
    column: $table.profileConfigured,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDailyCarbs => $composableBuilder(
    column: $table.targetDailyCarbs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDailyFat => $composableBuilder(
    column: $table.targetDailyFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get macroOverrideEnabled => $composableBuilder(
    column: $table.macroOverrideEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealDistributionJson => $composableBuilder(
    column: $table.mealDistributionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postWorkoutMealType => $composableBuilder(
    column: $table.postWorkoutMealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eatingStyle => $composableBuilder(
    column: $table.eatingStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredFoodGroupsJson => $composableBuilder(
    column: $table.preferredFoodGroupsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dislikedCategoriesJson => $composableBuilder(
    column: $table.dislikedCategoriesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get boostedTagsJson => $composableBuilder(
    column: $table.boostedTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penalizedTagsJson => $composableBuilder(
    column: $table.penalizedTagsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserPreferencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPreferencesTableTable> {
  $$UserPreferencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get householdSize => $composableBuilder(
    column: $table.householdSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dietsJson =>
      $composableBuilder(column: $table.dietsJson, builder: (column) => column);

  GeneratedColumn<String> get excludedAllergensJson => $composableBuilder(
    column: $table.excludedAllergensJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get excludedIngredientsJson => $composableBuilder(
    column: $table.excludedIngredientsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get enabledMealTypesJson => $composableBuilder(
    column: $table.enabledMealTypesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxCookMinutesPerDay => $composableBuilder(
    column: $table.maxCookMinutesPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weeklyBudgetRon => $composableBuilder(
    column: $table.weeklyBudgetRon,
    builder: (column) => column,
  );

  GeneratedColumn<String> get favoriteCuisinesJson => $composableBuilder(
    column: $table.favoriteCuisinesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dislikedCuisinesJson => $composableBuilder(
    column: $table.dislikedCuisinesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get favoriteIngredientsJson => $composableBuilder(
    column: $table.favoriteIngredientsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dislikedIngredientsJson => $composableBuilder(
    column: $table.dislikedIngredientsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetDailyKcal => $composableBuilder(
    column: $table.targetDailyKcal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetDailyProtein => $composableBuilder(
    column: $table.targetDailyProtein,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifSundayPlanEnabled => $composableBuilder(
    column: $table.notifSundayPlanEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notifSundayPlanHour => $composableBuilder(
    column: $table.notifSundayPlanHour,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifDefrostEnabled => $composableBuilder(
    column: $table.notifDefrostEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifShoppingEnabled => $composableBuilder(
    column: $table.notifShoppingEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notifShoppingWeekday => $composableBuilder(
    column: $table.notifShoppingWeekday,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notifExpiryDaysBefore => $composableBuilder(
    column: $table.notifExpiryDaysBefore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get bodyFatPercent => $composableBuilder(
    column: $table.bodyFatPercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get useKatchMcArdle => $composableBuilder(
    column: $table.useKatchMcArdle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gymWorkoutsPerWeek => $composableBuilder(
    column: $table.gymWorkoutsPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fitnessGoal => $composableBuilder(
    column: $table.fitnessGoal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weeklyRateKg => $composableBuilder(
    column: $table.weeklyRateKg,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get profileConfigured => $composableBuilder(
    column: $table.profileConfigured,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetDailyCarbs => $composableBuilder(
    column: $table.targetDailyCarbs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetDailyFat => $composableBuilder(
    column: $table.targetDailyFat,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get macroOverrideEnabled => $composableBuilder(
    column: $table.macroOverrideEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mealDistributionJson => $composableBuilder(
    column: $table.mealDistributionJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get postWorkoutMealType => $composableBuilder(
    column: $table.postWorkoutMealType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eatingStyle => $composableBuilder(
    column: $table.eatingStyle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredFoodGroupsJson => $composableBuilder(
    column: $table.preferredFoodGroupsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dislikedCategoriesJson => $composableBuilder(
    column: $table.dislikedCategoriesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get boostedTagsJson => $composableBuilder(
    column: $table.boostedTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get penalizedTagsJson => $composableBuilder(
    column: $table.penalizedTagsJson,
    builder: (column) => column,
  );
}

class $$UserPreferencesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserPreferencesTableTable,
          UserPreferencesTableData,
          $$UserPreferencesTableTableFilterComposer,
          $$UserPreferencesTableTableOrderingComposer,
          $$UserPreferencesTableTableAnnotationComposer,
          $$UserPreferencesTableTableCreateCompanionBuilder,
          $$UserPreferencesTableTableUpdateCompanionBuilder,
          (
            UserPreferencesTableData,
            BaseReferences<
              _$AppDatabase,
              $UserPreferencesTableTable,
              UserPreferencesTableData
            >,
          ),
          UserPreferencesTableData,
          PrefetchHooks Function()
        > {
  $$UserPreferencesTableTableTableManager(
    _$AppDatabase db,
    $UserPreferencesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPreferencesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPreferencesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserPreferencesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> householdSize = const Value.absent(),
                Value<String> dietsJson = const Value.absent(),
                Value<String> excludedAllergensJson = const Value.absent(),
                Value<String> excludedIngredientsJson = const Value.absent(),
                Value<String> enabledMealTypesJson = const Value.absent(),
                Value<int> maxCookMinutesPerDay = const Value.absent(),
                Value<double?> weeklyBudgetRon = const Value.absent(),
                Value<String> favoriteCuisinesJson = const Value.absent(),
                Value<String> dislikedCuisinesJson = const Value.absent(),
                Value<String> favoriteIngredientsJson = const Value.absent(),
                Value<String> dislikedIngredientsJson = const Value.absent(),
                Value<int?> targetDailyKcal = const Value.absent(),
                Value<int?> targetDailyProtein = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> notifSundayPlanEnabled = const Value.absent(),
                Value<int> notifSundayPlanHour = const Value.absent(),
                Value<bool> notifDefrostEnabled = const Value.absent(),
                Value<bool> notifShoppingEnabled = const Value.absent(),
                Value<int> notifShoppingWeekday = const Value.absent(),
                Value<int> notifExpiryDaysBefore = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<double?> bodyFatPercent = const Value.absent(),
                Value<bool> useKatchMcArdle = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<int> gymWorkoutsPerWeek = const Value.absent(),
                Value<String> fitnessGoal = const Value.absent(),
                Value<double> weeklyRateKg = const Value.absent(),
                Value<bool> profileConfigured = const Value.absent(),
                Value<int?> targetDailyCarbs = const Value.absent(),
                Value<int?> targetDailyFat = const Value.absent(),
                Value<bool> macroOverrideEnabled = const Value.absent(),
                Value<String> mealDistributionJson = const Value.absent(),
                Value<String?> postWorkoutMealType = const Value.absent(),
                Value<String> eatingStyle = const Value.absent(),
                Value<String> preferredFoodGroupsJson = const Value.absent(),
                Value<String> dislikedCategoriesJson = const Value.absent(),
                Value<String> boostedTagsJson = const Value.absent(),
                Value<String> penalizedTagsJson = const Value.absent(),
              }) => UserPreferencesTableCompanion(
                id: id,
                householdSize: householdSize,
                dietsJson: dietsJson,
                excludedAllergensJson: excludedAllergensJson,
                excludedIngredientsJson: excludedIngredientsJson,
                enabledMealTypesJson: enabledMealTypesJson,
                maxCookMinutesPerDay: maxCookMinutesPerDay,
                weeklyBudgetRon: weeklyBudgetRon,
                favoriteCuisinesJson: favoriteCuisinesJson,
                dislikedCuisinesJson: dislikedCuisinesJson,
                favoriteIngredientsJson: favoriteIngredientsJson,
                dislikedIngredientsJson: dislikedIngredientsJson,
                targetDailyKcal: targetDailyKcal,
                targetDailyProtein: targetDailyProtein,
                themeMode: themeMode,
                onboardingCompleted: onboardingCompleted,
                notifSundayPlanEnabled: notifSundayPlanEnabled,
                notifSundayPlanHour: notifSundayPlanHour,
                notifDefrostEnabled: notifDefrostEnabled,
                notifShoppingEnabled: notifShoppingEnabled,
                notifShoppingWeekday: notifShoppingWeekday,
                notifExpiryDaysBefore: notifExpiryDaysBefore,
                sex: sex,
                age: age,
                heightCm: heightCm,
                weightKg: weightKg,
                bodyFatPercent: bodyFatPercent,
                useKatchMcArdle: useKatchMcArdle,
                activityLevel: activityLevel,
                gymWorkoutsPerWeek: gymWorkoutsPerWeek,
                fitnessGoal: fitnessGoal,
                weeklyRateKg: weeklyRateKg,
                profileConfigured: profileConfigured,
                targetDailyCarbs: targetDailyCarbs,
                targetDailyFat: targetDailyFat,
                macroOverrideEnabled: macroOverrideEnabled,
                mealDistributionJson: mealDistributionJson,
                postWorkoutMealType: postWorkoutMealType,
                eatingStyle: eatingStyle,
                preferredFoodGroupsJson: preferredFoodGroupsJson,
                dislikedCategoriesJson: dislikedCategoriesJson,
                boostedTagsJson: boostedTagsJson,
                penalizedTagsJson: penalizedTagsJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> householdSize = const Value.absent(),
                Value<String> dietsJson = const Value.absent(),
                Value<String> excludedAllergensJson = const Value.absent(),
                Value<String> excludedIngredientsJson = const Value.absent(),
                Value<String> enabledMealTypesJson = const Value.absent(),
                Value<int> maxCookMinutesPerDay = const Value.absent(),
                Value<double?> weeklyBudgetRon = const Value.absent(),
                Value<String> favoriteCuisinesJson = const Value.absent(),
                Value<String> dislikedCuisinesJson = const Value.absent(),
                Value<String> favoriteIngredientsJson = const Value.absent(),
                Value<String> dislikedIngredientsJson = const Value.absent(),
                Value<int?> targetDailyKcal = const Value.absent(),
                Value<int?> targetDailyProtein = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> notifSundayPlanEnabled = const Value.absent(),
                Value<int> notifSundayPlanHour = const Value.absent(),
                Value<bool> notifDefrostEnabled = const Value.absent(),
                Value<bool> notifShoppingEnabled = const Value.absent(),
                Value<int> notifShoppingWeekday = const Value.absent(),
                Value<int> notifExpiryDaysBefore = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<double?> bodyFatPercent = const Value.absent(),
                Value<bool> useKatchMcArdle = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<int> gymWorkoutsPerWeek = const Value.absent(),
                Value<String> fitnessGoal = const Value.absent(),
                Value<double> weeklyRateKg = const Value.absent(),
                Value<bool> profileConfigured = const Value.absent(),
                Value<int?> targetDailyCarbs = const Value.absent(),
                Value<int?> targetDailyFat = const Value.absent(),
                Value<bool> macroOverrideEnabled = const Value.absent(),
                Value<String> mealDistributionJson = const Value.absent(),
                Value<String?> postWorkoutMealType = const Value.absent(),
                Value<String> eatingStyle = const Value.absent(),
                Value<String> preferredFoodGroupsJson = const Value.absent(),
                Value<String> dislikedCategoriesJson = const Value.absent(),
                Value<String> boostedTagsJson = const Value.absent(),
                Value<String> penalizedTagsJson = const Value.absent(),
              }) => UserPreferencesTableCompanion.insert(
                id: id,
                householdSize: householdSize,
                dietsJson: dietsJson,
                excludedAllergensJson: excludedAllergensJson,
                excludedIngredientsJson: excludedIngredientsJson,
                enabledMealTypesJson: enabledMealTypesJson,
                maxCookMinutesPerDay: maxCookMinutesPerDay,
                weeklyBudgetRon: weeklyBudgetRon,
                favoriteCuisinesJson: favoriteCuisinesJson,
                dislikedCuisinesJson: dislikedCuisinesJson,
                favoriteIngredientsJson: favoriteIngredientsJson,
                dislikedIngredientsJson: dislikedIngredientsJson,
                targetDailyKcal: targetDailyKcal,
                targetDailyProtein: targetDailyProtein,
                themeMode: themeMode,
                onboardingCompleted: onboardingCompleted,
                notifSundayPlanEnabled: notifSundayPlanEnabled,
                notifSundayPlanHour: notifSundayPlanHour,
                notifDefrostEnabled: notifDefrostEnabled,
                notifShoppingEnabled: notifShoppingEnabled,
                notifShoppingWeekday: notifShoppingWeekday,
                notifExpiryDaysBefore: notifExpiryDaysBefore,
                sex: sex,
                age: age,
                heightCm: heightCm,
                weightKg: weightKg,
                bodyFatPercent: bodyFatPercent,
                useKatchMcArdle: useKatchMcArdle,
                activityLevel: activityLevel,
                gymWorkoutsPerWeek: gymWorkoutsPerWeek,
                fitnessGoal: fitnessGoal,
                weeklyRateKg: weeklyRateKg,
                profileConfigured: profileConfigured,
                targetDailyCarbs: targetDailyCarbs,
                targetDailyFat: targetDailyFat,
                macroOverrideEnabled: macroOverrideEnabled,
                mealDistributionJson: mealDistributionJson,
                postWorkoutMealType: postWorkoutMealType,
                eatingStyle: eatingStyle,
                preferredFoodGroupsJson: preferredFoodGroupsJson,
                dislikedCategoriesJson: dislikedCategoriesJson,
                boostedTagsJson: boostedTagsJson,
                penalizedTagsJson: penalizedTagsJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $UserPreferencesTableTable,
                    UserPreferencesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserPreferencesTableTable,
                    UserPreferencesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserPreferencesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserPreferencesTableTable,
      UserPreferencesTableData,
      $$UserPreferencesTableTableFilterComposer,
      $$UserPreferencesTableTableOrderingComposer,
      $$UserPreferencesTableTableAnnotationComposer,
      $$UserPreferencesTableTableCreateCompanionBuilder,
      $$UserPreferencesTableTableUpdateCompanionBuilder,
      (
        UserPreferencesTableData,
        BaseReferences<
          _$AppDatabase,
          $UserPreferencesTableTable,
          UserPreferencesTableData
        >,
      ),
      UserPreferencesTableData,
      PrefetchHooks Function()
    >;
typedef $$CookingHistoryEntriesTableCreateCompanionBuilder =
    CookingHistoryEntriesCompanion Function({
      Value<int> id,
      required String recipeId,
      Value<DateTime> cookedAt,
      Value<int> servings,
      Value<String?> notes,
    });
typedef $$CookingHistoryEntriesTableUpdateCompanionBuilder =
    CookingHistoryEntriesCompanion Function({
      Value<int> id,
      Value<String> recipeId,
      Value<DateTime> cookedAt,
      Value<int> servings,
      Value<String?> notes,
    });

final class $$CookingHistoryEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CookingHistoryEntriesTable,
          CookingHistoryEntry
        > {
  $$CookingHistoryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('cooking_history_entries__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CookingHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CookingHistoryEntriesTable> {
  $$CookingHistoryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cookedAt => $composableBuilder(
    column: $table.cookedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CookingHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CookingHistoryEntriesTable> {
  $$CookingHistoryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cookedAt => $composableBuilder(
    column: $table.cookedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CookingHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CookingHistoryEntriesTable> {
  $$CookingHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get cookedAt =>
      $composableBuilder(column: $table.cookedAt, builder: (column) => column);

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CookingHistoryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CookingHistoryEntriesTable,
          CookingHistoryEntry,
          $$CookingHistoryEntriesTableFilterComposer,
          $$CookingHistoryEntriesTableOrderingComposer,
          $$CookingHistoryEntriesTableAnnotationComposer,
          $$CookingHistoryEntriesTableCreateCompanionBuilder,
          $$CookingHistoryEntriesTableUpdateCompanionBuilder,
          (CookingHistoryEntry, $$CookingHistoryEntriesTableReferences),
          CookingHistoryEntry,
          PrefetchHooks Function({bool recipeId})
        > {
  $$CookingHistoryEntriesTableTableManager(
    _$AppDatabase db,
    $CookingHistoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CookingHistoryEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CookingHistoryEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CookingHistoryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<DateTime> cookedAt = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => CookingHistoryEntriesCompanion(
                id: id,
                recipeId: recipeId,
                cookedAt: cookedAt,
                servings: servings,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String recipeId,
                Value<DateTime> cookedAt = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => CookingHistoryEntriesCompanion.insert(
                id: id,
                recipeId: recipeId,
                cookedAt: cookedAt,
                servings: servings,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CookingHistoryEntriesTable, CookingHistoryEntry>(
                    table,
                  ),
                  $$CookingHistoryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$CookingHistoryEntriesTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$CookingHistoryEntriesTableReferences
                            ._recipeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CookingHistoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CookingHistoryEntriesTable,
      CookingHistoryEntry,
      $$CookingHistoryEntriesTableFilterComposer,
      $$CookingHistoryEntriesTableOrderingComposer,
      $$CookingHistoryEntriesTableAnnotationComposer,
      $$CookingHistoryEntriesTableCreateCompanionBuilder,
      $$CookingHistoryEntriesTableUpdateCompanionBuilder,
      (CookingHistoryEntry, $$CookingHistoryEntriesTableReferences),
      CookingHistoryEntry,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$WeightLogsTableCreateCompanionBuilder = WeightLogsCompanion Function({
  Value<int> id,
  required DateTime date,
  required double weightKg,
  Value<double?> bodyFatPercent,
  Value<String?> notes,
});
typedef $$WeightLogsTableUpdateCompanionBuilder = WeightLogsCompanion Function({
  Value<int> id,
  Value<DateTime> date,
  Value<double> weightKg,
  Value<double?> bodyFatPercent,
  Value<String?> notes,
});

class $$WeightLogsTableFilterComposer
    extends Composer<_$AppDatabase, $WeightLogsTable> {
  $$WeightLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyFatPercent => $composableBuilder(
    column: $table.bodyFatPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeightLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightLogsTable> {
  $$WeightLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyFatPercent => $composableBuilder(
    column: $table.bodyFatPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeightLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightLogsTable> {
  $$WeightLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get bodyFatPercent => $composableBuilder(
    column: $table.bodyFatPercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$WeightLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightLogsTable,
          WeightLog,
          $$WeightLogsTableFilterComposer,
          $$WeightLogsTableOrderingComposer,
          $$WeightLogsTableAnnotationComposer,
          $$WeightLogsTableCreateCompanionBuilder,
          $$WeightLogsTableUpdateCompanionBuilder,
          (
            WeightLog,
            BaseReferences<_$AppDatabase, $WeightLogsTable, WeightLog>,
          ),
          WeightLog,
          PrefetchHooks Function()
        > {
  $$WeightLogsTableTableManager(_$AppDatabase db, $WeightLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<double?> bodyFatPercent = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => WeightLogsCompanion(
                id: id,
                date: date,
                weightKg: weightKg,
                bodyFatPercent: bodyFatPercent,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required double weightKg,
                Value<double?> bodyFatPercent = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => WeightLogsCompanion.insert(
                id: id,
                date: date,
                weightKg: weightKg,
                bodyFatPercent: bodyFatPercent,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeightLogsTable, WeightLog>(table),
                  BaseReferences<_$AppDatabase, $WeightLogsTable, WeightLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeightLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightLogsTable,
      WeightLog,
      $$WeightLogsTableFilterComposer,
      $$WeightLogsTableOrderingComposer,
      $$WeightLogsTableAnnotationComposer,
      $$WeightLogsTableCreateCompanionBuilder,
      $$WeightLogsTableUpdateCompanionBuilder,
      (WeightLog, BaseReferences<_$AppDatabase, $WeightLogsTable, WeightLog>),
      WeightLog,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RecipesTableTableManager get recipes =>
      $$RecipesTableTableManager(_db, _db.recipes);
  $$IngredientsTableTableManager get ingredients =>
      $$IngredientsTableTableManager(_db, _db.ingredients);
  $$RecipeIngredientsTableTableManager get recipeIngredients =>
      $$RecipeIngredientsTableTableManager(_db, _db.recipeIngredients);
  $$MealPlansTableTableManager get mealPlans =>
      $$MealPlansTableTableManager(_db, _db.mealPlans);
  $$PlannedMealsTableTableManager get plannedMeals =>
      $$PlannedMealsTableTableManager(_db, _db.plannedMeals);
  $$ShoppingItemsTableTableManager get shoppingItems =>
      $$ShoppingItemsTableTableManager(_db, _db.shoppingItems);
  $$PantryItemsTableTableManager get pantryItems =>
      $$PantryItemsTableTableManager(_db, _db.pantryItems);
  $$UserPreferencesTableTableTableManager get userPreferencesTable =>
      $$UserPreferencesTableTableTableManager(_db, _db.userPreferencesTable);
  $$CookingHistoryEntriesTableTableManager get cookingHistoryEntries =>
      $$CookingHistoryEntriesTableTableManager(_db, _db.cookingHistoryEntries);
  $$WeightLogsTableTableManager get weightLogs =>
      $$WeightLogsTableTableManager(_db, _db.weightLogs);
}
