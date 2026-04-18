import 'package:auto_route/auto_route.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/database/app_database.dart';
import '../../features/volunteers/volunteer_controller.dart';

@RoutePage()
class EditVolunteerScreen extends StatefulWidget {
  const EditVolunteerScreen({super.key, this.volunteer});

  /// If null, we're creating a new volunteer.
  final Volunteer? volunteer;

  @override
  State<EditVolunteerScreen> createState() => _EditVolunteerScreenState();
}

class _EditVolunteerScreenState extends State<EditVolunteerScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.volunteer?.name ?? '');
  late final _phoneController = TextEditingController(text: widget.volunteer?.phone ?? '');
  late final _emailController = TextEditingController(text: widget.volunteer?.email ?? '');
  late bool _isActive = widget.volunteer?.isActive ?? true;
  bool _saving = false;

  bool get _isEditing => widget.volunteer != null;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    if (_isEditing) {
      await volunteerController.updateVolunteer(
        widget.volunteer!.copyWith(
          name: _nameController.text.trim(),
          phone: Value(_phoneController.text.trim().isEmpty ? null : _phoneController.text.trim()),
          email: Value(_emailController.text.trim().isEmpty ? null : _emailController.text.trim()),
          isActive: _isActive,
        ),
      );
    } else {
      await volunteerController.addVolunteer(
        VolunteersCompanion.insert(
          name: _nameController.text.trim(),
          phone: Value(_phoneController.text.trim().isEmpty ? null : _phoneController.text.trim()),
          email: Value(_emailController.text.trim().isEmpty ? null : _emailController.text.trim()),
          isActive: Value(_isActive),
        ),
      );
    }

    if (mounted) context.router.popForced();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        title: Text(
          _isEditing ? 'Edit Volunteer' : 'New Volunteer',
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
            _buildField(
              controller: _nameController,
              label: 'Full Name',
              icon: Icons.person,
              autofocus: true,
              validator: (v) => v == null || v.trim().isEmpty ? 'Name is required' : null,
            ),
            const SizedBox(height: 16),
            _buildField(
              controller: _phoneController,
              label: 'Phone (optional)',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            _buildField(
              controller: _emailController,
              label: 'Email (optional)',
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Active Volunteer',
                        style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Active volunteers can be scheduled',
                        style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                      ),
                    ],
                  ),
                  Switch(
                    value: _isActive,
                    activeThumbColor: const Color(0xFFD4AF37),
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool autofocus = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      autofocus: autofocus,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: Colors.white38),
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
    );
  }
}
