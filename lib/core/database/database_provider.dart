import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/seed_loader.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Inițializează baza de date și populează/actualizează rețetele din JSON.
final appBootstrapProvider = FutureProvider<int>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  await db.getPreferences();
  return SeedLoader.seedIfNeeded(db);
});

final userPreferencesProvider = StreamProvider<UserPreferencesTableData>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchPreferences();
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  final modeStr = ref.watch(
    userPreferencesProvider.select((async) => async.asData?.value.themeMode),
  );
  switch (modeStr) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
});
