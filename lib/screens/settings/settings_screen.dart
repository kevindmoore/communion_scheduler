import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/settings/schedule_settings.dart';
import '../../features/schedule/schedule_controller.dart';

@RoutePage()
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          'Settings',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Watch((context) {
        final mode = scheduleSettings.mode.value;
        final week = scheduleSettings.weekOfMonth.value;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _SectionLabel(title: 'Communion Schedule'),
            const SizedBox(height: 8),
            _ScheduleCard(mode: mode, weekOfMonth: week),
          ],
        );
      }),
    );
  }
}

// ---------------------------------------------------------------------------
// Schedule card — identical to the one previously in settings_screen.dart
// ---------------------------------------------------------------------------

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({required this.mode, required this.weekOfMonth});
  final CommunionMode mode;
  final int weekOfMonth;

  Future<void> _saveAndRefresh() async {
    await scheduleSettings.save();
    await scheduleController.refreshUpcomingDates();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'When does communion happen?',
            style: GoogleFonts.inter(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 10),
          ...CommunionMode.values.map(
            (m) => _ModeTile(
              label: m.displayName,
              selected: mode == m,
              onTap: () {
                scheduleSettings.mode.value = m;
                _saveAndRefresh();
              },
            ),
          ),
          if (mode == CommunionMode.nthSunday) ...[
            const Divider(color: Colors.white12, height: 20),
            Text(
              'Which Sunday each month?',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  weekOfMonthLabels.entries.map((entry) {
                    final selected = weekOfMonth == entry.key;
                    return ChoiceChip(
                      label: Text(
                        entry.value,
                        style: GoogleFonts.inter(
                          color: selected ? Colors.black : Colors.white70,
                          fontSize: 12,
                          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      selected: selected,
                      selectedColor: const Color(0xFFD4AF37),
                      backgroundColor: Colors.white.withValues(alpha: 0.06),
                      side: BorderSide(
                        color:
                            selected
                                ? const Color(0xFFD4AF37)
                                : Colors.white.withValues(alpha: 0.15),
                      ),
                      onSelected: (_) {
                        scheduleSettings.weekOfMonth.value = entry.key;
                        _saveAndRefresh();
                      },
                    );
                  }).toList(),
            ),
          ],
          if (mode == CommunionMode.manual) ...[
            const Divider(color: Colors.white12, height: 20),
            Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.white38, size: 14),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Add specific communion dates from the Schedule tab using the + button.',
                    style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? const Color(0xFFD4AF37) : Colors.white30,
                  width: selected ? 2 : 1.5,
                ),
                color: selected ? const Color(0xFFD4AF37) : Colors.transparent,
              ),
              child: selected ? const Icon(Icons.check, color: Colors.black, size: 12) : null,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.inter(
                color: selected ? Colors.white : Colors.white60,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: GoogleFonts.inter(
        color: const Color(0xFFD4AF37),
        fontSize: 11,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
      ),
    );
  }
}
