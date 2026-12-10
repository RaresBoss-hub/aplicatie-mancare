import 'package:drift/drift.dart';

@TableIndex(name: 'idx_recipes_blocked_fav', columns: {#isBlocked, #isFavorite})
@TableIndex(name: 'idx_recipes_cuisine', columns: {#cuisine})
@TableIndex(name: 'idx_recipes_category', columns: {#imageCategory})
@TableIndex(name: 'idx_recipes_nutrition', columns: {#kcalPerServing, #proteinPerServing})
class Recipes extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get imagePath => text().nullable()();
  TextColumn get imageCategory => text().withDefault(const Constant('pan'))();
  IntColumn get prepMinutes => integer().withDefault(const Constant(10))();
  IntColumn get cookMinutes => integer().withDefault(const Constant(20))();
  IntColumn get defaultServings => integer().withDefault(const Constant(2))();
  TextColumn get difficulty => text().withDefault(const Constant('usor'))();
  TextColumn get cuisine => text().withDefault(const Constant('Românească'))();
  TextColumn get mealTypesJson => text().withDefault(const Constant('["pranz"]'))();
  TextColumn get dietTagsJson => text().withDefault(const Constant('["omnivor"]'))();
  TextColumn get proteinSource => text().withDefault(const Constant('vegetal'))();
  IntColumn get kcalPerServing => integer().withDefault(const Constant(350))();
  RealColumn get proteinPerServing => real().withDefault(const Constant(15.0))();
  RealColumn get carbsPerServing => real().withDefault(const Constant(35.0))();
  RealColumn get fatPerServing => real().withDefault(const Constant(12.0))();
  TextColumn get stepsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get rating => integer().withDefault(const Constant(0))();
  BoolColumn get isBlocked => boolean().withDefault(const Constant(false))();
  IntColumn get timesCooked => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastCookedAt => dateTime().nullable()();
  TextColumn get sourceUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  // v2: etichete fitness (high_protein, meal_prep, post_antrenament, rapid, bulk, cut)
  TextColumn get fitnessTagsJson => text().withDefault(const Constant('[]'))();
  // v2: grupe alimentare (pui_curcan, vita, porc_slab, peste_fructe_mare, oua, lactate_proteice, carbo_complecsi, gatite_consistente, salate, humus, tofu, quinoa, linte_naut, supe_crema)
  TextColumn get foodGroupsJson => text().withDefault(const Constant('[]'))();
  IntColumn get seedVersion => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

class Ingredients extends Table {
  TextColumn get id => text()();
  TextColumn get canonicalName => text()();
  TextColumn get normalizedName => text().unique()();
  TextColumn get defaultLidlAisle => text().withDefault(const Constant('altele'))();
  TextColumn get defaultUnit => text().withDefault(const Constant('g'))();
  TextColumn get allergenTagsJson => text().withDefault(const Constant('[]'))();
  RealColumn get estimatedPrice => real().nullable()();
  RealColumn get priceReferenceQty => real().nullable()();
  TextColumn get priceReferenceUnit => text().nullable()();
  // v3: true = preț confirmat/introdus de utilizator; false = preț orientativ (estimat)
  BoolColumn get isUserPrice => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_recipe_ings_recipe', columns: {#recipeId})
@TableIndex(name: 'idx_recipe_ings_ingredient', columns: {#ingredientId})
class RecipeIngredients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get recipeId =>
      text().references(Recipes, #id, onDelete: KeyAction.cascade)();
  TextColumn get ingredientId => text().references(Ingredients, #id)();
  TextColumn get displayName => text()();
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isOptional => boolean().withDefault(const Constant(false))();
}

class MealPlans extends Table {
  TextColumn get id => text()();
  DateTimeColumn get weekStartDate => dateTime().unique()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_planned_meals_plan', columns: {#mealPlanId})
@TableIndex(name: 'idx_planned_meals_date', columns: {#date})
class PlannedMeals extends Table {
  TextColumn get id => text()();
  TextColumn get mealPlanId =>
      text().references(MealPlans, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get date => dateTime()();
  TextColumn get mealType => text()();
  TextColumn get recipeId =>
      text().nullable().references(Recipes, #id, onDelete: KeyAction.setNull)();
  TextColumn get customTitle => text().nullable()();
  IntColumn get servings => integer().withDefault(const Constant(2))();
  BoolColumn get isLocked => boolean().withDefault(const Constant(false))();
  BoolColumn get isCooked => boolean().withDefault(const Constant(false))();
  BoolColumn get isLeftover => boolean().withDefault(const Constant(false))();
  TextColumn get sourcePlannedMealId => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  // v2: scalare fină per persoană (ex. 1.25×) pentru încadrare în ±5% kcal și >=90% proteine
  RealColumn get servingsScale => real().withDefault(const Constant(1.0))();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_shopping_items_plan', columns: {#mealPlanId})
class ShoppingItems extends Table {
  TextColumn get id => text()();
  TextColumn get mealPlanId =>
      text().nullable().references(MealPlans, #id, onDelete: KeyAction.cascade)();
  TextColumn get ingredientId => text()
      .nullable()
      .references(Ingredients, #id, onDelete: KeyAction.setNull)();
  TextColumn get name => text()();
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  TextColumn get lidlAisle => text().withDefault(const Constant('altele'))();
  BoolColumn get isChecked => boolean().withDefault(const Constant(false))();
  RealColumn get estimatedPrice => real().nullable()();
  BoolColumn get isManual => boolean().withDefault(const Constant(false))();
  DateTimeColumn get forDate => dateTime().nullable()();
  BoolColumn get addedToPantry => boolean().withDefault(const Constant(false))();
  // v3: rotunjire la pachet Lidl, bază de cămară („am deja”) și status preț
  RealColumn get neededQuantity => real().nullable()();
  TextColumn get neededUnit => text().nullable()();
  TextColumn get packDescription => text().nullable()();
  BoolColumn get isPantryStaple => boolean().withDefault(const Constant(false))();
  BoolColumn get haveAtHome => boolean().withDefault(const Constant(false))();
  BoolColumn get isPriceConfirmed =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class PantryItems extends Table {
  TextColumn get id => text()();
  TextColumn get ingredientId => text()
      .nullable()
      .references(Ingredients, #id, onDelete: KeyAction.setNull)();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  TextColumn get lidlAisle => text().withDefault(const Constant('altele'))();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class UserPreferencesTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get householdSize => integer().withDefault(const Constant(2))();
  TextColumn get dietsJson => text().withDefault(const Constant('["omnivor"]'))();
  TextColumn get excludedAllergensJson => text().withDefault(const Constant('[]'))();
  TextColumn get excludedIngredientsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get enabledMealTypesJson =>
      text().withDefault(const Constant('["mic_dejun","pranz","cina"]'))();
  IntColumn get maxCookMinutesPerDay => integer().withDefault(const Constant(45))();
  RealColumn get weeklyBudgetRon => real().nullable()();
  TextColumn get favoriteCuisinesJson =>
      text().withDefault(const Constant('["Românească","Italiană"]'))();
  TextColumn get dislikedCuisinesJson => text().withDefault(const Constant('[]'))();
  TextColumn get favoriteIngredientsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get dislikedIngredientsJson =>
      text().withDefault(const Constant('[]'))();
  IntColumn get targetDailyKcal => integer().nullable()();
  IntColumn get targetDailyProtein => integer().nullable()();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get notifSundayPlanEnabled =>
      boolean().withDefault(const Constant(true))();
  IntColumn get notifSundayPlanHour => integer().withDefault(const Constant(19))();
  BoolColumn get notifDefrostEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get notifShoppingEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get notifShoppingWeekday => integer().withDefault(const Constant(6))();
  IntColumn get notifExpiryDaysBefore => integer().withDefault(const Constant(3))();

  // ---- v2: Profil corporal & calcul calorii/macro orientat spre sală ----
  TextColumn get sex => text().withDefault(const Constant('male'))();
  IntColumn get age => integer().withDefault(const Constant(28))();
  RealColumn get heightCm => real().withDefault(const Constant(178.0))();
  RealColumn get weightKg => real().withDefault(const Constant(80.0))();
  RealColumn get bodyFatPercent => real().nullable()();
  BoolColumn get useKatchMcArdle =>
      boolean().withDefault(const Constant(false))();
  TextColumn get activityLevel =>
      text().withDefault(const Constant('moderate'))();
  IntColumn get gymWorkoutsPerWeek => integer().withDefault(const Constant(4))();
  TextColumn get fitnessGoal => text().withDefault(const Constant('maintain'))();
  RealColumn get weeklyRateKg => real().withDefault(const Constant(0.0))();
  BoolColumn get profileConfigured =>
      boolean().withDefault(const Constant(false))();

  // ---- v2: Ținte macro complete + distribuție pe mese ----
  IntColumn get targetDailyCarbs => integer().nullable()();
  IntColumn get targetDailyFat => integer().nullable()();
  BoolColumn get macroOverrideEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get mealDistributionJson => text().withDefault(
        const Constant('{"mic_dejun":25,"pranz":35,"cina":30,"gustare":10}'),
      )();
  TextColumn get postWorkoutMealType => text().nullable()();

  // ---- v2: Preferințe de mâncare orientate spre sală ----
  TextColumn get eatingStyle =>
      text().withDefault(const Constant('omnivor_gym'))();
  TextColumn get preferredFoodGroupsJson => text().withDefault(
        const Constant(
          '["pui_curcan","vita","porc_slab","peste_fructe_mare","oua","lactate_proteice","carbo_complecsi","gatite_consistente"]',
        ),
      )();
  TextColumn get dislikedCategoriesJson =>
      text().withDefault(const Constant('["salate","humus"]'))();
  TextColumn get boostedTagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get penalizedTagsJson => text().withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {id};
}

class CookingHistoryEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get recipeId =>
      text().references(Recipes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get cookedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get servings => integer().withDefault(const Constant(2))();
  TextColumn get notes => text().nullable()();
}

@TableIndex(name: 'idx_weight_logs_date', columns: {#date})
class WeightLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  RealColumn get weightKg => real()();
  RealColumn get bodyFatPercent => real().nullable()();
  TextColumn get notes => text().nullable()();
}
