import 'package:engine/engine.dart' show Day, dateOf;

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// "5 Jan".
String shortDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';

/// "5 Jan" for an engine day.
String shortDay(Day d) => shortDate(dateOf(d));

/// "Jan 2027".
String monthYear(DateTime d) => '${_months[d.month - 1]} ${d.year}';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

/// When a workout is due, seen from [now]: "today", "tomorrow" or
/// "on Thu 10 Dec".
String dueWhen(DateTime now, DateTime d) {
  final a = DateTime(now.year, now.month, now.day);
  // A DST day has 23 or 25 hours, so round.
  final n = (DateTime(d.year, d.month, d.day).difference(a).inHours / 24)
      .round();
  if (n == 0) return 'today';
  if (n == 1) return 'tomorrow';
  return 'on ${_weekdays[d.weekday - 1]} ${shortDate(d)}';
}

/// "TUE 24 NOV" for the label above a screen title.
String dayLabel(DateTime d) =>
    '${_weekdays[d.weekday - 1]} ${shortDate(d)}'.toUpperCase();
