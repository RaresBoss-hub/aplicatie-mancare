import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BackupRestoreSummary {
  const BackupRestoreSummary({
    required this.recipesRestored,
    required this.plansRestored,
    required this.pantryRestored,
    this.weightLogsRestored = 0,
  });

  final int recipesRestored;
  final int plansRestored;
  final int pantryRestored;
  final int weightLogsRestored;
}

/// Export / import complet al datelor locale ca fișier JSON (fără cloud obligatoriu).
/// Pe iOS, FilePicker & Share sheet suportă nativ salvarea și restaurarea din iCloud Drive / Fișiere.
class BackupService {
  static const int currentBackupVersion = 3;

  /// Exportă întreaga bază de date locală într-un string JSON formatat.
  static Future<String> exportToJsonString(AppDatabase db) async {
    final prefs = await db.getPreferences();
    final allRecipes = await db.getAllRecipes();
    final allIngredients = await db.select(db.ingredients).get();
    final allRecipeIngs = await db.select(db.recipeIngredients).get();
    final allPlans = await db.select(db.mealPlans).get();
    final allMeals = await db.select(db.plannedMeals).get();
    final allShopping = await db.select(db.shoppingItems).get();
    final allPantry = await db.select(db.pantryItems).get();
    final allHistory = await db.select(db.cookingHistoryEntries).get();
    final allWeights = await db.select(db.weightLogs).get();

    final payload = {
      'app': 'MasaMea',
      'backupVersion': currentBackupVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'preferences': prefs.toJson(),
      'ingredients': allIngredients.map((i) => i.toJson()).toList(),
      'recipes': allRecipes.map((r) => r.toJson()).toList(),
      'recipeIngredients': allRecipeIngs.map((ri) => ri.toJson()).toList(),
      'mealPlans': allPlans.map((p) => p.toJson()).toList(),
      'plannedMeals': allMeals.map((m) => m.toJson()).toList(),
      'shoppingItems': allShopping.map((s) => s.toJson()).toList(),
      'pantryItems': allPantry.map((p) => p.toJson()).toList(),
      'cookingHistory': allHistory.map((h) => h.toJson()).toList(),
      'weightLogs': allWeights.map((w) => w.toJson()).toList(),
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Restaurează atomic toate datele dintr-un string JSON exportat anterior.
  static Future<BackupRestoreSummary> importFromJsonString(
    AppDatabase db,
    String rawJson,
  ) async {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic> || decoded['app'] != 'MasaMea') {
      throw const FormatException(
        'Fișierul selectat nu este un backup valid MasaMea.',
      );
    }

    final prefsMap = decoded['preferences'] as Map<String, dynamic>?;
    final ingredientsList = (decoded['ingredients'] as List<dynamic>? ?? const [])
        .map((e) {
          final m = Map<String, dynamic>.from(e as Map<String, dynamic>);
          m.putIfAbsent('isUserPrice', () => m['estimatedPrice'] != null);
          return Ingredient.fromJson(m);
        })
        .toList();
    final recipesList = (decoded['recipes'] as List<dynamic>? ?? const [])
        .map((e) => Recipe.fromJson(e as Map<String, dynamic>))
        .toList();
    final recipeIngsList =
        (decoded['recipeIngredients'] as List<dynamic>? ?? const [])
            .map((e) => RecipeIngredient.fromJson(e as Map<String, dynamic>))
            .toList();
    final plansList = (decoded['mealPlans'] as List<dynamic>? ?? const [])
        .map((e) => MealPlan.fromJson(e as Map<String, dynamic>))
        .toList();
    final mealsList = (decoded['plannedMeals'] as List<dynamic>? ?? const [])
        .map((e) => PlannedMeal.fromJson(e as Map<String, dynamic>))
        .toList();
    final shoppingList =
        (decoded['shoppingItems'] as List<dynamic>? ?? const [])
            .map((e) {
              final m = Map<String, dynamic>.from(e as Map<String, dynamic>);
              m.putIfAbsent('isPantryStaple', () => false);
              m.putIfAbsent('haveAtHome', () => false);
              m.putIfAbsent(
                'isPriceConfirmed',
                () => m['estimatedPrice'] != null,
              );
              return ShoppingItem.fromJson(m);
            })
            .toList();
    final pantryList = (decoded['pantryItems'] as List<dynamic>? ?? const [])
        .map((e) => PantryItem.fromJson(e as Map<String, dynamic>))
        .toList();
    final historyList =
        (decoded['cookingHistory'] as List<dynamic>? ?? const [])
            .map((e) => CookingHistoryEntry.fromJson(e as Map<String, dynamic>))
            .toList();
    final weightLogsList =
        (decoded['weightLogs'] as List<dynamic>? ?? const [])
            .map((e) => WeightLog.fromJson(e as Map<String, dynamic>))
            .toList();

    await db.transaction(() async {
      await db.delete(db.weightLogs).go();
      await db.delete(db.cookingHistoryEntries).go();
      await db.delete(db.shoppingItems).go();
      await db.delete(db.plannedMeals).go();
      await db.delete(db.mealPlans).go();
      await db.delete(db.pantryItems).go();
      await db.delete(db.recipeIngredients).go();
      await db.delete(db.recipes).go();
      await db.delete(db.ingredients).go();

      if (prefsMap != null) {
        final prefsData = UserPreferencesTableData.fromJson(prefsMap);
        await db.into(db.userPreferencesTable).insertOnConflictUpdate(prefsData);
      }

      await db.batch((batch) {
        if (ingredientsList.isNotEmpty) {
          batch.insertAllOnConflictUpdate(db.ingredients, ingredientsList);
        }
        if (recipesList.isNotEmpty) {
          batch.insertAllOnConflictUpdate(db.recipes, recipesList);
        }
        if (recipeIngsList.isNotEmpty) {
          batch.insertAll(
            db.recipeIngredients,
            recipeIngsList.map(
              (ri) => RecipeIngredientsCompanion.insert(
                recipeId: ri.recipeId,
                ingredientId: ri.ingredientId,
                displayName: ri.displayName,
                quantity: ri.quantity,
                unit: ri.unit,
                notes: Value(ri.notes),
                isOptional: Value(ri.isOptional),
              ),
            ),
          );
        }
        if (plansList.isNotEmpty) {
          batch.insertAllOnConflictUpdate(db.mealPlans, plansList);
        }
        if (mealsList.isNotEmpty) {
          batch.insertAllOnConflictUpdate(db.plannedMeals, mealsList);
        }
        if (shoppingList.isNotEmpty) {
          batch.insertAllOnConflictUpdate(db.shoppingItems, shoppingList);
        }
        if (pantryList.isNotEmpty) {
          batch.insertAllOnConflictUpdate(db.pantryItems, pantryList);
        }
        if (historyList.isNotEmpty) {
          batch.insertAll(
            db.cookingHistoryEntries,
            historyList.map(
              (h) => CookingHistoryEntriesCompanion.insert(
                recipeId: h.recipeId,
                cookedAt: Value(h.cookedAt),
                servings: Value(h.servings),
                notes: Value(h.notes),
              ),
            ),
          );
        }
        if (weightLogsList.isNotEmpty) {
          batch.insertAll(
            db.weightLogs,
            weightLogsList.map(
              (w) => WeightLogsCompanion.insert(
                date: w.date,
                weightKg: w.weightKg,
                bodyFatPercent: Value(w.bodyFatPercent),
                notes: Value(w.notes),
              ),
            ),
          );
        }
      });
    });

    return BackupRestoreSummary(
      recipesRestored: recipesList.length,
      plansRestored: plansList.length,
      pantryRestored: pantryList.length,
      weightLogsRestored: weightLogsList.length,
    );
  }

  /// Exportă fișierul JSON pe disc și deschide Share Sheet / Salvare în Fișiere (iCloud Drive pe iOS).
  static Future<String> exportAndShareFile(AppDatabase db) async {
    final jsonStr = await exportToJsonString(db);
    final now = DateTime.now();
    final stamp =
        '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final fileName = 'masamea_backup_$stamp.json';

    if (kIsWeb) {
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              Uint8List.fromList(utf8.encode(jsonStr)),
              name: fileName,
              mimeType: 'application/json',
            ),
          ],
          subject: 'Backup MasaMea',
        ),
      );
      return fileName;
    }

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsString(jsonStr, encoding: utf8);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/json')],
        subject: 'Backup MasaMea ($stamp)',
        text: 'Poți salva acest fișier în Fișiere / iCloud Drive.',
      ),
    );
    return file.path;
  }

  /// Permite alegerea unui fișier JSON din Fișiere / iCloud Drive și restaurarea datelor.
  static Future<BackupRestoreSummary?> pickAndImportFile(AppDatabase db) async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (files.isEmpty) return null;

    final picked = files.first;
    final bytes = await picked.readAsBytes();
    final rawJson = utf8.decode(bytes);
    return importFromJsonString(db, rawJson);
  }
}
