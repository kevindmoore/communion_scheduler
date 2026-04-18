import 'package:lumberdash/lumberdash.dart';
import 'package:signals/signals.dart';

import '../../core/database/app_database.dart';

/// Controller for service configuration (name, time) and serving positions.
final serviceController = ServiceController(AppDatabase());

class ServiceController {
  final AppDatabase _db;

  ServiceController(this._db) {
    loadAll();
  }

  final serviceList = listSignal<ServiceConfig>([]);

  /// Map of serviceId → list of positions for that service.
  final positionsMap = mapSignal<int, List<ServingPosition>>({});

  Future<void> loadAll() async {
    logMessage('ServiceController: loadAll');
    serviceList.value = await _db.getAllServiceConfigs();
    for (final svc in serviceList.value) {
      positionsMap[svc.id] = await _db.getPositionsForService(svc.id);
    }
  }

  Future<void> addService(ServiceConfigsCompanion entry) async {
    await _db.insertServiceConfig(entry);
    await loadAll();
  }

  Future<void> updateService(ServiceConfig svc) async {
    await _db.updateServiceConfig(svc);
    await loadAll();
  }

  Future<void> removeService(int id) async {
    await _db.deleteServiceConfig(id);
    await loadAll();
  }

  List<ServingPosition> positionsFor(int serviceId) => positionsMap[serviceId] ?? [];

  Future<void> addPosition(ServingPositionsCompanion entry) async {
    await _db.insertServingPosition(entry);
    positionsMap[entry.serviceConfigId.value] = await _db.getPositionsForService(
      entry.serviceConfigId.value,
    );
  }

  Future<void> updatePosition(ServingPosition pos) async {
    await _db.updateServingPosition(pos);
    positionsMap[pos.serviceConfigId] = await _db.getPositionsForService(pos.serviceConfigId);
  }

  Future<void> removePosition(int id, int serviceId) async {
    await _db.deleteServingPosition(id);
    positionsMap[serviceId] = await _db.getPositionsForService(serviceId);
  }

  /// Replaces or renames the floor plan for ALL services.
  ///
  /// - **Rename-only** (same total position count): updates section/name
  ///   strings in place by sortOrder. Schedule entries are preserved.
  /// - **Structural change** (count differs): clears all schedule entries
  ///   then recreates all positions from scratch.
  Future<void> applyFloorPlan(List<({String section, String name})> positions) async {
    final services = await _db.getAllServiceConfigs();
    if (services.isEmpty) return;

    // Check if this is a rename-only operation by comparing total position count
    final existingForFirst = await _db.getPositionsForService(services.first.id);
    final isRenameOnly = existingForFirst.length == positions.length;

    if (isRenameOnly) {
      // Just update name/section strings in place for every service.
      // Schedule entries keep their positionId references — nothing breaks.
      for (final svc in services) {
        final svcPositions = await _db.getPositionsForService(svc.id);
        for (final (i, newPos) in positions.indexed) {
          if (i < svcPositions.length) {
            await _db.updateServingPosition(
              svcPositions[i].copyWith(name: newPos.name, section: newPos.section),
            );
          }
        }
      }
    } else {
      // Structure changed: old position IDs are obsolete, clear everything.
      await _db.deleteAllScheduleEntries();
      await _db.deleteAllPositions();
      await _db.bulkInsertPositionsForAllServices(positions);
    }

    await loadAll();
  }
}
