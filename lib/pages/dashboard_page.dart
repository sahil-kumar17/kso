// dashboard_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import 'notification_page.dart';
import 'scholarship_page.dart';
import 'internship_page.dart';
import 'certification_page.dart';
import '../widgets/profile_completion_popup.dart';
import 'profile_page.dart';
import '../utils/page_transitions.dart';
import '../widgets/app_drawer.dart';
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedNavIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Filter chips
  final List<String> _filterOptions = ['All', 'Scholarships', 'Internships'];
  int _selectedFilter = 0;

  // Sample latest news/opportunities cards
  final List<Map<String, dynamic>> _latestCards = [
    {
      'title': 'HEC Need-Based Scholarship',
      'org': 'Higher Education Commission',
      'type': 'Scholarship',
      'lastDate': 'Aug 15, 2025',
      'applyLink': 'https://hec.gov.pk',
      'icon': Icons.school_rounded,
    },
    {
      'title': 'Google Summer Internship',
      'org': 'Google Pakistan',
      'type': 'Internship',
      'lastDate': 'Jul 30, 2025',
      'applyLink': 'https://careers.google.com',
      'icon': Icons.work_rounded,
    },
    {
      'title': 'AWS Cloud Certification',
      'org': 'Amazon Web Services',
      'type': 'Certification',
      'lastDate': 'Sep 01, 2025',
      'applyLink': 'https://aws.amazon.com/training',
      'icon': Icons.verified_rounded,
    },
    {
      'title': 'SMIU Merit Scholarship',
      'org': 'SMI University',
      'type': 'Scholarship',
      'lastDate': 'Aug 20, 2025',
      'applyLink': 'https://smiu.edu.pk',
      'icon': Icons.emoji_events_rounded,
    },
  ];

  // Marquee controller
  final ScrollController _marqueeController = ScrollController();

  @override
  void initState() {
    super.initState();
    _startMarquee();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final completion = _getProfileCompletion(); // TODO: profile page banne ke baad real value lagayein

      ProfileCompletionPopup.showIfIncomplete(
        context,
        completion: completion,
        onCompleteProfile: () {
          Navigator.pop(context);
          // TODO: profile page banne ke baad yahan uska route lagayein
          Navigator.push(context, slideRightToLeftRoute(const ProfilePage()));
        },
      );
    });
  }

