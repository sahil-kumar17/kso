// profile_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isEditing = false;
  bool _isSaving = false;

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  final _universityController = TextEditingController();
  final _degreeController = TextEditingController();
  final _departmentController = TextEditingController();
  final _semesterController = TextEditingController();
  final _cgpaController = TextEditingController();

  final _linkedinController = TextEditingController();
  final _githubController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final user = context.read<AuthService>().currentUser;

    _fullNameController.text = user?.name ?? '';
    _emailController.text = user?.email ?? '';
    _phoneController.text = user?.phone ?? '';
    _universityController.text = user?.university ?? '';
    _degreeController.text = user?.degree ?? '';
    _departmentController.text = user?.department ?? '';
    _semesterController.text = user?.semester ?? '';
    _cgpaController.text = user?.cgpa ?? '';
    _linkedinController.text = user?.linkedin ?? '';
    _githubController.text = user?.github ?? '';
  }

  Future<void> _saveProfile() async {
    setState(() => _isSaving = true);

    final authService = context.read<AuthService>();
    final error = await authService.updateProfile(
      phone: _phoneController.text.trim(),
      university: _universityController.text.trim(),
      degree: _degreeController.text.trim(),
      department: _departmentController.text.trim(),
      semester: _semesterController.text.trim(),
      cgpa: _cgpaController.text.trim(),
      linkedin: _linkedinController.text.trim(),
      github: _githubController.text.trim(),
    );

    if (!mounted) return;

    setState(() {
      _isSaving = false;
      if (error == null) _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(error ?? 'Profile updated'),
        backgroundColor: error != null ? Colors.red : const Color(0xFF10B981),
      ),
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _universityController.dispose();
    _degreeController.dispose();
    _departmentController.dispose();
    _semesterController.dispose();
    _cgpaController.dispose();
    _linkedinController.dispose();
    _githubController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().currentUser;
    final userName = user?.name ?? 'User';
    final userEmail = user?.email ?? '';

    return Scaffold(
      body: Column(
        children: [
          // ── HEADER ─────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 28),
            decoration: const BoxDecoration(
              color: Color(0xFF1E293B),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 4),
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 41,
                        backgroundColor: const Color(0xFF0D9488),
                        child: Text(
                          userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                          style: const TextStyle(
                            fontSize: 34,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF59E0B),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  userName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  userEmail,
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                ),
              ],
            ),
          ),

          // ── FORM ───────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle(context, 'Personal Information'),
                  const SizedBox(height: 10),
                  _field(context, 'Full Name', _fullNameController, icon: Icons.badge_outlined),
                  _field(context, 'Email', _emailController, icon: Icons.email_outlined, enabled: false),
                  _field(context, 'Phone Number', _phoneController, icon: Icons.phone_outlined),

                  const SizedBox(height: 22),
                  _sectionTitle(context, 'Academic Information'),
                  const SizedBox(height: 10),
                  _field(context, 'University', _universityController, icon: Icons.account_balance_outlined),
                  _field(context, 'Degree', _degreeController, icon: Icons.school_outlined),
                  _field(context, 'Department', _departmentController, icon: Icons.apartment_outlined),
                  _field(context, 'Semester', _semesterController, icon: Icons.numbers_rounded),
                  _field(context, 'CGPA', _cgpaController, icon: Icons.grade_outlined),

                  const SizedBox(height: 22),
                  _sectionTitle(context, 'Links'),
                  const SizedBox(height: 10),
                  _field(context, 'LinkedIn Profile Link', _linkedinController, icon: Icons.link_rounded),
                  _field(context, 'GitHub', _githubController, icon: Icons.code_rounded),

                  const SizedBox(height: 24),

                  // ── EDIT / SAVE ─────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isSaving
                              ? null
                              : () => setState(() {
                            _isEditing = !_isEditing;
                            if (!_isEditing) _loadUserData(); // cancel: revert changes
                          }),
                          icon: Icon(
                            _isEditing ? Icons.close_rounded : Icons.edit_outlined,
                            size: 18,
                            color: const Color(0xFF0D9488),
                          ),
                          label: Text(
                            _isEditing ? 'Cancel' : 'Edit',
                            style: const TextStyle(
                              color: Color(0xFF0D9488),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF0D9488)),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: (_isEditing && !_isSaving) ? _saveProfile : null,
                          icon: _isSaving
                              ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : const Icon(Icons.check_rounded, size: 18),
                          label: Text(_isSaving ? 'Saving...' : 'Save'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF59E0B),
                            disabledBackgroundColor: const Color(0xFFF59E0B).withOpacity(0.4),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ── LOGOUT ───────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.read<AuthService>().logout();
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      icon: const Icon(Icons.logout_rounded, size: 18, color: Colors.red),
                      label: const Text(
                        'Logout',
                        style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      ),
    );
  }

  Widget _field(
      BuildContext context,
      String label,
      TextEditingController controller, {
        required IconData icon,
        bool enabled = true,
      }) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final mutedColor = theme.textTheme.bodySmall?.color;
    final borderColor = theme.dividerColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        enabled: enabled && _isEditing,
        style: TextStyle(color: textColor, fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: mutedColor, fontSize: 13),
          prefixIcon: Icon(icon, size: 19, color: mutedColor),
          filled: true,
          fillColor: (_isEditing && enabled)
              ? theme.colorScheme.surface
              : theme.colorScheme.surface.withOpacity(0.5),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF0D9488), width: 1.5),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: borderColor),
          ),
        ),
      ),
    );
  }
}