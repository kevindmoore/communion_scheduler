import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../features/services/service_controller.dart';

/// A 3-step stepper that lets the user define their church's floor plan.
///
/// Step 1 — Add/rename/remove sections (e.g. "Stage", "Main Floor").
/// Step 2 — Set how many servers are needed per section.
/// Step 3 — Review & apply (creates positions for every service).
@RoutePage()
class FloorPlanSetupScreen extends StatefulWidget {
  const FloorPlanSetupScreen({super.key});

  @override
  State<FloorPlanSetupScreen> createState() => _FloorPlanSetupScreenState();
}

class _FloorPlanSetupScreenState extends State<FloorPlanSetupScreen> {
  int _step = 0;

  // Step 1: ordered list of section names
  final List<String> _sections = [];
  final _sectionCtrl = TextEditingController();

  // Step 2: section name → server count
  final Map<String, int> _counts = {};

  bool _saving = false;
  bool _isEditing = false; // true when a floor plan already exists
  int _originalPositionCount = 0; // total positions in the existing plan (0 = new)

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  /// If positions already exist, derive sections and counts from the first service
  /// (all services share the same layout).
  void _loadExisting() {
    final services = serviceController.serviceList.peek();
    if (services.isEmpty) return;

    final positions = serviceController.positionsFor(services.first.id);
    if (positions.isEmpty) return;

    // Preserve insertion order: section → count
    final sectionCounts = <String, int>{};
    for (final pos in positions) {
      sectionCounts[pos.section] = (sectionCounts[pos.section] ?? 0) + 1;
    }

    setState(() {
      _isEditing = true;
      _originalPositionCount = positions.length;
      _sections
        ..clear()
        ..addAll(sectionCounts.keys);
      _counts
        ..clear()
        ..addAll(sectionCounts);
    });
  }

