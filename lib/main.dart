import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:masamea/app.dart';
import 'package:masamea/core/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ro_RO');
  await NotificationService.instance.initialize();
  runApp(const ProviderScope(child: MasaMeaApp()));
}
