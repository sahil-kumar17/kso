// lib/widgets/app_drawer.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/theme_service.dart';
import '../pages/login_page.dart';
import '../pages/profile_page.dart';
import '../pages/notification_page.dart';
import '../pages/scholarship_page.dart';
import '../pages/internship_page.dart';
import '../services/language_service.dart';

// ── COLORS (accent colors — same in both modes) ─────────────
class _C {
  static const primary    = Color(0xFF1E293B); // Deep Navy
  static const secondary  = Color(0xFF0D9488); // Slate Cyan
  static const accent     = Color(0xFFF59E0B); // Warm Amber
  static const success    = Color(0xFF10B981); // Muted Emerald
  static const bg         = Color(0xFFF8FAFC); // Canvas Background
  static const surface    = Color(0xFFFFFFFF); // Pure White
  static const textDark   = Color(0xFF0F172A); // Dark Charcoal
  static const textMuted  = Color(0xFF64748B); // Cool Gray
  static const border     = Color(0xFFE2E8F0);
  static const headerSub  = Color(0xFF94A3B8);
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  // profile completion: 0.0 → 1.0
  // TODO: replace with real calculation from user model
  double _completionPercent(dynamic user) {
    if (user == null) return 0.0;
    int filled = 0;
    if ((user.name?.isNotEmpty ?? false)) filled++;
    if ((user.email?.isNotEmpty ?? false)) filled++;
    // add more fields when User model is extended
    return (filled / 2).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().currentUser;
    final userName  = user?.name  ?? 'User';
    final userEmail = user?.email ?? '';
    final percent   = _completionPercent(user);
    final pctInt    = (percent * 100).round();

    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          // ════════════════════════════════════════════════
          // HEADER  (navy rounded card)
          // ════════════════════════════════════════════════
          _DrawerHeader(
            userName:  userName,
            userEmail: userEmail,
            percent:   percent,
            pctInt:    pctInt,
            onTapProfile: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),

          // ════════════════════════════════════════════════
          // SCROLLABLE MENU ITEMS
          // ════════════════════════════════════════════════
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [

                // ── USER SECTION ────────────────────────
                _SectionLabel('user section'),
                _DrawerItem(
                  icon:  Icons.edit_outlined,
                  label: 'Edit Profile',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfilePage()),
                    );
                  },
                ),
                _DrawerItem(
                  icon:  Icons.description_outlined,
                  label: 'My Résumé',
                  onTap: () => _stub(context, 'My Résumé'),
                ),
                _DrawerItem(
                  icon:  Icons.bookmark_outline_rounded,
                  label: 'Saved',
                  onTap: () => _stub(context, 'Saved'),
                ),
                _DrawerItem(
                  icon:  Icons.lightbulb_outline_rounded,
                  label: 'Opportunities',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ScholarshipPage()),
                    );
                  },
                ),

                _Divider(),

                // ── NOTIFICATIONS ────────────────────────
                _SectionLabel('notifications'),
                _DrawerItem(
                  icon:  Icons.notifications_outlined,
                  label: 'All Notifications',
                  badge: '3',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const NotificationPage()),
                    );
                  },
                ),
                _DrawerItem(
                  icon:  Icons.alarm_outlined,
                  label: 'Deadline Reminders',
                  onTap: () => _stub(context, 'Deadline Reminders'),
                ),
                _DrawerItem(
                  icon:  Icons.new_releases_outlined,
                  label: 'New Opportunities',
                  onTap: () => _stub(context, 'New Opportunities'),
                ),

                _Divider(),

                // ── SETTINGS ────────────────────────────
                _SectionLabel('settings'),
                _DrawerItem(
                  icon:  Icons.dark_mode_outlined,
                  label: 'Dark Mode',
                  trailing: Consumer<ThemeService>(
                    builder: (context, themeService, _) {
                      return Switch(
                        value: themeService.isDarkMode,
                        onChanged: (value) => themeService.toggleTheme(value),
                        activeColor: _C.secondary,
                        materialTapTargetSize:
                        MaterialTapTargetSize.shrinkWrap,
                      );
                    },
                  ),
                  onTap: () {},
                ),
                _DrawerItem(
                  icon:  Icons.language_outlined,
                  label: 'Language',
                  trailing: Consumer<LanguageService>(
                    builder: (context, langService, _) {
                      return Text(
                        langService.languageLabel,
                        style: TextStyle(
                          color: Theme.of(context).textTheme.bodySmall?.color,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                  onTap: () => _showLanguagePicker(context),
                ),
                _DrawerItem(
                  icon:  Icons.lock_outline_rounded,
                  label: 'Privacy & Security',
                  onTap: () => _stub(context, 'Privacy & Security'),
                ),

                _Divider(),

                // ── SUPPORT ─────────────────────────────
                _SectionLabel('support'),
                _DrawerItem(
                  icon:  Icons.help_outline_rounded,
                  label: 'Help Center',
                  onTap: () => _stub(context, 'Help Center'),
                ),
                _DrawerItem(
                  icon:  Icons.mail_outline_rounded,
                  label: 'Contact Us',
                  onTap: () => _stub(context, 'Contact Us'),
                ),
                _DrawerItem(
                  icon:  Icons.flag_outlined,
                  label: 'Report & Issue',
                  onTap: () => _stub(context, 'Report & Issue'),
                ),
                _DrawerItem(
                  icon:  Icons.quiz_outlined,
                  label: "FAQ's",
                  onTap: () => _stub(context, "FAQ's"),
                ),

                _Divider(),

                // ── ABOUT ────────────────────────────────
                _SectionLabel('About'),
                _DrawerItem(
                  icon:  Icons.info_outline_rounded,
                  label: 'About KSO',
                  onTap: () => _stub(context, 'About KSO'),
                ),
                _DrawerItem(
                  icon:  Icons.privacy_tip_outlined,
                  label: 'Privacy Policy',
                  onTap: () => _stub(context, 'Privacy Policy'),
                ),
                _DrawerItem(
                  icon:  Icons.article_outlined,
                  label: 'Terms & Conditions',
                  onTap: () => _stub(context, 'Terms & Conditions'),
                ),
                _DrawerItem(
                  icon:  Icons.system_update_outlined,
                  label: 'App Version',
                  trailing: Text(
                    'v1.0.0',
                    style: TextStyle(
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                  onTap: () {},
                ),

                _Divider(),

                // ── ACCOUNT / LOGOUT ─────────────────────
                _SectionLabel('Account'),
                _DrawerItem(
                  icon:   Icons.logout_rounded,
                  label:  'Logout',
                  color:  Colors.red,
                  onTap:  () {
                    Navigator.pop(context);
                    context.read<AuthService>().logout();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (_) => const LoginPage()),
                          (_) => false,
                    );
                  },
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _stub(BuildContext context, String name) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name — coming soon!'),
        backgroundColor: _C.secondary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }
  void _showLanguagePicker(BuildContext context) {
    final langService = context.read<LanguageService>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Language',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(height: 16),
            _languageOption(context, langService, AppLanguage.english, 'English'),
            _languageOption(context, langService, AppLanguage.urdu, 'اردو'),
            _languageOption(context, langService, AppLanguage.romanUrdu, 'Roman Urdu'),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _languageOption(
      BuildContext context,
      LanguageService langService,
      AppLanguage lang,
      String label,
      ) {
    final isSelected = langService.language == lang;

    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: Theme.of(context).textTheme.bodyLarge?.color,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle_rounded, color: Color(0xFF0D9488))
          : null,
      onTap: () {
        langService.setLanguage(lang);
        Navigator.pop(context);
      },
    );
  }
}

// ══════════════════════════════════════════════════════════
// HEADER WIDGET (navy card — same in both modes by design)
// ══════════════════════════════════════════════════════════
class _DrawerHeader extends StatelessWidget {
  final String  userName;
  final String  userEmail;
  final double  percent;
  final int     pctInt;
  final VoidCallback onTapProfile;

  const _DrawerHeader({
    required this.userName,
    required this.userEmail,
    required this.percent,
    required this.pctInt,
    required this.onTapProfile,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapProfile,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 52, 20, 22),
        decoration: const BoxDecoration(
          color: Color(0xFF1E293B),
          borderRadius: BorderRadius.only(
            bottomLeft:  Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Label row
            const Text(
              'user profile',
              style: TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 12),

            // Avatar + Name + Email
            Row(
              children: [
                // Avatar
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 27,
                        backgroundColor: const Color(0xFF0D9488),
                        child: Text(
                          userName.isNotEmpty
                              ? userName[0].toUpperCase()
                              : '?',
                          style: const TextStyle(
                            fontSize: 22,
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
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF59E0B),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt_rounded,
                            size: 11, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),

                // Name + email
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        userEmail,
                        style: const TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Arrow
                const Icon(Icons.chevron_right_rounded,
                    color: Color(0xFF64748B), size: 20),
              ],
            ),

            const SizedBox(height: 18),

            // ── PROFILE COMPLETION PROGRESS BAR ──────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Profile Completion',
                  style: TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '$pctInt%',
                  style: TextStyle(
                    color: pctInt == 100
                        ? const Color(0xFF10B981)
                        : const Color(0xFFF59E0B),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 6,
                backgroundColor: const Color(0xFF334155),
                valueColor: AlwaysStoppedAnimation<Color>(
                  pctInt == 100
                      ? const Color(0xFF10B981) // success green
                      : const Color(0xFFF59E0B), // amber otherwise
                ),
              ),
            ),
            const SizedBox(height: 6),
            if (pctInt < 100)
              const Text(
                'Complete your profile to get better matches',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 10.5,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════
// REUSABLE WIDGETS
// ══════════════════════════════════════════════════════════

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF0D9488), // Slate Cyan — same in both modes
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData      icon;
  final String        label;
  final VoidCallback  onTap;
  final Color?        color;
  final String?       badge;
  final Widget?       trailing;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
    this.badge,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    // theme se text color liya — light mode mein dark text, dark mode mein light text
    final tileColor = color ?? Theme.of(context).textTheme.bodyLarge?.color;

    return ListTile(
      dense: true,
      horizontalTitleGap: 8,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      leading: Icon(icon, size: 20, color: color ?? const Color(0xFF0D9488)),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 13.5,
          color: tileColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: badge != null
          ? Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        decoration: BoxDecoration(
          color: const Color(0xFFF59E0B),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          badge!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : trailing ??
          Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
      onTap: onTap,
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Theme.of(context).dividerColor,
      indent: 16,
      endIndent: 16,
      height: 12,
      thickness: 0.8,
    );
  }
}