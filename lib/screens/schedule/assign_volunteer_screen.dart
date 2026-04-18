import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/database/app_database.dart';
import '../../features/schedule/schedule_controller.dart';
import '../../features/volunteers/volunteer_controller.dart';
import '../../router/app_router.gr.dart';

@RoutePage()
class AssignVolunteerScreen extends StatefulWidget {
  const AssignVolunteerScreen({
    super.key,
    required this.date,
    required this.service,
    required this.position,
    this.currentVolunteerId,
  });

  final DateTime date;
  final ServiceConfig service;
  final ServingPosition position;
  final int? currentVolunteerId;

  @override
  State<AssignVolunteerScreen> createState() => _AssignVolunteerScreenState();
}

class _AssignVolunteerScreenState extends State<AssignVolunteerScreen> {
  final _searchController = TextEditingController();
  int? _selectedId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.currentVolunteerId;
    _searchController.addListener(() {
      volunteerController.searchQuery.value = _searchController.text;
    });
  }

  @override
  void dispose() {
    volunteerController.searchQuery.value = '';
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _assign(int? volunteerId) async {
    setState(() => _saving = true);

    // Conflict check
    if (volunteerId != null) {
      final conflict = scheduleController.hasConflict(
        volunteerId: volunteerId,
        serviceId: widget.service.id,
        excludePositionId: widget.position.id,
        date: widget.date,
      );
      if (conflict && mounted) {
        final vol = volunteerController.volunteerList.peek().firstWhere((v) => v.id == volunteerId);
        final proceed = await _showConflictDialog(vol.name);
        if (!proceed) {
          setState(() => _saving = false);
          return;
        }
      }
    }

    await scheduleController.assignVolunteer(
      date: widget.date,
      serviceId: widget.service.id,
      positionId: widget.position.id,
      volunteerId: volunteerId,
    );

    if (mounted) context.router.maybePop();
  }

  Future<bool> _showConflictDialog(String name) async {
    final result = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF2D1B69),
            title: Text('Schedule Conflict', style: GoogleFonts.inter(color: Colors.white)),
            content: Text(
              '$name is already assigned to another position in this service. Assign anyway?',
              style: GoogleFonts.inter(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: GoogleFonts.inter(color: Colors.white54)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('Assign Anyway', style: GoogleFonts.inter(color: Colors.black)),
              ),
            ],
          ),
    );
    return result ?? false;
  }

  /// Opens the create-volunteer form. On return, auto-assigns the new volunteer.
  Future<void> _createNewVolunteer() async {
    final idsBefore = volunteerController.volunteerList.peek().map((v) => v.id).toSet();
    await context.router.push(EditVolunteerRoute());
    if (!mounted) return;
    final all = volunteerController.volunteerList.peek();
    final newId = all.map((v) => v.id).toSet().difference(idsBefore).firstOrNull;
    if (newId != null) {
      await _assign(newId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.position.name,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 15,
              ),
            ),
            Text(
              '${widget.service.name} · ${widget.service.time}',
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 11),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'New Volunteer',
            icon: const Icon(Icons.person_add_alt_1_rounded),
            onPressed: _saving ? null : _createNewVolunteer,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              autofocus: true,
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search volunteers…',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white38),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.08),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // Unassign option
          if (widget.currentVolunteerId != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.person_remove),
                label: const Text('Remove Assignment'),
                onPressed: _saving ? null : () => _assign(null),
              ),
            ),
          // Volunteer list
          Expanded(
            child: Watch((context) {
              final volunteers =
                  volunteerController.filteredVolunteers.value.where((v) => v.isActive).toList();

              if (volunteers.isEmpty) {
                return Center(
                  child: Text(
                    'No active volunteers found',
                    style: GoogleFonts.inter(color: Colors.white38),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
                itemCount: volunteers.length,
                itemBuilder: (context, i) {
                  final vol = volunteers[i];
                  final isSelected = _selectedId == vol.id;
                  final isCurrent = widget.currentVolunteerId == vol.id;

                  return GestureDetector(
                    onTap: _saving ? null : () => _assign(vol.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? const Color(0xFF4A2FBE).withValues(alpha: 0.4)
                                : Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color:
                              isSelected
                                  ? const Color(0xFFD4AF37)
                                  : Colors.white.withValues(alpha: 0.08),
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor:
                                isSelected ? const Color(0xFFD4AF37) : const Color(0xFF4A2FBE),
                            child: Text(
                              vol.name[0].toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? Colors.black : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      vol.name,
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (isCurrent) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 1,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.greenAccent.withValues(alpha: 0.2),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          'CURRENT',
                                          style: GoogleFonts.inter(
                                            fontSize: 9,
                                            color: Colors.greenAccent,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                if (vol.phone != null)
                                  Text(
                                    vol.phone!,
                                    style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                                  ),
                              ],
                            ),
                          ),
                          if (isSelected) const Icon(Icons.check_circle, color: Color(0xFFD4AF37)),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
