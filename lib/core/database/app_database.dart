import 'dart:io';

import 'package:drift/drift.dart';
import 'package:lumberdash/lumberdash.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';

part 'app_database.g.dart';

// ---------------------------------------------------------------------------
// Table definitions
// ---------------------------------------------------------------------------

/// A volunteer who can be assigned to serve communion.
class Volunteers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get phone => text().nullable()();
  TextColumn get email => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

/// A named service (e.g. "8AM Service").
class ServiceConfigs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get time => text().withLength(min: 1, max: 50)();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// A named position within a specific service (e.g. "Front Left — Stage").
class ServingPositions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serviceConfigId => integer().references(ServiceConfigs, #id)();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get section => text().withLength(min: 1, max: 100)();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// One assignment: a volunteer fills a position on a given date.
class ScheduleEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get date => text()(); // ISO-8601 date string, e.g. "2025-03-02"
  IntColumn get serviceConfigId => integer().references(ServiceConfigs, #id)();
  IntColumn get positionId => integer().references(ServingPositions, #id)();
  IntColumn get volunteerId => integer().nullable()(); // null = unassigned
}

/// A manually-entered communion date (only used in Manual schedule mode).
class ManualDates extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get date => text().unique()(); // ISO-8601
}

// ---------------------------------------------------------------------------
// Database
// ---------------------------------------------------------------------------

@DriftDatabase(tables: [Volunteers, ServiceConfigs, ServingPositions, ScheduleEntries, ManualDates])
class AppDatabase extends _$AppDatabase {
  static AppDatabase? _instance;

  factory AppDatabase() => _instance ??= AppDatabase._internal();
  AppDatabase._internal() : super(_openConnection());

  /// For unit tests with in-memory DB.
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedDefaultData();
    },
    onUpgrade: (m, from, to) async {
      // Drop and re-create all tables; re-seed services/positions.
      // Safe for dev builds — production would use addColumn / createTable.
      for (final table in allTables) {
        await m.deleteTable(table.actualTableName);
      }
      await m.createAll();
      await _seedDefaultData();
    },
  );

  // ---------------------------------------------------------------------------
  // Seed
  // ---------------------------------------------------------------------------

  Future<void> _seedDefaultData() async {
    logMessage('AppDatabase: seeding default data');

    // Three default services — positions start empty so the user configures their floor plan.
    for (final (i, entry)
        in [
          ('8AM Service', '8:00 AM'),
          ('9:45AM Service', '9:45 AM'),
          ('11:30AM Service', '11:30 AM'),
        ].indexed) {
      await into(
        serviceConfigs,
      ).insert(ServiceConfigsCompanion.insert(name: entry.$1, time: entry.$2, sortOrder: Value(i)));
    }
  }

  // ---------------------------------------------------------------------------
  // Volunteers
  // ---------------------------------------------------------------------------

  Future<List<Volunteer>> getAllVolunteers() async {
    logMessage('DB: getAllVolunteers');
    return (select(volunteers)..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
  }

  Future<List<Volunteer>> getActiveVolunteers() async {
    return (select(volunteers)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Future<int> insertVolunteer(VolunteersCompanion entry) => into(volunteers).insert(entry);

  Future<bool> updateVolunteer(Volunteer entry) => update(volunteers).replace(entry);

  Future<int> deleteVolunteer(int id) => (delete(volunteers)..where((t) => t.id.equals(id))).go();

  // ---------------------------------------------------------------------------
  // Service Configs
  // ---------------------------------------------------------------------------

  Future<List<ServiceConfig>> getAllServiceConfigs() async {
    return (select(serviceConfigs)..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();
  }

  Future<int> insertServiceConfig(ServiceConfigsCompanion entry) =>
      into(serviceConfigs).insert(entry);

  Future<bool> updateServiceConfig(ServiceConfig entry) => update(serviceConfigs).replace(entry);

  Future<int> deleteServiceConfig(int id) =>
      (delete(serviceConfigs)..where((t) => t.id.equals(id))).go();

  // ---------------------------------------------------------------------------
  // Serving Positions
  // ---------------------------------------------------------------------------

  Future<List<ServingPosition>> getPositionsForService(int serviceId) {
    return (select(servingPositions)
          ..where((t) => t.serviceConfigId.equals(serviceId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Future<int> insertServingPosition(ServingPositionsCompanion entry) =>
      into(servingPositions).insert(entry);

  Future<bool> updateServingPosition(ServingPosition entry) =>
      update(servingPositions).replace(entry);

  Future<int> deleteServingPosition(int id) =>
      (delete(servingPositions)..where((t) => t.id.equals(id))).go();

  /// Deletes ALL positions across all services (used when re-applying a floor plan).
  Future<void> deleteAllPositions() => delete(servingPositions).go();

  /// Inserts [positions] for every service, applying the same floor plan to each.
  Future<void> bulkInsertPositionsForAllServices(
    List<({String section, String name})> positions,
  ) async {
    final services = await getAllServiceConfigs();
    for (final svc in services) {
      for (final (i, pos) in positions.indexed) {
        await into(servingPositions).insert(
          ServingPositionsCompanion.insert(
            serviceConfigId: svc.id,
            name: pos.name,
            section: pos.section,
            sortOrder: Value(i),
          ),
        );
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Schedule Entries
  // ---------------------------------------------------------------------------

  Future<List<ScheduleEntry>> getEntriesForDate(String date) {
    return (select(scheduleEntries)..where((t) => t.date.equals(date))).get();
  }

  Future<List<ScheduleEntry>> getEntriesForDateAndService(String date, int serviceId) {
    return (select(scheduleEntries)
      ..where((t) => t.date.equals(date) & t.serviceConfigId.equals(serviceId))).get();
  }

  Future<int> upsertScheduleEntry(ScheduleEntriesCompanion entry) async {
    // Check if entry already exists for this date+service+position
    final existing =
        await (select(scheduleEntries)..where(
          (t) =>
              t.date.equals(entry.date.value) &
              t.serviceConfigId.equals(entry.serviceConfigId.value) &
              t.positionId.equals(entry.positionId.value),
        )).getSingleOrNull();

    if (existing != null) {
      await (update(scheduleEntries)..where(
        (t) => t.id.equals(existing.id),
      )).write(ScheduleEntriesCompanion(volunteerId: entry.volunteerId));
      return existing.id;
    } else {
      return into(scheduleEntries).insert(entry);
    }
  }

  Future<int> clearScheduleEntry(int entryId) =>
      (delete(scheduleEntries)..where((t) => t.id.equals(entryId))).go();

  Future<int> clearDateSchedule(String date) =>
      (delete(scheduleEntries)..where((t) => t.date.equals(date))).go();

  /// Deletes ALL schedule entries. Called when the floor plan is replaced,
  /// because new positions have new IDs and old references are orphaned.
  Future<void> deleteAllScheduleEntries() => delete(scheduleEntries).go();

  /// Deletes schedule entries whose date is strictly before [isoDate].
  /// ISO-8601 strings sort lexicographically, so string comparison is correct.
  Future<int> deleteEntriesBeforeDate(String isoDate) =>
      (delete(scheduleEntries)..where((t) => t.date.isSmallerThanValue(isoDate))).go();

  /// Returns all dates that have at least one schedule entry.
  Future<List<String>> getScheduledDates() async {
    final query =
        selectOnly(scheduleEntries, distinct: true)
          ..addColumns([scheduleEntries.date])
          ..orderBy([OrderingTerm.asc(scheduleEntries.date)]);
    final rows = await query.get();
    return rows.map((r) => r.read(scheduleEntries.date)!).toList();
  }

  // ---------------------------------------------------------------------------
  // Manual Dates (used only in Manual schedule mode)
  // ---------------------------------------------------------------------------

  Future<List<ManualDate>> getAllManualDates() =>
      (select(manualDates)..orderBy([(t) => OrderingTerm.asc(t.date)])).get();

  Future<int> insertManualDate(String isoDate) async {
    try {
      return await into(
        manualDates,
      ).insert(ManualDatesCompanion.insert(date: isoDate), mode: InsertMode.insertOrIgnore);
    } catch (_) {
      return 0;
    }
  }

  Future<int> deleteManualDate(String isoDate) =>
      (delete(manualDates)..where((t) => t.date.equals(isoDate))).go();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'communion_scheduler.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
