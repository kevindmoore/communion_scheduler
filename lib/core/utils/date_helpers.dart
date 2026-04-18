import 'package:intl/intl.dart';

// ---------------------------------------------------------------------------
// Nth-Sunday helpers
// ---------------------------------------------------------------------------

/// Returns the nth Sunday of the given month.
/// [n] = 1..4 for the 1st–4th Sunday, [n] = 5 for the *last* Sunday.
DateTime nthSundayOf(DateTime month, int n) {
  if (n == 5) {
    return _lastSundayOf(month);
  }
  // Find the first Sunday
  var day = DateTime(month.year, month.month, 1);
  while (day.weekday != DateTime.sunday) {
    day = day.add(const Duration(days: 1));
  }
  // Advance by (n-1) weeks
  return day.add(Duration(days: (n - 1) * 7));
}

DateTime _lastSundayOf(DateTime month) {
  // Start from the last day of the month
  final lastDay = DateTime(month.year, month.month + 1, 0);
  var day = lastDay;
  while (day.weekday != DateTime.sunday) {
    day = day.subtract(const Duration(days: 1));
  }
  return day;
}

/// Returns the nth Sunday for each of the next [monthCount] months.
List<DateTime> nextNthSundays({int weekOfMonth = 1, DateTime? from, int monthCount = 12}) {
  final today = from ?? DateTime.now();
  final result = <DateTime>[];
  for (var i = 0; i < monthCount; i++) {
    final month = DateTime(today.year, today.month + i, 1);
    final target = nthSundayOf(month, weekOfMonth);
    // Skip dates that are in the past
    if (!target.isBefore(DateTime(today.year, today.month, today.day))) {
      result.add(target);
    }
  }
  // Ensure we always return monthCount entries even if some were skipped
  if (result.length < monthCount) {
    final extra = monthCount - result.length;
    final lastMonth = DateTime(today.year, today.month + monthCount, 1);
    for (var i = 0; i < extra; i++) {
      final month = DateTime(lastMonth.year, lastMonth.month + i, 1);
      result.add(nthSundayOf(month, weekOfMonth));
    }
  }
  return result;
}

/// Convenience alias for backward compatibility.
List<DateTime> nextFirstSundays({DateTime? from, int monthCount = 12}) =>
    nextNthSundays(weekOfMonth: 1, from: from, monthCount: monthCount);

// ---------------------------------------------------------------------------
// Weekly helpers
// ---------------------------------------------------------------------------

/// Returns the next [weekCount] Sundays starting from today (or [from]).
List<DateTime> nextWeeklySundays({DateTime? from, int weekCount = 12}) {
  var day = from ?? DateTime.now();
  // Advance to the next (or current) Sunday
  while (day.weekday != DateTime.sunday) {
    day = day.add(const Duration(days: 1));
  }
  final result = <DateTime>[];
  for (var i = 0; i < weekCount; i++) {
    result.add(day.add(Duration(days: i * 7)));
  }
  return result;
}

// ---------------------------------------------------------------------------
// String conversions
// ---------------------------------------------------------------------------

/// Converts a [DateTime] to an ISO-8601 date string ("yyyy-MM-dd").
String dateToIso(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

/// Parses an ISO-8601 date string ("yyyy-MM-dd") to [DateTime].
DateTime isoToDate(String iso) => DateFormat('yyyy-MM-dd').parse(iso);

/// Pretty-prints a date like "Sunday, March 2, 2025".
final _prettyFormat = DateFormat('EEEE, MMMM d, yyyy');
String prettyDate(DateTime date) => _prettyFormat.format(date);

/// Short format: "Mar 2".
final _shortFormat = DateFormat('MMM d');
String shortDate(DateTime date) => _shortFormat.format(date);
