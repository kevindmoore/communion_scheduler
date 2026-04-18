import 'package:auto_route/auto_route.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/database/app_database.dart';
import '../../features/services/service_controller.dart';

@RoutePage()
class EditServiceScreen extends StatefulWidget {
  const EditServiceScreen({super.key, this.service});
  final ServiceConfig? service;

  @override
  State<EditServiceScreen> createState() => _EditServiceScreenState();
}

class _EditServiceScreenState extends State<EditServiceScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _nameCtrl = TextEditingController(text: widget.service?.name ?? '');
  bool _saving = false;

  // Time state — parse from existing service if editing
  late TimeOfDay _selectedTime = _parseTime(widget.service?.time);

  bool get _isEditing => widget.service != null;

  /// Parse a stored time string like '8:00 AM' into a [TimeOfDay].
  static TimeOfDay _parseTime(String? raw) {
    if (raw == null || raw.isEmpty) return const TimeOfDay(hour: 8, minute: 0);
    try {
      final cleaned = raw.trim().toUpperCase();
      final isPm = cleaned.contains('PM');
      final digits = cleaned.replaceAll(RegExp(r'[^0-9:]'), '');
      final parts = digits.split(':');
      var hour = int.parse(parts[0]);
      final minute = parts.length > 1 ? int.parse(parts[1]) : 0;
      if (isPm && hour != 12) hour += 12;
      if (!isPm && hour == 12) hour = 0;
      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return const TimeOfDay(hour: 8, minute: 0);
    }
  }

  /// Format a [TimeOfDay] to '8:00 AM' style.
  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final minute = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder:
          (context, child) => Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFFD4AF37),
                onPrimary: Colors.black,
                surface: Color(0xFF2D1B69),
                onSurface: Colors.white,
              ),
              timePickerTheme: const TimePickerThemeData(
                backgroundColor: Color(0xFF2D1B69),
                dialHandColor: Color(0xFFD4AF37),
                dialTextColor: Colors.white,
                hourMinuteTextColor: Colors.white,
                dayPeriodColor: Color(0xFF4A2FBE),
                dayPeriodTextColor: Colors.white,
                entryModeIconColor: Color(0xFFD4AF37),
              ),
            ),
            child: child!,
          ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final timeStr = _formatTime(_selectedTime);

    if (_isEditing) {
      await serviceController.updateService(
        widget.service!.copyWith(name: _nameCtrl.text.trim(), time: timeStr),
      );
    } else {
      await serviceController.addService(
        ServiceConfigsCompanion.insert(
          name: _nameCtrl.text.trim(),
          time: timeStr,
          sortOrder: Value(serviceController.serviceList.peek().length),
        ),
      );
    }

    if (mounted) context.router.maybePop();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          _isEditing ? 'Edit Service' : 'Add Service',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(
              'Save',
              style: GoogleFonts.inter(color: const Color(0xFFD4AF37), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Service name field
            TextFormField(
              controller: _nameCtrl,
              validator: (v) => v == null || v.trim().isEmpty ? 'Name is required' : null,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Service Name',
                hintText: 'e.g. 8AM Service',
                labelStyle: const TextStyle(color: Colors.white54),
                hintStyle: const TextStyle(color: Colors.white24),
                prefixIcon: const Icon(Icons.church, color: Colors.white38),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.06),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Time picker tile
            GestureDetector(
              onTap: _pickTime,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time, color: Colors.white38, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Service Time',
                            style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _formatTime(_selectedTime),
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
