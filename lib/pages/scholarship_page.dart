// scholarship_page.dart
//
// NOTE: Scholarships abhi dummy/placeholder data se aa rahi hain
// (neeche _loadScholarships() dekhein). Jab scholarships database
// ready ho jaye, sirf _loadScholarships() ke andar ka logic real
// fetch se replace karna hoga — baqi UI ko haath lagane ki zaroorat
// nahi.

import 'package:flutter/material.dart';

class ScholarshipPage extends StatefulWidget {
  const ScholarshipPage({super.key});

  @override
  State<ScholarshipPage> createState() => _ScholarshipPageState();
}

class _ScholarshipPageState extends State<ScholarshipPage> {
  List<Map<String, dynamic>> _scholarships = [];

  @override
  void initState() {
    super.initState();
    _loadScholarships();
  }

  void _loadScholarships() {
    // TODO: Jab backend/database ready ho, yahan se real scholarships
    // fetch karna, e.g.:
    // final data = await context.read<ScholarshipService>().fetchAll();
    // setState(() => _scholarships = data);
    setState(() {
      _scholarships = [
        {
          'title': 'HEC Need-Based Scholarship',
          'org': 'Higher Education Commission',
          'amount': 'Full Tuition',
          'basis': 'Need-Based',
          'lastDate': 'Aug 15, 2025',
          'applyLink': 'https://hec.gov.pk',
          'icon': Icons.account_balance_rounded,
        },
        {
          'title': 'SMIU Merit Scholarship',
          'org': 'SMI University',
          'amount': '50% Tuition Waiver',
          'basis': 'Merit-Based',
          'lastDate': 'Aug 20, 2025',
          'applyLink': 'https://smiu.edu.pk',
          'icon': Icons.emoji_events_rounded,
        },
        {
          'title': 'Ehsaas Undergraduate Scholarship',
          'org': 'Ehsaas Program',
          'amount': 'Full Funding',
          'basis': 'Need-Based',
          'lastDate': 'Sep 10, 2025',
          'applyLink': 'https://ehsaas.gov.pk',
          'icon': Icons.volunteer_activism_rounded,
        },
        {
          'title': 'Fulbright Scholarship Program',
          'org': 'USEFP',
          'amount': 'Full Funding + Stipend',
          'basis': 'Merit-Based',
          'lastDate': 'Sep 25, 2025',
          'applyLink': 'https://usefp.org',
          'icon': Icons.school_rounded,
        },
      ];
    });
  }

  void _openScholarshipDetail(Map<String, dynamic> scholarship) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ScholarshipDetailSheet(scholarship: scholarship),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Scholarships',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E293B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _scholarships.isEmpty
          ? Center(
        child: Text(
          'Scholarships coming soon.',
          style: TextStyle(color: mutedColor, fontSize: 14),
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _scholarships.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final s = _scholarships[index];
          return _ScholarshipTile(
            data: s,
            onTap: () => _openScholarshipDetail(s),
          );
        },
      ),
    );
  }
}

class _ScholarshipTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const _ScholarshipTile({required this.data, required this.onTap});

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
              backgroundColor: const Color(0xFF0D9488).withOpacity(0.12),
              child: Icon(data['icon'], color: const Color(0xFF0D9488), size: 22),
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
                      _infoChip(Icons.payments_outlined, data['amount']),
                      _infoChip(Icons.check_circle_outline_rounded, data['basis']),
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
        color: const Color(0xFFF59E0B).withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: const Color(0xFFB45309)),
          const SizedBox(width: 3),
          Text(label, style: const TextStyle(fontSize: 10.5, color: Color(0xFFB45309), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _ScholarshipDetailSheet extends StatelessWidget {
  final Map<String, dynamic> scholarship;
  const _ScholarshipDetailSheet({required this.scholarship});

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
          Text(scholarship['title'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 6),
          Text(scholarship['org'], style: TextStyle(fontSize: 14, color: mutedColor)),
          const SizedBox(height: 16),
          _detailRow(context, Icons.payments_outlined, 'Amount', scholarship['amount']),
          _detailRow(context, Icons.check_circle_outline_rounded, 'Basis', scholarship['basis']),
          _detailRow(context, Icons.calendar_today_rounded, 'Last Date', scholarship['lastDate']),
          _detailRow(context, Icons.link_rounded, 'Apply Link', scholarship['applyLink']),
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