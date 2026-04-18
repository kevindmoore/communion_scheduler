import 'package:drift/drift.dart';
import 'package:lumberdash/lumberdash.dart';
import 'package:signals/signals.dart';

import '../../core/database/app_database.dart';
import '../../core/settings/schedule_settings.dart';
import '../../core/utils/date_helpers.dart';
import '../services/service_controller.dart';

/// Controller for schedule entries and communion-date management.
final scheduleController = ScheduleController(AppDatabase());

class ScheduleController {
  final AppDatabase _db;

  ScheduleController(this._db);

  // The upcoming communion dates (mode-aware)
  final _upcomingDates = listSignal<DateTime>([]);
  List<DateTime> get upcomingDates => _upcomingDates.value;

  // Currently selected date for viewing/editing
  final selectedDate = signal<DateTime?>(null);

  // Assignments for the selected date: positionId → volunteerId (or null)
  final assignments = mapSignal<int, int?>({});

  // Schedule entries for the selected date
  final currentEntries = listSignal<ScheduleEntry>([]);

  // Computed: number of filled positions for selected date
  late final filledCount = computed<int>(
    () => assignments.value.values.where((v) => v != null).length,
  );

  // Map of date string → staffing ratio (filled / total) for the overview
  final staffingSummary = mapSignal<String, (int, int)>({});

  // -------------------------------------------------------------------------
  // Initialisation
  // -------------------------------------------------------------------------

  Future<void> loadSchedules() async {
    logMessage('ScheduleController: loadSchedules');

    // Prune schedule entries from past dates on every cold start.
    final today = dateToIso(DateTime.now());
    final pruned = await _db.deleteEntriesBeforeDate(today);
    if (pruned > 0) logMessage('ScheduleController: pruned $pruned past schedule entries');

    await refreshUpcomingDates();
    for (final date in _upcomingDates.value) {
      await _refreshStaffingSummary(date);
    }
  }

  /// Recomputes [upcomingDates] based on the current [ScheduleSettings] mode.
  /// Call this after changing schedule settings.
  Future<void> refreshUpcomingDates() async {
    final mode = scheduleSettings.mode.value;
    final week = scheduleSettings.weekOfMonth.value;

    List<DateTime> dates;
    switch (mode) {
      case CommunionMode.nthSunday:
        dates = nextNthSundays(weekOfMonth: week, monthCount: 12);
      case CommunionMode.weekly:
        dates = nextWeeklySundays(weekCount: 12);
      case CommunionMode.manual:
        final manual = await _db.getAllManualDates();
        final today = DateTime.now();
        dates =
            manual
                .map((m) => isoToDate(m.date))
                .where((d) => !d.isBefore(DateTime(today.year, today.month, today.day)))
                .toList()
              ..sort();
    }

    _upcomingDates.value = dates;

    // Refresh staffing summary for the new dates
    for (final date in dates) {
      await _refreshStaffingSummary(date);
    }
  }

  // -------------------------------------------------------------------------
  // Manual date management
  // -------------------------------------------------------------------------

  Future<void> addManualDate(DateTime date) async {
    await _db.insertManualDate(dateToIso(date));
    await refreshUpcomingDates();
  }

  Future<void> removeManualDate(DateTime date) async {
    await _db.deleteManualDate(dateToIso(date));
    await refreshUpcomingDates();
  }

  // -------------------------------------------------------------------------
  // Schedule entry operations
  // -------------------------------------------------------------------------

  Future<void> selectDate(DateTime date) async {
    logMessage('ScheduleController: selectDate ${dateToIso(date)}');
    selectedDate.value = date;
    await _loadEntriesForDate(date);
  }

  Future<void> _loadEntriesForDate(DateTime date) async {
    final iso = dateToIso(date);
    final entries = await _db.getEntriesForDate(iso);
    currentEntries.value = entries;
    final map = <int, int?>{};
    for (final e in entries) {
      map[e.positionId] = e.volunteerId;
    }
    assignments.value = map;
  }

  Future<void> assignVolunteer({
    required DateTime date,
    required int serviceId,
    required int positionId,
    required int? volunteerId,
  }) async {
    logMessage('ScheduleController: assign vol=$volunteerId to pos=$positionId');
    await _db.upsertScheduleEntry(
      ScheduleEntriesCompanion.insert(
        date: dateToIso(date),
        serviceConfigId: serviceId,
        positionId: positionId,
        volunteerId: Value(volunteerId),
      ),
    );
    if (selectedDate.value != null) {
      await _loadEntriesForDate(selectedDate.value!);
    }
    await _refreshStaffingSummary(date);
  }

  /// Returns true if a volunteer is already assigned to any position in the
  /// same service on the same date (conflict detection).
  bool hasConflict({
    required int volunteerId,
    required int serviceId,
    required int excludePositionId,
    required DateTime date,
  }) {
    return currentEntries.value.any(
      (e) =>
          e.volunteerId == volunteerId &&
          e.serviceConfigId == serviceId &&
          e.positionId != excludePositionId,
    );
  }

  Future<void> clearDateSchedule(DateTime date) async {
    await _db.clearDateSchedule(dateToIso(date));
    if (selectedDate.value != null) {
      await _loadEntriesForDate(selectedDate.value!);
    }
    await _refreshStaffingSummary(date);
  }

  /// Copies all volunteer assignments from [sourceServiceId] to every other
  /// service on the same [date], matching positions by name.
  Future<void> copyAssignmentsToAllServices({
    required DateTime date,
    required int sourceServiceId,
  }) async {
    final iso = dateToIso(date);

    // All entries for this date
    final allEntries = await _db.getEntriesForDate(iso);
    final sourceEntries = allEntries.where(
      (e) => e.serviceConfigId == sourceServiceId && e.volunteerId != null,
    );

    // Build position name → volunteerId map for the source service
    final sourcePositions = serviceController.positionsFor(sourceServiceId);
    final nameToVolunteer = <String, int>{};
    for (final entry in sourceEntries) {
      final pos = sourcePositions.firstWhere(
        (p) => p.id == entry.positionId,
        orElse: () => throw StateError('Position ${entry.positionId} not found'),
      );
      nameToVolunteer[pos.name] = entry.volunteerId!;
    }

    if (nameToVolunteer.isEmpty) return;

    // Copy to every other service
    final services = serviceController.serviceList.peek();
    for (final svc in services) {
      if (svc.id == sourceServiceId) continue;
      final targetPositions = serviceController.positionsFor(svc.id);
      for (final targetPos in targetPositions) {
        final volunteerId = nameToVolunteer[targetPos.name];
        if (volunteerId == null) continue;
        await _db.upsertScheduleEntry(
          ScheduleEntriesCompanion.insert(
            date: iso,
            serviceConfigId: svc.id,
            positionId: targetPos.id,
            volunteerId: Value(volunteerId),
          ),
        );
      }
    }

    // Reload current entries and summary
    if (selectedDate.value != null) {
      await _loadEntriesForDate(selectedDate.value!);
    }
    await _refreshStaffingSummary(date);
  }

  Future<void> _refreshStaffingSummary(DateTime date) async {
    final iso = dateToIso(date);
    final entries = await _db.getEntriesForDate(iso);
    final filled = entries.where((e) => e.volunteerId != null).length;

    // Total = all defined positions across all services (not just those with DB rows)
    final total = serviceController.positionsMap.value.values.fold<int>(
      0,
      (sum, positions) => sum + positions.length,
    );

    staffingSummary[iso] = (filled, total);
  }
}
