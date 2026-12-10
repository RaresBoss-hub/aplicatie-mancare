import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';

class WeightRepository {
  WeightRepository(this._db);
  final AppDatabase _db;

  Stream<List<WeightLog>> watchWeightLogs() {
    return (_db.select(_db.weightLogs)
          ..orderBy([(w) => OrderingTerm.asc(w.date)]))
        .watch();
  }

  Future<void> addEntry({
    required DateTime date,
    required double weightKg,
    double? bodyFatPercent,
    String? notes,
  }) async {
    await _db.into(_db.weightLogs).insert(
          WeightLogsCompanion.insert(
            date: DateTime(date.year, date.month, date.day),
            weightKg: weightKg.clamp(35.0, 250.0),
            bodyFatPercent: Value(bodyFatPercent),
            notes: Value(
              notes != null && notes.trim().isNotEmpty ? notes.trim() : null,
            ),
          ),
        );
  }

  Future<void> deleteEntry(int id) async {
    await (_db.delete(_db.weightLogs)..where((w) => w.id.equals(id))).go();
  }

  /// Actualizează greutatea din profil și recalculează țintele zilnice de calorii & macro.
  Future<NutritionTargets> applyNewWeightAndRecalculate(
    double newWeightKg, {
    double? newBodyFat,
  }) async {
    final prefs = await _db.getPreferences();
    final updatedInput = BodyProfileInput.fromPreferences(prefs);
    final nextInput = BodyProfileInput(
      sex: updatedInput.sex,
      age: updatedInput.age,
      heightCm: updatedInput.heightCm,
      weightKg: newWeightKg,
      bodyFatPercent: newBodyFat ?? updatedInput.bodyFatPercent,
      useKatchMcArdle: updatedInput.useKatchMcArdle,
      activityLevel: updatedInput.activityLevel,
      gymWorkoutsPerWeek: updatedInput.gymWorkoutsPerWeek,
      fitnessGoal: updatedInput.fitnessGoal,
      weeklyRateKg: updatedInput.weeklyRateKg,
    );
    final targets = NutritionCalculator.calculate(nextInput);

    await _db.savePreferences(
      UserPreferencesTableCompanion(
        weightKg: Value(newWeightKg),
        bodyFatPercent:
            newBodyFat != null ? Value(newBodyFat) : const Value.absent(),
        macroOverrideEnabled: const Value(false),
        targetDailyKcal: Value(targets.targetKcal),
        targetDailyProtein: Value(targets.proteinGrams),
        targetDailyCarbs: Value(targets.carbsGrams),
        targetDailyFat: Value(targets.fatGrams),
      ),
    );
    return targets;
  }
}

final weightRepositoryProvider = Provider<WeightRepository>((ref) {
  return WeightRepository(ref.watch(appDatabaseProvider));
});

final weightLogsStreamProvider = StreamProvider<List<WeightLog>>((ref) {
  return ref.watch(weightRepositoryProvider).watchWeightLogs();
});
