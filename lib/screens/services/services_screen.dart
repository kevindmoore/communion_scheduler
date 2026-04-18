import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/database/app_database.dart';
import '../../features/services/service_controller.dart';
import '../../router/app_router.gr.dart';

@RoutePage()
class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  Future<void> _openSetup(BuildContext context) async {
    final applied = await context.router.push<bool>(const FloorPlanSetupRoute());
    if ((applied ?? false) && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Floor plan applied to all services!',
            style: GoogleFonts.inter(color: Colors.black),
          ),
          backgroundColor: const Color(0xFFD4AF37),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          'Services',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => context.router.push(EditServiceRoute()),
            icon: const Icon(Icons.add, color: Color(0xFFD4AF37), size: 20),
            label: Text(
              'Add',
              style: GoogleFonts.inter(color: const Color(0xFFD4AF37), fontSize: 13),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'services_fab',
        onPressed: () => _openSetup(context),
        backgroundColor: const Color(0xFFD4AF37),
        foregroundColor: Colors.black,
        icon: const Icon(Icons.map_outlined),
        label: Text('Floor Plan', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
      ),
      body: Watch((context) {
        final services = serviceController.serviceList.value;
        final hasAnyPositions = serviceController.positionsMap.value.values.any(
          (p) => p.isNotEmpty,
        );

        if (services.isEmpty) {
          return const _EmptyState(
            icon: Icons.church_outlined,
            message: 'No services yet',
            hint: 'Tap Add to create a service',
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Floor-plan setup banner (shown when no positions configured)
            if (!hasAnyPositions) ...[
              _FloorPlanBanner(onSetup: () => _openSetup(context)),
              const SizedBox(height: 12),
            ],

            // Service cards
            for (final svc in services)
              _ServiceCard(
                service: svc,
                onEdit: () => context.router.push(EditServiceRoute(service: svc)),
                onDelete: () async {
                  final ok = await _confirmDelete(context, svc.name);
                  if (ok) await serviceController.removeService(svc.id);
                },
                onManagePositions: () => context.router.push(EditPositionRoute(service: svc)),
              ),
          ],
        );
      }),
    );
  }

  Future<bool> _confirmDelete(BuildContext context, String name) async {
    final result = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF2D1B69),
            title: Text('Delete service?', style: GoogleFonts.inter(color: Colors.white)),
            content: Text(
              'Remove "$name"? This will also remove all positions and schedule entries for this service.',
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

// ---------------------------------------------------------------------------
// Floor-plan banner (shown when no positions exist)
// ---------------------------------------------------------------------------

class _FloorPlanBanner extends StatelessWidget {
  const _FloorPlanBanner({required this.onSetup});
  final VoidCallback onSetup;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4A2FBE), Color(0xFF2D1B69)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD4AF37).withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.map_outlined, color: Color(0xFFD4AF37), size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Set up your floor plan',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Define sections and server counts for your building.',
                  style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: onSetup,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            ),
            child: Text('Setup', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Service card
// ---------------------------------------------------------------------------

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.service,
    required this.onEdit,
    required this.onDelete,
    required this.onManagePositions,
  });

  final ServiceConfig service;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onManagePositions;

  @override
  Widget build(BuildContext context) {
    final positionCount = serviceController.positionsFor(service.id).length;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.access_time, color: Color(0xFFD4AF37), size: 22),
            ),
            title: Text(
              service.name,
              style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              service.time,
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 13),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: Colors.white54, size: 18),
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                  onPressed: onDelete,
                ),
              ],
            ),
          ),
          Divider(color: Colors.white.withValues(alpha: 0.06), height: 1),
          TextButton.icon(
            onPressed: onManagePositions,
            icon: const Icon(Icons.place_outlined, color: Color(0xFFD4AF37), size: 16),
            label: Text(
              'Manage Positions ($positionCount)',
              style: GoogleFonts.inter(color: const Color(0xFFD4AF37), fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message, required this.hint});
  final IconData icon;
  final String message;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white24, size: 56),
          const SizedBox(height: 16),
          Text(message, style: GoogleFonts.inter(color: Colors.white54, fontSize: 16)),
          const SizedBox(height: 8),
          Text(hint, style: GoogleFonts.inter(color: Colors.white38, fontSize: 13)),
        ],
      ),
    );
  }
}
