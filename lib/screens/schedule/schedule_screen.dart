import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/database/app_database.dart';
import '../../core/utils/date_helpers.dart';
import '../../features/schedule/schedule_controller.dart';
import '../../features/services/service_controller.dart';
import '../../features/volunteers/volunteer_controller.dart';
import '../../router/app_router.gr.dart';

@RoutePage()
class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key, required this.date});
  final DateTime date;

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    final count = serviceController.serviceList.peek().length;
    _tab = TabController(length: count == 0 ? 1 : count, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final iso = dateToIso(widget.date);

    return Watch((context) {
      final services = serviceController.serviceList.value;

      return Scaffold(
        backgroundColor: const Color(0xFF1A0A2E),
        appBar: AppBar(
          backgroundColor: const Color(0xFF2D1B69),
          foregroundColor: Colors.white,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Schedule',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              Text(
                prettyDate(widget.date),
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
          bottom:
              services.isEmpty
                  ? null
                  : TabBar(
                    controller: _tab,
                    indicatorColor: const Color(0xFFD4AF37),
                    labelColor: const Color(0xFFD4AF37),
                    unselectedLabelColor: Colors.white54,
                    labelStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600),
                    tabs:
                        services.map((s) => Tab(text: s.name.replaceAll(' Service', ''))).toList(),
                  ),
        ),
        body:
            services.isEmpty
                ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.settings_outlined, color: Colors.white24, size: 64),
                      const SizedBox(height: 16),
                      Text(
                        'No services configured',
                        style: GoogleFonts.inter(color: Colors.white38),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => context.router.push(const SettingsRoute()),
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4A2FBE)),
                        child: const Text('Go to Settings'),
                      ),
                    ],
                  ),
                )
                : TabBarView(
                  controller: _tab,
                  children:
                      services
                          .map((s) => _ServiceTab(date: widget.date, iso: iso, service: s))
                          .toList(),
                ),
      );
    });
  }
}

class _ServiceTab extends StatefulWidget {
  const _ServiceTab({required this.date, required this.iso, required this.service});

  final DateTime date;
  final String iso;
  final ServiceConfig service;

  @override
  State<_ServiceTab> createState() => _ServiceTabState();
}

class _ServiceTabState extends State<_ServiceTab> {
  bool _showOverview = false;

  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final positions = serviceController.positionsFor(widget.service.id);
      final entries =
          scheduleController.currentEntries.value
              .where((e) => e.serviceConfigId == widget.service.id)
              .toList();

      final assignmentMap = {for (final e in entries) e.positionId: e};
      final filled = entries.where((e) => e.volunteerId != null).length;
      final total = positions.length;

