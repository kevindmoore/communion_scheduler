import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/settings/schedule_settings.dart';
import '../../core/utils/date_helpers.dart';
import '../../features/schedule/schedule_controller.dart';
import '../../features/services/service_controller.dart';
import '../../router/app_router.gr.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          'Schedule',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      // FAB for adding manual dates
      floatingActionButton: Watch((context) {
        final isManual = scheduleSettings.mode.value == CommunionMode.manual;
        if (!isManual) return const SizedBox.shrink();
        return FloatingActionButton.extended(
          heroTag: 'home_fab',
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now().subtract(const Duration(days: 30)),
              lastDate: DateTime.now().add(const Duration(days: 730)),
              helpText: 'Add Communion Date',
              builder:
                  (context, child) => Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.dark(
                        primary: Color(0xFFD4AF37),
                        onPrimary: Colors.black,
                        surface: Color(0xFF2D1B69),
                        onSurface: Colors.white,
                      ),
                    ),
                    child: child!,
                  ),
            );
            if (picked != null) {
              await scheduleController.addManualDate(picked);
            }
          },
          backgroundColor: const Color(0xFFD4AF37),
          foregroundColor: Colors.black,
          icon: const Icon(Icons.add),
          label: Text('Add Date', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
        );
      }),
      body: Watch((context) {
        final dates = scheduleController.upcomingDates;
        final summary = scheduleController.staffingSummary.value;
        final services = serviceController.serviceList.value;
        final isManual = scheduleSettings.mode.value == CommunionMode.manual;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Expanded(
              child:
                  dates.isEmpty && isManual
                      ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: Colors.white24,
                              size: 56,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No dates yet',
                              style: GoogleFonts.inter(color: Colors.white54, fontSize: 16),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap + to add a communion date',
                              style: GoogleFonts.inter(color: Colors.white38, fontSize: 13),
                            ),
                          ],
                        ),
                      )
                      : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: dates.length,
                        itemBuilder: (context, i) {
                          final date = dates[i];
                          final iso = dateToIso(date);
                          return _DateCard(
                            date: date,
                            iso: iso,
                            services: services,
                            summary: summary,
                            isManual: isManual,
                            onTap: () async {
                              await scheduleController.selectDate(date);
                              if (context.mounted) {
                                context.router.push(ScheduleRoute(date: date));
                              }
                            },
                            onRemove:
                                isManual ? () => scheduleController.removeManualDate(date) : null,
                          );
                        },
                      ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D1B69), Color(0xFF1A0A2E)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.church, color: Color(0xFFD4AF37), size: 36),
          const SizedBox(height: 8),
          Watch((context) {
            final mode = scheduleSettings.mode.value;
            final week = scheduleSettings.weekOfMonth.value;
            final label = switch (mode) {
              CommunionMode.nthSunday => weekOfMonthLabels[week] ?? 'Upcoming Sundays',
              CommunionMode.weekly => 'Every Sunday',
              CommunionMode.manual => 'Manual Dates',
            };
            return Text(
              label,
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 13, letterSpacing: 1.2),
            );
          }),
          const SizedBox(height: 4),
          Text(
            'Tap a date to schedule',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({
    required this.date,
    required this.iso,
    required this.services,
    required this.summary,
    required this.onTap,
    this.isManual = false,
    this.onRemove,
  });

  final DateTime date;
  final String iso;
  final List<dynamic> services;
  final Map<String, (int, int)> summary;
  final VoidCallback onTap;
  final bool isManual;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final isThisMonth = date.month == DateTime.now().month && date.year == DateTime.now().year;

    final (filled, total) = summary[iso] ?? (0, 0);
    final ratio = total == 0 ? 0.0 : filled / total;

    Color statusColor;
    IconData statusIcon;
    String statusText;

    if (total == 0) {
      statusColor = Colors.grey;
      statusIcon = Icons.circle_outlined;
      statusText = 'Not started';
    } else if (ratio >= 1.0) {
      statusColor = Colors.greenAccent;
      statusIcon = Icons.check_circle;
      statusText = 'Fully staffed';
    } else if (filled > 0) {
      statusColor = Colors.orangeAccent;
      statusIcon = Icons.warning_amber_rounded;
      statusText = 'Needs ${total - filled} more';
    } else {
      statusColor = Colors.redAccent;
      statusIcon = Icons.cancel_outlined;
      statusText = 'Not started';
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors:
                isThisMonth
                    ? [const Color(0xFF4A2FBE), const Color(0xFF2D1B69)]
                    : [const Color(0xFF241548), const Color(0xFF1A0A2E)],
          ),
          border: Border.all(
            color: isThisMonth ? const Color(0xFFD4AF37) : Colors.white.withValues(alpha: 0.1),
            width: isThisMonth ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color:
                      isThisMonth
                          ? const Color(0xFFD4AF37).withValues(alpha: 0.2)
                          : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      date.day.toString(),
                      style: GoogleFonts.inter(
                        color: isThisMonth ? const Color(0xFFD4AF37) : Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _monthAbbr(date.month),
                      style: GoogleFonts.inter(
                        color: Colors.white54,
                        fontSize: 10,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            prettyDate(date),
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (isThisMonth) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD4AF37),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'THIS MONTH',
                              style: GoogleFonts.inter(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(statusIcon, color: statusColor, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          statusText,
                          style: GoogleFonts.inter(color: statusColor, fontSize: 12),
                        ),
                        if (total > 0) ...[
                          const SizedBox(width: 8),
                          Text(
                            '$filled/$total',
                            style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                          ),
                        ],
                      ],
                    ),
                    if (services.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '${services.length} services • tap to schedule',
                        style: GoogleFonts.inter(color: Colors.white38, fontSize: 11),
                      ),
                    ],
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isManual && onRemove != null)
                    GestureDetector(
                      onTap: onRemove,
                      child: const Padding(
                        padding: EdgeInsets.only(right: 4),
                        child: Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                      ),
                    ),
                  const Icon(Icons.chevron_right_rounded, color: Colors.white38, size: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _monthAbbr(int month) {
    const months = [
      'JAN',
      'FEB',
      'MAR',
      'APR',
      'MAY',
      'JUN',
      'JUL',
      'AUG',
      'SEP',
      'OCT',
      'NOV',
      'DEC',
    ];
    return months[month - 1];
  }
}