  @override
  void dispose() {
    _sectionCtrl.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Step 1 helpers
  // ---------------------------------------------------------------------------

  void _addSection() {
    final name = _sectionCtrl.text.trim();
    if (name.isEmpty || _sections.contains(name)) return;
    setState(() {
      _sections.add(name);
      _counts[name] = 2; // sensible default
      _sectionCtrl.clear();
    });
  }

  void _removeSection(String name) => setState(() {
    _sections.remove(name);
    _counts.remove(name);
  });

  void _editSection(int index) async {
    final ctrl = TextEditingController(text: _sections[index]);
    final result = await showDialog<String>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF2D1B69),
            title: Text('Rename Section', style: GoogleFonts.inter(color: Colors.white)),
            content: TextField(
              controller: ctrl,
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Section name',
                hintStyle: const TextStyle(color: Colors.white38),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFD4AF37)),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Cancel', style: GoogleFonts.inter(color: Colors.white54)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD4AF37)),
                onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
                child: Text('Save', style: GoogleFonts.inter(color: Colors.black)),
              ),
            ],
          ),
    );
    if (result != null && result.isNotEmpty && result != _sections[index]) {
      setState(() {
        final count = _counts.remove(_sections[index]) ?? 2;
        _sections[index] = result;
        _counts[result] = count;
      });
    }
  }

  // ---------------------------------------------------------------------------
  // Apply
  // ---------------------------------------------------------------------------

  Future<void> _apply() async {
    setState(() => _saving = true);
    // Build flat list: (section, server index within section)
    final positions = <({String section, String name})>[];
    for (final section in _sections) {
      final count = _counts[section] ?? 1;
      for (var i = 1; i <= count; i++) {
        final name = count == 1 ? section : '$section $i';
        positions.add((section: section, name: name));
      }
    }
    await serviceController.applyFloorPlan(positions);
    if (mounted) context.router.maybePop(true);
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          _isEditing ? 'Edit Floor Plan' : 'Floor Plan Setup',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFD4AF37),
            surface: Color(0xFF2D1B69),
          ),
        ),
        child: Stepper(
          currentStep: _step,
          onStepTapped: (i) {
            // Allow going back freely, but only forward if current step is valid
            if (i < _step || _canProceed()) setState(() => _step = i);
          },
          controlsBuilder:
              (_, details) => _StepControls(
                step: _step,
                totalSteps: 3,
                canContinue: _canProceed(),
                saving: _saving,
                onBack: details.onStepCancel,
                onContinue: details.onStepContinue,
                onApply: _apply,
              ),
          onStepContinue: () {
            if (_step < 2) setState(() => _step++);
          },
          onStepCancel: () {
            if (_step > 0) setState(() => _step--);
          },
          steps: [_buildStep1(), _buildStep2(), _buildStep3()],
        ),
      ),
    );
  }

  bool _canProceed() {
    if (_step == 0) return _sections.isNotEmpty;
    if (_step == 1) return _counts.values.every((c) => c >= 1);
    return true;
  }

  Step _buildStep1() {
    return Step(
      title: Text('Sections', style: GoogleFonts.inter(color: Colors.white)),
      subtitle: Text(
        'Define the areas in your building',
        style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
      ),
      isActive: _step >= 0,
      state: _step > 0 ? StepState.complete : StepState.indexed,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_sections.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'Add sections like "Stage", "Main Floor", "Balcony", etc.',
                style: GoogleFonts.inter(color: Colors.white54, fontSize: 13),
              ),
            ),
          // Existing sections
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            onReorder: (oldIndex, newIndex) {
              setState(() {
                if (newIndex > oldIndex) newIndex--;
                final item = _sections.removeAt(oldIndex);
                _sections.insert(newIndex, item);
              });
            },
            children: [
              for (final (i, section) in _sections.indexed)
                _SectionChip(
                  key: ValueKey(section),
                  label: section,
                  onEdit: () => _editSection(i),
                  onDelete: () => _removeSection(section),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // Add new section
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _sectionCtrl,
                  style: const TextStyle(color: Colors.white),
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintText: 'New section name…',
                    hintStyle: const TextStyle(color: Colors.white38),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.06),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFD4AF37)),
                    ),
                  ),
                  onSubmitted: (_) => _addSection(),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _addSection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                child: const Icon(Icons.add, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Step _buildStep2() {
    return Step(
      title: Text('Servers per Section', style: GoogleFonts.inter(color: Colors.white)),
      subtitle: Text(
        'How many people are needed in each area?',
        style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
      ),
      isActive: _step >= 1,
      state: _step > 1 ? StepState.complete : StepState.indexed,
      content: Column(
        children:
            _sections.map((section) {
              final count = _counts[section] ?? 1;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        section,
                        style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                    _CountStepper(
                      value: count,
                      onChanged: (v) => setState(() => _counts[section] = v),
                    ),
                  ],
                ),
              );
            }).toList(),
      ),
    );
  }

  Step _buildStep3() {
    final total = _counts.values.fold(0, (s, v) => s + v);
    final serviceCount = serviceController.serviceList.peek().length;
    // Rename-only when editing and total position count hasn't changed
    final isRenameOnly = _isEditing && total == _originalPositionCount;

    return Step(
      title: Text('Review & Apply', style: GoogleFonts.inter(color: Colors.white)),
      subtitle: Text(
        'Confirm your floor plan',
        style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
      ),
      isActive: _step >= 2,
      state: StepState.indexed,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$total positions × $serviceCount services = ${total * serviceCount} total slots',
            style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 14),
          ..._sections.map((s) {
            final count = _counts[s] ?? 1;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(Icons.place_outlined, color: Color(0xFFD4AF37), size: 16),
                  const SizedBox(width: 10),
                  Expanded(child: Text(s, style: GoogleFonts.inter(color: Colors.white))),
                  Text(
                    '$count server${count == 1 ? '' : 's'}',
                    style: GoogleFonts.inter(color: Colors.white54, fontSize: 13),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 8),
          if (isRenameOnly)
            Row(
              children: [
                const Icon(Icons.check_circle_outline, color: Colors.greenAccent, size: 14),
                const SizedBox(width: 6),
                Text(
                  'Existing assignments will be preserved.',
                  style: GoogleFonts.inter(color: Colors.greenAccent, fontSize: 12),
                ),
              ],
            )
          else
            Row(
              children: [
                const Icon(Icons.warning_amber_outlined, color: Colors.redAccent, size: 14),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Position count changed — all existing assignments will be cleared.',
                    style: GoogleFonts.inter(color: Colors.redAccent, fontSize: 12),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Sub-widgets
// ---------------------------------------------------------------------------

class _SectionChip extends StatelessWidget {
  const _SectionChip({
    super.key,
    required this.label,
    required this.onEdit,
    required this.onDelete,
  });

  final String label;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFD4AF37).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD4AF37).withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.drag_handle, color: Colors.white38, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: GoogleFonts.inter(color: Colors.white, fontSize: 14))),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.white54, size: 18),
            onPressed: onEdit,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          ),
        ],
      ),
    );
  }
}

class _CountStepper extends StatelessWidget {
  const _CountStepper({required this.value, required this.onChanged});
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Btn(icon: Icons.remove, onTap: value > 1 ? () => onChanged(value - 1) : null),
        SizedBox(
          width: 36,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        _Btn(icon: Icons.add, onTap: () => onChanged(value + 1)),
      ],
    );
  }
}

class _Btn extends StatelessWidget {
  const _Btn({required this.icon, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color:
              onTap != null
                  ? const Color(0xFFD4AF37).withValues(alpha: 0.15)
                  : Colors.white.withValues(alpha: 0.04),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: onTap != null ? const Color(0xFFD4AF37) : Colors.white24,
          size: 18,
        ),
      ),
    );
  }
}

class _StepControls extends StatelessWidget {
  const _StepControls({
    required this.step,
    required this.totalSteps,
    required this.canContinue,
    required this.saving,
    required this.onBack,
    required this.onContinue,
    required this.onApply,
  });

  final int step;
  final int totalSteps;
  final bool canContinue;
  final bool saving;
  final VoidCallback? onBack;
  final VoidCallback? onContinue;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final isLast = step == totalSteps - 1;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          if (step > 0)
            TextButton(
              onPressed: onBack,
              child: Text('Back', style: GoogleFonts.inter(color: Colors.white54)),
            ),
          const Spacer(),
          ElevatedButton(
            onPressed:
                saving
                    ? null
                    : isLast
                    ? onApply
                    : (canContinue ? onContinue : null),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
              foregroundColor: Colors.black,
              disabledBackgroundColor: Colors.white12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child:
                saving
                    ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black),
                    )
                    : Text(
                      isLast ? 'Apply to All Services' : 'Continue',
                      style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                    ),
          ),
        ],
      ),
    );
  }
}
