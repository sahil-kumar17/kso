// certification_page.dart
//
// NOTE: Certifications abhi dummy/placeholder data se aa rahi hain
// (neeche _loadCertifications() dekhein). Jab certifications database
// ready ho jaye, sirf _loadCertifications() ke andar ka logic real
// fetch se replace karna hoga — baqi UI ko haath lagane ki zaroorat
// nahi.

import 'package:flutter/material.dart';

class CertificationPage extends StatefulWidget {
  const CertificationPage({super.key});

  @override
  State<CertificationPage> createState() => _CertificationPageState();
}

class _CertificationPageState extends State<CertificationPage> {
  List<Map<String, dynamic>> _certifications = [];

  @override
  void initState() {
    super.initState();
    _loadCertifications();
  }

  void _loadCertifications() {
    // TODO: Jab backend/database ready ho, yahan se real certifications
    // fetch karna, e.g.:
    // final data = await context.read<CertificationService>().fetchAll();
    // setState(() => _certifications = data);
    setState(() {
      _certifications = [
        {
          'title': 'AWS Certified Cloud Practitioner',
          'org': 'Amazon Web Services',
          'category': 'Cloud',
          'cost': 'Free',
          'duration': 'Self-paced',
          'applyLink': 'https://aws.amazon.com/training',
          'icon': Icons.cloud_rounded,
        },
        {
          'title': 'Google Data Analytics Certificate',
          'org': 'Google (Coursera)',
          'category': 'Data Analytics',
          'cost': '\$49/mo',
          'duration': '6 months',
          'applyLink': 'https://coursera.org',
          'icon': Icons.bar_chart_rounded,
        },
        {
          'title': 'Meta Front-End Developer Certificate',
          'org': 'Meta (Coursera)',
          'category': 'Web Development',
          'cost': '\$49/mo',
          'duration': '7 months',
          'applyLink': 'https://coursera.org',
          'icon': Icons.code_rounded,
        },
        {
          'title': 'Cisco CCNA',
          'org': 'Cisco Networking Academy',
          'category': 'Networking',
          'cost': 'Free (Academy)',
          'duration': '1 semester',
          'applyLink': 'https://netacad.com',
          'icon': Icons.router_rounded,
        },
      ];
    });
  }

  void _openCertificationDetail(Map<String, dynamic> certification) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CertificationDetailSheet(certification: certification),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Certifications',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E293B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _certifications.isEmpty
          ? Center(
        child: Text(
          'Certifications coming soon.',
          style: TextStyle(color: mutedColor, fontSize: 14),
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _certifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final c = _certifications[index];
          return _CertificationTile(
            data: c,
            onTap: () => _openCertificationDetail(c),
          );
        },
      ),
    );
  }
}

class _CertificationTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const _CertificationTile({required this.data, required this.onTap});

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
              backgroundColor: const Color(0xFFF59E0B).withOpacity(0.14),
              child: Icon(data['icon'], color: const Color(0xFFB45309), size: 22),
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
                      _infoChip(Icons.category_outlined, data['category']),
                      _infoChip(Icons.payments_outlined, data['cost']),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.schedule_rounded, size: 11, color: mutedColor),
                      const SizedBox(width: 4),
                      Text(
                        data['duration'],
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

class _CertificationDetailSheet extends StatelessWidget {
  final Map<String, dynamic> certification;
  const _CertificationDetailSheet({required this.certification});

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
          Text(certification['title'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 6),
          Text(certification['org'], style: TextStyle(fontSize: 14, color: mutedColor)),
          const SizedBox(height: 16),
          _detailRow(context, Icons.category_outlined, 'Category', certification['category']),
          _detailRow(context, Icons.payments_outlined, 'Cost', certification['cost']),
          _detailRow(context, Icons.schedule_rounded, 'Duration', certification['duration']),
          _detailRow(context, Icons.link_rounded, 'Enroll Link', certification['applyLink']),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Enroll Now'),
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