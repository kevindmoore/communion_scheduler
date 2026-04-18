import 'package:auto_route/auto_route.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signals/signals_flutter.dart';

import '../../core/database/app_database.dart';
import '../../features/services/service_controller.dart';

@RoutePage()
class EditPositionScreen extends StatefulWidget {
  const EditPositionScreen({super.key, required this.service});
  final ServiceConfig service;

  @override
  State<EditPositionScreen> createState() => _EditPositionScreenState();
}

class _EditPositionScreenState extends State<EditPositionScreen> {
  final _nameCtrl = TextEditingController();
  final _sectionCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  static const _commonSections = ['Stage', 'Main Floor', 'Rear', 'Overflow', 'Balcony', 'Other'];

  Future<void> _addPosition() async {
    if (!_formKey.currentState!.validate()) return;
    final positions = serviceController.positionsFor(widget.service.id);
    await serviceController.addPosition(
      ServingPositionsCompanion.insert(
        serviceConfigId: widget.service.id,
        name: _nameCtrl.text.trim(),
        section: _sectionCtrl.text.trim(),
        sortOrder: Value(positions.length),
      ),
    );
    _nameCtrl.clear();
    _sectionCtrl.clear();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _sectionCtrl.dispose();
    super.dispose();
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
              'Positions',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            Text(
              widget.service.name,
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 11),
            ),
          ],
        ),
      ),
      body: Watch((context) {
        final positions = serviceController.positionsFor(widget.service.id);
        final sections = <String, List<ServingPosition>>{};
        for (final p in positions) {
          sections.putIfAbsent(p.section, () => []).add(p);
        }

        return Column(
          children: [
            // Add form
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF241548),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ADD POSITION',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFD4AF37),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: _miniField(
                            controller: _nameCtrl,
                            hint: 'Position name',
                            validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 4,
                          child: _miniField(
                            controller: _sectionCtrl,
                            hint: 'Section',
                            validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _addPosition,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4AF37),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Quick section chips
                    Wrap(
                      spacing: 6,
                      children:
                          _commonSections
                              .map(
                                (s) => ActionChip(
                                  label: Text(
                                    s,
                                    style: GoogleFonts.inter(fontSize: 11, color: Colors.white70),
                                  ),
                                  backgroundColor: Colors.white.withValues(alpha: 0.08),
                                  side: const BorderSide(color: Colors.transparent),
                                  onPressed: () => _sectionCtrl.text = s,
                                ),
                              )
                              .toList(),
                    ),
                  ],
                ),
              ),
            ),
            // Position list
            Expanded(
              child:
                  positions.isEmpty
                      ? Center(
                        child: Text(
                          'No positions yet — add one above',
                          style: GoogleFonts.inter(color: Colors.white38),
                        ),
                      )
                      : ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          for (final section in sections.entries) ...[
                            Padding(
                              padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
                              child: Text(
                                section.key.toUpperCase(),
                                style: GoogleFonts.inter(
                                  color: const Color(0xFFD4AF37),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                            for (final pos in section.value)
                              _PositionTile(
                                position: pos,
                                onDelete:
                                    () =>
                                        serviceController.removePosition(pos.id, widget.service.id),
                              ),
                          ],
                        ],
                      ),
            ),
          ],
        );
      }),
    );
  }

  Widget _miniField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      style: const TextStyle(color: Colors.white, fontSize: 13),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white30, fontSize: 12),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.06),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }
}

class _PositionTile extends StatelessWidget {
  const _PositionTile({required this.position, required this.onDelete});
  final ServingPosition position;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: ListTile(
        dense: true,
        leading: const Icon(Icons.place_outlined, color: Colors.white38, size: 18),
        title: Text(position.name, style: GoogleFonts.inter(color: Colors.white, fontSize: 13)),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
