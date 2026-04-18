import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals/signals.dart';

// ---------------------------------------------------------------------------
// Mode enum
// ---------------------------------------------------------------------------

enum CommunionMode {
  nthSunday, // e.g. 1st, 2nd, 3rd, 4th, or Last Sunday every month
  weekly, // every Sunday
  manual; // user manually adds specific dates

  String get displayName {
    switch (this) {
      case CommunionMode.nthSunday:
        return 'Same Sunday each month';
      case CommunionMode.weekly:
        return 'Every Sunday';
      case CommunionMode.manual:
        return 'Manual dates';
    }
  }
}

// ---------------------------------------------------------------------------
// Week-of-month labels (1–4 = 1st–4th, 5 = Last)
// ---------------------------------------------------------------------------

const weekOfMonthLabels = {
  1: '1st Sunday',
  2: '2nd Sunday',
  3: '3rd Sunday',
  4: '4th Sunday',
  5: 'Last Sunday',
};

// ---------------------------------------------------------------------------
// Settings keys
// ---------------------------------------------------------------------------

const _kMode = 'communion_mode';
const _kWeekOfMonth = 'communion_week_of_month';

// ---------------------------------------------------------------------------
// Reactive singleton
// ---------------------------------------------------------------------------

/// Global signal-backed schedule settings, loaded once at app startup.
final scheduleSettings = ScheduleSettings._();

class ScheduleSettings {
  ScheduleSettings._();

  final mode = signal<CommunionMode>(CommunionMode.nthSunday);
  final weekOfMonth = signal<int>(1); // 1–5

  /// Load persisted values from SharedPreferences.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final modeIndex = prefs.getInt(_kMode) ?? 0;
    mode.value = CommunionMode.values[modeIndex.clamp(0, CommunionMode.values.length - 1)];
    weekOfMonth.value = prefs.getInt(_kWeekOfMonth) ?? 1;
  }

  /// Persist current values.
  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kMode, mode.value.index);
    await prefs.setInt(_kWeekOfMonth, weekOfMonth.value);
  }
}
