import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  static const int _sundayPlanId = 1001;
  static const int _defrostId = 1002;
  static const int _shoppingId = 1003;
  static const int _expiryBaseId = 2000;

  static const _channelDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      'masamea_reminders',
      'Remindere MasaMea',
      channelDescription:
          'Notificări locale pentru planificare, cumpărături, congelator și expirare cămară',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    try {
      tz.initializeTimeZones();
      const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwinInit = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: androidInit,
          iOS: darwinInit,
          macOS: darwinInit,
        ),
      );
      _initialized = true;
    } catch (_) {
      // Pe desktop/mediu fără plugin nativ nu blocăm pornirea aplicației.
    }
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb) return false;
    await initialize();
    try {
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        return (await ios.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            )) ??
            false;
      }
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        return (await android.requestNotificationsPermission()) ?? true;
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Reprogramează toate notificările locale conform preferințelor și produselor din cămară.
  Future<void> syncAllNotifications(AppDatabase db) async {
    if (kIsWeb) return;
    await initialize();
    if (!_initialized) return;

    try {
      await _plugin.cancelAll();
      final prefs = await db.getPreferences();

      // 1. Reminder de planificare duminica seara
      if (prefs.notifSundayPlanEnabled) {
        await _plugin.zonedSchedule(
          id: _sundayPlanId,
          title: 'Planifică mesele săptămânii 🍽️',
          body:
              'Deschide MasaMea și generează meniul și lista de cumpărături Lidl în 1 minut.',
          scheduledDate: _nextWeekdayTime(
            DateTime.sunday,
            prefs.notifSundayPlanHour,
            0,
          ),
          notificationDetails: _channelDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );
      }

      // 2. Reminder zilnic de scos carnea din congelator (20:00)
      if (prefs.notifDefrostEnabled) {
        await _plugin.zonedSchedule(
          id: _defrostId,
          title: 'Verifică congelatorul pentru mâine ❄️',
          body:
              'Ai carne sau pește în meniul de mâine? Scoate-le din congelator din timp.',
          scheduledDate: _nextDailyTime(20, 0),
          notificationDetails: _channelDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }

      // 3. Reminder de cumpărături la Lidl
      if (prefs.notifShoppingEnabled) {
        await _plugin.zonedSchedule(
          id: _shoppingId,
          title: 'Zi de cumpărături la Lidl 🛒',
          body:
              'Lista ta organizată pe raioane este pregătită. Nu uita să verifici ofertele!',
          scheduledDate: _nextWeekdayTime(prefs.notifShoppingWeekday, 9, 0),
          notificationDetails: _channelDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );
      }

      // 4. Alerte pentru produse din cămară care expiră curând
      final pantry = await db.select(db.pantryItems).get();
      final now = tz.TZDateTime.now(tz.local);
      var idx = 0;
      for (final item in pantry) {
        if (item.expiryDate == null || idx >= 20) continue;
        final alertDay = item.expiryDate!
            .subtract(Duration(days: prefs.notifExpiryDaysBefore));
        final alertDate = tz.TZDateTime(
          tz.local,
          alertDay.year,
          alertDay.month,
          alertDay.day,
          10,
          0,
        );
        if (alertDate.isAfter(now)) {
          await _plugin.zonedSchedule(
            id: _expiryBaseId + idx,
            title: 'Produs aproape de expirare ⏰',
            body:
                '${item.name} expiră curând. Intră în „Ce pot găti acum?” pentru idei rapide!',
            scheduledDate: alertDate,
            notificationDetails: _channelDetails,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          );
          idx++;
        }
      }
    } catch (_) {
      // Nu aruncăm erori pe platforme fără suport complet de programare.
    }
  }

  Future<void> showTestNotification() async {
    if (kIsWeb) return;
    await initialize();
    if (!_initialized) return;
    await _plugin.show(
      id: 9999,
      title: 'MasaMea • Notificările funcționează!',
      body: 'Vei primi reminderele local, 100% offline.',
      notificationDetails: _channelDetails,
    );
  }

  static tz.TZDateTime _nextDailyTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  static tz.TZDateTime _nextWeekdayTime(int weekday, int hour, int minute) {
    var scheduled = _nextDailyTime(hour, minute);
    while (scheduled.weekday != weekday) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
