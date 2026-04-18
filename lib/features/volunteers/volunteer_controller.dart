import 'package:lumberdash/lumberdash.dart';
import 'package:signals/signals.dart';

import '../../core/database/app_database.dart';

/// Controller for all volunteer operations.
final volunteerController = VolunteerController(AppDatabase());

class VolunteerController {
  final AppDatabase _db;

  VolunteerController(this._db) {
    loadVolunteers();
  }

  final volunteerList = listSignal<Volunteer>([]);

  final searchQuery = signal<String>('');

  late final filteredVolunteers = computed<List<Volunteer>>(() {
    final q = searchQuery.value.toLowerCase();
    if (q.isEmpty) return volunteerList.value;
    return volunteerList.value
        .where(
          (v) =>
              v.name.toLowerCase().contains(q) ||
              (v.phone?.toLowerCase().contains(q) ?? false) ||
              (v.email?.toLowerCase().contains(q) ?? false),
        )
        .toList();
  });

  late final activeVolunteers = computed<List<Volunteer>>(
    () => volunteerList.value.where((v) => v.isActive).toList(),
  );

  Future<void> loadVolunteers() async {
    logMessage('VolunteerController: loadVolunteers');
    volunteerList.value = await _db.getAllVolunteers();
  }

  Future<void> addVolunteer(VolunteersCompanion entry) async {
    logMessage('VolunteerController: addVolunteer');
    await _db.insertVolunteer(entry);
    await loadVolunteers();
  }

  Future<void> updateVolunteer(Volunteer volunteer) async {
    logMessage('VolunteerController: updateVolunteer id=${volunteer.id}');
    await _db.updateVolunteer(volunteer);
    await loadVolunteers();
  }

  Future<void> removeVolunteer(int id) async {
    logMessage('VolunteerController: removeVolunteer id=$id');
    await _db.deleteVolunteer(id);
    await loadVolunteers();
  }

  Future<void> toggleActive(Volunteer volunteer) async {
    await updateVolunteer(volunteer.copyWith(isActive: !volunteer.isActive));
  }
}