      return Column(
        children: [
          // ── Status bar ─────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: const Color(0xFF241548),
            child: Row(
              children: [
                _StaffingIndicator(filled: filled, total: total),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.service.time,
                        style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
                      ),
                      Text(
                        '$filled of $total positions filled',
                        style: GoogleFonts.inter(color: Colors.white38, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                if (filled > 0)
                  Tooltip(
                    message: 'Copy to all services',
                    child: IconButton(
                      icon: const Icon(Icons.copy_all_outlined, color: Color(0xFFD4AF37)),
                      onPressed: () => _confirmCopy(context),
                    ),
                  ),
                // Overview / List toggle
                IconButton(
                  tooltip: _showOverview ? 'List view' : 'Overview',
                  icon: Icon(
                    _showOverview ? Icons.view_list_outlined : Icons.grid_view_outlined,
                    color: _showOverview ? const Color(0xFFD4AF37) : Colors.white54,
                  ),
                  onPressed: () => setState(() => _showOverview = !_showOverview),
                ),
              ],
            ),
          ),
          // ── Body ────────────────────────────────────────────────────────
          Expanded(
            child:
                positions.isEmpty
                    ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.map_outlined, color: Color(0xFFD4AF37), size: 56),
                            const SizedBox(height: 16),
                            Text(
                              'No positions configured',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Set up your floor plan to define serving positions for each section of the building.',
                              style: GoogleFonts.inter(color: Colors.white54, fontSize: 13),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => context.router.push(const FloorPlanSetupRoute()),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFD4AF37),
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const Icon(Icons.map_outlined),
                              label: Text(
                                'Set Up Floor Plan',
                                style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    : _showOverview
                    ? _OverviewGrid(
                      positions: positions,
                      assignmentMap: assignmentMap,
                      date: widget.date,
                      service: widget.service,
                    )
                    : _PositionsList(
                      positions: positions,
                      assignmentMap: assignmentMap,
                      date: widget.date,
                      service: widget.service,
                    ),
          ),
        ],
      );
    });
  }

  Future<void> _confirmCopy(BuildContext context) async {
    final services = serviceController.serviceList.peek();
    final otherServices = services
        .where((s) => s.id != widget.service.id)
        .map((s) => s.name)
        .join(', ');

    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF2D1B69),
            title: Text(
              'Copy assignments?',
              style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            content: Text(
              'Copy all assignments from "${widget.service.name}" to:\n\n$otherServices\n\nThis will overwrite any existing assignments in those services.',
              style: GoogleFonts.inter(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: GoogleFonts.inter(color: Colors.white54)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD4AF37)),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  'Copy',
                  style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
    );

    if (confirmed == true && context.mounted) {
      await scheduleController.copyAssignmentsToAllServices(
        date: widget.date,
        sourceServiceId: widget.service.id,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Assignments copied to all services!',
              style: GoogleFonts.inter(color: Colors.black),
            ),
            backgroundColor: const Color(0xFFD4AF37),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}

// ── Overview grid ─────────────────────────────────────────────────────────────

class _OverviewGrid extends StatelessWidget {
  const _OverviewGrid({
    required this.positions,
    required this.assignmentMap,
    required this.date,
    required this.service,
  });

  final List<ServingPosition> positions;
  final Map<int, ScheduleEntry> assignmentMap;
  final DateTime date;
  final ServiceConfig service;

