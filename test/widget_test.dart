import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:masamea/app.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/database/seed_loader.dart';

void main() {
  testWidgets('launches onboarding on first run', (tester) async {
    await initializeDateFormatting('ro_RO');
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    final seededCount = await tester.runAsync(() async {
      await db.getPreferences();
      final rawJson = await File('assets/data/recipes_ro.json').readAsString();
      return SeedLoader.seedFromJsonString(db, rawJson);
    });
    expect(seededCount, greaterThanOrEqualTo(150));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          appBootstrapProvider.overrideWith((ref) async => seededCount!),
        ],
        child: const MasaMeaApp(),
      ),
    );

    // Lasă stream-urile și microtask-urile SQLite să emită starea inițială.
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();

    expect(find.text('Planifică mesele săptămânii în 1 minut'), findsOneWidget);
    expect(find.text('Începe configurarea'), findsOneWidget);

    await tester.runAsync(db.close);
  });
}