// TEMPORARY: profile page complete hone tak yeh dummy value use ho rahi hai.
// Baad mein isko AuthService.currentUser se asal completion percentage
// nikalne wale logic se replace kar dena.
  double _getProfileCompletion() {
    return 0.5; // 50% — testing ke liye. Popup dikhega kyunki 90% se kam hai.
  }

  void _startMarquee() async {
    await Future.delayed(const Duration(seconds: 1));
    while (mounted) {
      if (_marqueeController.hasClients) {
        await _marqueeController.animateTo(
          _marqueeController.position.maxScrollExtent,
          duration: const Duration(seconds: 12),
          curve: Curves.linear,
        );
        await Future.delayed(const Duration(milliseconds: 500));
        _marqueeController.jumpTo(0);
      }
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  @override
  void dispose() {
    _marqueeController.dispose();
    super.dispose();
  }

  void _openOpportunityDetail(Map<String, dynamic> card) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _OpportunityDetailSheet(card: card),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().currentUser;
    final userName = user?.name ?? 'User';

    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final mutedColor = theme.textTheme.bodySmall?.color;
    final surfaceColor = theme.colorScheme.surface;
    final borderColor = theme.dividerColor;

    return Scaffold(
      key: _scaffoldKey,

      // ── DRAWER (Hamburger Menu) ──────────────────────────────
      drawer: const AppDrawer(),

      // ── APP BAR (navy — same in both modes by design) ────────
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: Colors.white, size: 26),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: const Text(
          'Welcome to KSO',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          // Notification icon
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_outlined, color: Colors.white, size: 26),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF59E0B),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationPage()),
              );
            },
          ),
          // Profile avatar
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => Navigator.push(context, slideRightToLeftRoute(const ProfilePage())),
              child: CircleAvatar(
                radius: 17,
                backgroundColor: const Color(0xFF0D9488),
                child: Text(
                  userName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          // ── MARQUEE BANNER (navy — same in both modes) ──────
          Container(
            color: const Color(0xFF1E293B),
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: SingleChildScrollView(
              controller: _marqueeController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: Row(
                children: _latestCards.map((card) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, size: 6, color: Color(0xFFF59E0B)),
                        const SizedBox(width: 6),
                        Text(
                          '${card['title']} — Last Date: ${card['lastDate']}',
                          style: const TextStyle(
                            color: Color(0xFFF8FAFC),
                            fontSize: 12,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── SEARCH BAR ─────────────────────────────
                  Container(
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      style: TextStyle(color: textColor),
                      decoration: InputDecoration(
                        hintText: 'Search scholarships, internships...',
                        hintStyle: TextStyle(color: mutedColor, fontSize: 14),
                        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF0D9488)),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.tune_rounded, color: mutedColor),
                          onPressed: () {},
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // ── FILTER CHIPS ────────────────────────────
                  Row(
                    children: List.generate(_filterOptions.length, (i) {
                      final selected = _selectedFilter == i;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedFilter = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                            decoration: BoxDecoration(
                              color: selected ? const Color(0xFF0D9488) : surfaceColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFF0D9488)
                                    : borderColor,
                              ),
                            ),
                            child: Text(
                              _filterOptions[i],
                              style: TextStyle(
                                color: selected ? Colors.white : mutedColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),

                  // ── QUICK INTEREST BUTTONS ──────────────────
                  Text(
                    'Browse by Category',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _categoryButton(
                        context: context,
                        icon: Icons.school_rounded,
                        label: 'Scholarships',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ScholarshipPage()),
                        ),
                      ),
                      const SizedBox(width: 10),
                      _categoryButton(
                        context: context,
                        icon: Icons.work_rounded,
                        label: 'Internships',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const InternshipPage()),
                        ),
                      ),
                      const SizedBox(width: 10),
                      _categoryButton(
                        context: context,
                        icon: Icons.verified_rounded,
                        label: 'Certifications',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CertificationPage()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── LATEST NEWS / OPPORTUNITIES ─────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Latest News',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'See All',
                          style: TextStyle(color: Color(0xFF0D9488), fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Horizontal scrollable cards
                  SizedBox(
                    height: 190,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _latestCards.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final card = _latestCards[index];
                        return _OpportunityCard(
                          card: card,
                          onTap: () => _openOpportunityDetail(card),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── AI RECOMMENDATION BANNER (gradient — same in both modes) ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1E293B), Color(0xFF0D9488)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.smart_toy_rounded, color: Color(0xFFF59E0B), size: 36),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'AI Recommendations',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Get personalized opportunities based on your skills.',
                                style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF59E0B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            minimumSize: Size.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          child: const Text('Explore'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── BOTTOM NAV BAR ───────────────────────────────────────
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedNavIndex,
          onTap: (i) => setState(() => _selectedNavIndex = i),
          backgroundColor: surfaceColor,
          selectedItemColor: const Color(0xFF0D9488),
          unselectedItemColor: mutedColor,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.bookmark_rounded), label: 'Saved'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  // ── CATEGORY BUTTON WIDGET ─────────────────────────────────
  Widget _categoryButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.dividerColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              const Icon(Icons.school_rounded, color: Color(0xFF0D9488), size: 0), // placeholder removed below
              Icon(icon, color: const Color(0xFF0D9488), size: 28),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: theme.textTheme.bodyLarge?.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // NOTE: _buildDrawer, _drawerItem, aur _showProfileMenu neeche
  // ab USE NAHI ho rahe — AppDrawer widget already `drawer:` mein
  // use ho raha hai. Ye purane leftover functions hain, chahein to
  // delete kar sakte hain, warna harmless hain (kabhi call nahi hote).

  Widget _buildDrawer(String userName) {
    return Drawer(
      backgroundColor: const Color(0xFFF8FAFC),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
            color: const Color(0xFF1E293B),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xFF0D9488),
                  child: Text(
                    userName[0].toUpperCase(),
                    style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  userName,
                  style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Text(
                  context.read<AuthService>().currentUser?.email ?? '',
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                _drawerItem(Icons.home_rounded, 'Home', () => Navigator.pop(context)),
                _drawerItem(Icons.school_rounded, 'Scholarships', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ScholarshipPage()));
                }),
                _drawerItem(Icons.work_rounded, 'Internships', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const InternshipPage()));
                }),
                _drawerItem(Icons.verified_rounded, 'Certifications', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const CertificationPage()));
                }),
                _drawerItem(Icons.bookmark_rounded, 'Saved', () => Navigator.pop(context)),
                _drawerItem(Icons.notifications_rounded, 'Notifications', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationPage()));
                }),
                const Divider(color: Color(0xFFE2E8F0), indent: 16, endIndent: 16),
                _drawerItem(Icons.settings_rounded, 'Settings', () => Navigator.pop(context)),
                _drawerItem(Icons.logout_rounded, 'Logout', () {
                  context.read<AuthService>().logout();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                }, color: Colors.red),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? const Color(0xFF0D9488), size: 22),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? const Color(0xFF0F172A),
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }

  // ── PROFILE POPUP MENU ──────────────────────────────────────
  void _showProfileMenu(BuildContext context, String name, String email) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: const Color(0xFF1E293B),
              child: Text(
                name[0].toUpperCase(),
                style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
            const SizedBox(height: 4),
            Text(email, style: const TextStyle(fontSize: 13, color: Color(0xFF64748B))),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                context.read<AuthService>().logout();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E293B),
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── OPPORTUNITY CARD WIDGET ─────────────────────────────────
class _OpportunityCard extends StatelessWidget {
  final Map<String, dynamic> card;
  final VoidCallback onTap;