  @override
  Widget build(BuildContext context) {
    final sections = <String, List<ServingPosition>>{};
    for (final p in positions) {
      sections.putIfAbsent(p.section, () => []).add(p);
    }

    return GridView.builder(
      padding: const EdgeInsets.all(14),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.05,
      ),
      itemCount: sections.length,
      itemBuilder: (context, index) {
        final entry = sections.entries.elementAt(index);
        final sectionPositions = entry.value;
        final filledCount =
            sectionPositions.where((p) => assignmentMap[p.id]?.volunteerId != null).length;
        return _SectionCard(
          sectionName: entry.key,
          positions: sectionPositions,
          assignmentMap: assignmentMap,
          filled: filledCount,
          total: sectionPositions.length,
          onTap: () => _showSectionSheet(context, entry.key, sectionPositions),
        );
      },
    );
  }

  void _showSectionSheet(
    BuildContext context,
    String sectionName,
    List<ServingPosition> sectionPositions,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2D1B69),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (ctx) => DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.35,
            maxChildSize: 0.9,
            expand: false,
            builder:
                (_, scrollCtrl) => ListView(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  children: [
                    Center(
                      child: Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      sectionName.toUpperCase(),
                      style: GoogleFonts.inter(
                        color: const Color(0xFFD4AF37),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...sectionPositions.map(
                      (pos) => _PositionTile(
                        position: pos,
                        entry: assignmentMap[pos.id],
                        date: date,
                        service: service,
                      ),
                    ),
                  ],
                ),
          ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.sectionName,
    required this.positions,
    required this.assignmentMap,
    required this.filled,
    required this.total,
    required this.onTap,
  });

  final String sectionName;
  final List<ServingPosition> positions;
  final Map<int, ScheduleEntry> assignmentMap;
  final int filled;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : filled / total;
    final ringColor =
        ratio >= 1.0
            ? Colors.greenAccent
            : ratio > 0
            ? Colors.orangeAccent
            : Colors.redAccent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: ringColor.withValues(alpha: 0.35)),
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    sectionName,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 36,
                  height: 36,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: ratio,
                        backgroundColor: Colors.white12,
                        valueColor: AlwaysStoppedAnimation<Color>(ringColor),
                        strokeWidth: 3.5,
                      ),
                      Center(
                        child: Text(
                          '$filled',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Position dots — green = assigned, dim = empty
            Expanded(
              child: Wrap(
                spacing: 5,
                runSpacing: 5,
                children:
                    positions.map((p) {
                      final assigned = assignmentMap[p.id]?.volunteerId != null;
                      return Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              assigned
                                  ? Colors.greenAccent.withValues(alpha: 0.85)
                                  : Colors.white.withValues(alpha: 0.18),
                        ),
                      );
                    }).toList(),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$filled / $total filled',
              style: GoogleFonts.inter(color: ringColor, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _PositionsList extends StatelessWidget {
  const _PositionsList({
    required this.positions,
    required this.assignmentMap,
    required this.date,
    required this.service,
  });

  final List<ServingPosition> positions;
  final Map<int, ScheduleEntry> assignmentMap;
  final DateTime date;
  final ServiceConfig service;

  @override
  Widget build(BuildContext context) {
    // Group by section
    final sections = <String, List<ServingPosition>>{};
    for (final p in positions) {
      sections.putIfAbsent(p.section, () => []).add(p);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        for (final section in sections.entries) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
            child: Text(
              section.key.toUpperCase(),
              style: GoogleFonts.inter(
                color: const Color(0xFFD4AF37),
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
          for (final pos in section.value)
            _PositionTile(
              position: pos,
              entry: assignmentMap[pos.id],
              date: date,
              service: service,
            ),
        ],
      ],
    );
  }
}

class _PositionTile extends StatelessWidget {
  const _PositionTile({
    required this.position,
    this.entry,
    required this.date,
    required this.service,
  });

  final ServingPosition position;
  final ScheduleEntry? entry;
  final DateTime date;
  final ServiceConfig service;

  @override
  Widget build(BuildContext context) {
    final volunteer =
        entry?.volunteerId != null
            ? volunteerController.volunteerList.peek().firstWhere(
              (v) => v.id == entry!.volunteerId,
              orElse: () => throw StateError('Volunteer not found'),
            )
            : null;

    final isAssigned = volunteer != null;

    return GestureDetector(
      onTap:
          () => context.router.push(
            AssignVolunteerRoute(
              date: date,
              service: service,
              position: position,
              currentVolunteerId: entry?.volunteerId,
            ),
          ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color:
              isAssigned
                  ? const Color(0xFF1F3A1F).withValues(alpha: 0.8)
                  : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                isAssigned
                    ? Colors.greenAccent.withValues(alpha: 0.3)
                    : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isAssigned ? Icons.check_circle : Icons.circle_outlined,
              color: isAssigned ? Colors.greenAccent : Colors.white24,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    position.name,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (isAssigned)
                    Text(
                      volunteer.name,
                      style: GoogleFonts.inter(color: Colors.greenAccent, fontSize: 12),
                    )
                  else
                    Text(
                      'Tap to assign volunteer',
                      style: GoogleFonts.inter(color: Colors.white24, fontSize: 12),
                    ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
          ],
        ),
      ),
    );
  }
}

class _StaffingIndicator extends StatelessWidget {
  const _StaffingIndicator({required this.filled, required this.total});
  final int filled;
  final int total;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : filled / total;
    final color =
        ratio >= 1.0
            ? Colors.greenAccent
            : ratio > 0
            ? Colors.orangeAccent
            : Colors.redAccent;

    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: ratio,
            backgroundColor: Colors.white12,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            strokeWidth: 4,
          ),
          Center(
            child: Text(
              '$filled',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
