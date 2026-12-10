import 'package:intl/intl.dart';

/// Returnează data de luni (00:00) pentru săptămâna care conține [date].
DateTime startOfWeek(DateTime date) {
  final normalized = DateTime(date.year, date.month, date.day);
  final diff = normalized.weekday - DateTime.monday;
  return normalized.subtract(Duration(days: diff));
}

DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

List<DateTime> daysOfWeek(DateTime weekStart) {
  final mon = startOfWeek(weekStart);
  return List.generate(7, (i) => mon.add(Duration(days: i)));
}

String formatWeekRangeRo(DateTime weekStart) {
  final mon = startOfWeek(weekStart);
  final sun = mon.add(const Duration(days: 6));
  final sameMonth = mon.month == sun.month;
  if (sameMonth) {
    final monthName = DateFormat('MMM', 'ro_RO').format(sun);
    return '${mon.day} – ${sun.day} $monthName';
  }
  final m1 = DateFormat('d MMM', 'ro_RO').format(mon);
  final m2 = DateFormat('d MMM', 'ro_RO').format(sun);
  return '$m1 – $m2';
}

const kWeekdayShortRo = <int, String>{
  DateTime.monday: 'Lun',
  DateTime.tuesday: 'Mar',
  DateTime.wednesday: 'Mie',
  DateTime.thursday: 'Joi',
  DateTime.friday: 'Vin',
  DateTime.saturday: 'Sâm',
  DateTime.sunday: 'Dum',
};

const kWeekdayFullRo = <int, String>{
  DateTime.monday: 'Luni',
  DateTime.tuesday: 'Marți',
  DateTime.wednesday: 'Miercuri',
  DateTime.thursday: 'Joi',
  DateTime.friday: 'Vineri',
  DateTime.saturday: 'Sâmbătă',
  DateTime.sunday: 'Duminică',
};
