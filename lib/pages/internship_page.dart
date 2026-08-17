// internship_page.dart
//
// NOTE: Internships abhi dummy/placeholder data se aa rahi hain
// (neeche _loadInternships() dekhein). Jab internships database
// ready ho jaye, sirf _loadInternships() ke andar ka logic real
// fetch se replace karna hoga — baqi UI ko haath lagane ki zaroorat
// nahi.

import 'package:flutter/material.dart';

class InternshipPage extends StatefulWidget {
  const InternshipPage({super.key});

  @override
  State<InternshipPage> createState() => _InternshipPageState();
}

class _InternshipPageState extends State<InternshipPage> {
  List<Map<String, dynamic>> _internships = [];

  @override
  void initState() {
    super.initState();
    _loadInternships();
  }

  void _loadInternships() {
    // TODO: Jab backend/database ready ho, yahan se real internships
    // fetch karna, e.g.:
    // final data = await context.read<InternshipService>().fetchAll();
    // setState(() => _internships = data);
    setState(() {
      _internships = [
        {
          'title': 'Summer Software Engineering Intern',
          'org': 'Google Pakistan',
          'mode': 'Remote',
          'duration': '3 months',
          'lastDate': 'Jul 30, 2025',
          'applyLink': 'https://careers.google.com',
          'icon': Icons.work_rounded,
        },
        {
          'title': 'Data Analyst Intern',
          'org': 'Systems Limited',
          'mode': 'On-site — Karachi',
          'duration': '6 weeks',
          'lastDate': 'Aug 10, 2025',
          'applyLink': 'https://systemsltd.com/careers',
          'icon': Icons.bar_chart_rounded,
        },
        {
          'title': 'UI/UX Design Intern',
          'org': 'TRG Pakistan',
          'mode': 'Hybrid — Karachi',
          'duration': '2 months',
          'lastDate': 'Aug 18, 2025',
          'applyLink': 'https://trgpakistan.com/careers',
          'icon': Icons.design_services_rounded,
        },
        {
          'title': 'Mobile App Development Intern',
          'org': 'Careem',
          'mode': 'Remote',
          'duration': '3 months',
          'lastDate': 'Sep 05, 2025',
          'applyLink': 'https://careers.careem.com',
          'icon': Icons.phone_android_rounded,
        },
      ];
    });
  }

  void _openInternshipDetail(Map<String, dynamic> internship) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _InternshipDetailSheet(internship: internship),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Internships',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E293B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _internships.isEmpty
          ? Center(
        child: Text(
          'Internships coming soon.',
          style: TextStyle(color: mutedColor, fontSize: 14),
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _internships.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final internship = _internships[index];
          return _InternshipTile(
            data: internship,
            onTap: () => _openInternshipDetail(internship),
          );
        },
      ),
    );
  }
}

class _InternshipTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const _InternshipTile({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final mutedColor = theme.textTheme.bodySmall?.color;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: const Color(0xFF1E293B).withOpacity(0.1),
              child: Icon(data['icon'], color: const Color(0xFF1E293B), size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['title'],
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor),
                  ),
                  const SizedBox(height: 3),
                  Text(data['org'], style: TextStyle(fontSize: 12.5, color: mutedColor)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _infoChip(Icons.place_outlined, data['mode']),
                      _infoChip(Icons.schedule_rounded, data['duration']),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_rounded, size: 11, color: mutedColor),
                      const SizedBox(width: 4),
                      Text(
                        'Apply by ${data['lastDate']}',
                        style: TextStyle(fontSize: 11, color: mutedColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: mutedColor, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0D9488).withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: const Color(0xFF0D9488)),
          const SizedBox(width: 3),
          Text(label, style: const TextStyle(fontSize: 10.5, color: Color(0xFF0D9488), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _InternshipDetailSheet extends StatelessWidget {
  final Map<String, dynamic> internship;
  const _InternshipDetailSheet({required this.internship});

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
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(internship['title'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 6),
          Text(internship['org'], style: TextStyle(fontSize: 14, color: mutedColor)),
          const SizedBox(height: 16),
          _detailRow(context, Icons.place_outlined, 'Mode', internship['mode']),
          _detailRow(context, Icons.schedule_rounded, 'Duration', internship['duration']),
          _detailRow(context, Icons.calendar_today_rounded, 'Last Date', internship['lastDate']),
          _detailRow(context, Icons.link_rounded, 'Apply Link', internship['applyLink']),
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