import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/database/app_database.dart';
import '../../features/volunteers/volunteer_controller.dart';
import '../../router/app_router.gr.dart';

@RoutePage()
class VolunteersScreen extends StatelessWidget {
  const VolunteersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          'Volunteers',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'volunteers_fab',
        backgroundColor: const Color(0xFFD4AF37),
        foregroundColor: Colors.black,
        onPressed: () => context.router.push(EditVolunteerRoute()),
        child: const Icon(Icons.person_add),
      ),
      body: Column(children: [_SearchBar(), Expanded(child: _VolunteerList())]),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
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
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onChanged: (v) => volunteerController.searchQuery.value = v,
      ),
    );
  }
}

class _VolunteerList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final list = volunteerController.filteredVolunteers.value;
      if (list.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.people_outline, color: Colors.white24, size: 64),
              const SizedBox(height: 16),
              Text('No volunteers yet', style: GoogleFonts.inter(color: Colors.white38)),
              const SizedBox(height: 8),
              Text(
                'Tap + to add your first volunteer',
                style: GoogleFonts.inter(color: Colors.white24, fontSize: 12),
              ),
            ],
          ),
        );
      }
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        itemCount: list.length,
        itemBuilder: (context, i) => _VolunteerTile(volunteer: list[i]),
      );
    });
  }
}

class _VolunteerTile extends StatelessWidget {
  const _VolunteerTile({required this.volunteer});
  final Volunteer volunteer;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: volunteer.isActive ? const Color(0xFF4A2FBE) : Colors.grey.shade800,
          child: Text(
            volunteer.name.isNotEmpty ? volunteer.name[0].toUpperCase() : '?',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          volunteer.name,
          style: GoogleFonts.inter(
            color: volunteer.isActive ? Colors.white : Colors.white38,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle:
            volunteer.phone != null
                ? Text(
                  volunteer.phone!,
                  style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                )
                : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!volunteer.isActive)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'INACTIVE',
                  style: GoogleFonts.inter(fontSize: 9, color: Colors.white38, letterSpacing: 1),
                ),
              ),
            const SizedBox(width: 4),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, color: Colors.white54),
              color: const Color(0xFF2D1B69),
              onSelected: (v) async {
                switch (v) {
                  case 'edit':
                    context.router.push(EditVolunteerRoute(volunteer: volunteer));
                    break;
                  case 'toggle':
                    await volunteerController.toggleActive(volunteer);
                    break;
                  case 'delete':
                    final ok = await _confirmDelete(context, volunteer.name);
                    if (ok) {
                      await volunteerController.removeVolunteer(volunteer.id);
                    }
                    break;
                }
              },
              itemBuilder:
                  (_) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          const Icon(Icons.edit, color: Colors.white70, size: 18),
                          const SizedBox(width: 8),
                          Text('Edit', style: GoogleFonts.inter(color: Colors.white)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'toggle',
                      child: Row(
                        children: [
                          Icon(
                            volunteer.isActive ? Icons.visibility_off : Icons.visibility,
                            color: Colors.white70,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            volunteer.isActive ? 'Deactivate' : 'Activate',
                            style: GoogleFonts.inter(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          const Icon(Icons.delete, color: Colors.redAccent, size: 18),
                          const SizedBox(width: 8),
                          Text('Delete', style: GoogleFonts.inter(color: Colors.redAccent)),
                        ],
                      ),
                    ),
                  ],
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context, String name) async {
    final result = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF2D1B69),
            title: Text('Delete volunteer?', style: GoogleFonts.inter(color: Colors.white)),
            content: Text(
              'Remove $name from the roster?',
              style: GoogleFonts.inter(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: GoogleFonts.inter(color: Colors.white54)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('Delete', style: GoogleFonts.inter(color: Colors.white)),
              ),
            ],
          ),
    );
    return result ?? false;
  }
}