  const _OpportunityCard({required this.card, required this.onTap});

  Color get _typeColor {
    switch (card['type']) {
      case 'Scholarship': return const Color(0xFF0D9488);
      case 'Internship': return const Color(0xFF1E293B);
      default: return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final mutedColor = theme.textTheme.bodySmall?.color;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.dividerColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: _typeColor.withOpacity(0.12),
              child: Icon(card['icon'], color: _typeColor, size: 20),
            ),
            const SizedBox(height: 10),
            Text(
              card['title'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              card['org'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: mutedColor),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: _typeColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                card['type'],
                style: TextStyle(fontSize: 10, color: _typeColor, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.calendar_today_rounded, size: 10, color: mutedColor),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    card['lastDate'],
                    style: TextStyle(fontSize: 10, color: mutedColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── OPPORTUNITY DETAIL BOTTOM SHEET ────────────────────────
class _OpportunityDetailSheet extends StatelessWidget {
  final Map<String, dynamic> card;
  const _OpportunityDetailSheet({required this.card});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final mutedColor = theme.textTheme.bodySmall?.color;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: theme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            card['title'],
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
          ),
          const SizedBox(height: 6),
          Text(card['org'], style: TextStyle(fontSize: 14, color: mutedColor)),
          const SizedBox(height: 16),
          _detailRow(context, Icons.category_rounded, 'Type', card['type']),
          _detailRow(context, Icons.calendar_today_rounded, 'Last Date', card['lastDate']),
          _detailRow(context, Icons.link_rounded, 'Apply Link', card['applyLink']),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Apply Now'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF59E0B),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _detailRow(BuildContext context, IconData icon, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF0D9488)),
          const SizedBox(width: 10),
          Text('$label: ', style: TextStyle(fontWeight: FontWeight.w600, color: theme.textTheme.bodyLarge?.color, fontSize: 13)),
          Expanded(child: Text(value, style: TextStyle(color: theme.textTheme.bodySmall?.color, fontSize: 13), overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}