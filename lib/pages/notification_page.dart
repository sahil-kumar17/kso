// notification_page.dart
//
// NOTE: Notifications abhi dummy/placeholder data se aa rahi hain
// (neeche _loadNotifications() dekhein). Jab notifications database
// ready ho jaye, sirf _loadNotifications() ke andar ka logic real
// fetch se replace karna hoga — baqi UI ko haath lagane ki zaroorat
// nahi.

import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  List<Map<String, dynamic>> _notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  void _loadNotifications() {
    // TODO: Jab backend/database ready ho, yahan se real notifications
    // fetch karna, e.g.:
    // final data = await context.read<NotificationService>().fetchAll();
    // setState(() => _notifications = data);
    setState(() {
      _notifications = [
        {
          'title': 'New Scholarship Posted',
          'message': 'HEC Need-Based Scholarship applications are now open.',
          'time': '2h ago',
          'icon': Icons.school_rounded,
          'type': 'Scholarship',
          'isRead': false,
        },
        {
          'title': 'Deadline Reminder',
          'message': 'Google Summer Internship closes in 3 days.',
          'time': '5h ago',
          'icon': Icons.alarm_rounded,
          'type': 'Reminder',
          'isRead': false,
        },
        {
          'title': 'New Internship Posted',
          'message': 'Google Pakistan is hiring summer interns.',
          'time': '1d ago',
          'icon': Icons.work_rounded,
          'type': 'Internship',
          'isRead': true,
        },
        {
          'title': 'Complete Your Profile',
          'message': 'Add your academic details to get better matches.',
          'time': '2d ago',
          'icon': Icons.person_rounded,
          'type': 'System',
          'isRead': true,
        },
      ];
    });
  }

  void _markAsRead(int index) {
    if (_notifications[index]['isRead'] == true) return;
    setState(() => _notifications[index]['isRead'] = true);
    // TODO: backend ko bhi mark-as-read call bhejna (jab API ready ho)
  }

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E293B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _notifications.isEmpty
          ? Center(
        child: Text(
          'No notifications yet.',
          style: TextStyle(color: mutedColor, fontSize: 14),
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final n = _notifications[index];
          return _NotificationTile(
            data: n,
            onTap: () => _markAsRead(index),
          );
        },
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const _NotificationTile({required this.data, required this.onTap});

  Color get _typeColor {
    switch (data['type']) {
      case 'Scholarship':
        return const Color(0xFF0D9488);
      case 'Internship':
        return const Color(0xFF1E293B);
      case 'Reminder':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF64748B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final mutedColor = theme.textTheme.bodySmall?.color;
    final isRead = data['isRead'] as bool;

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
              radius: 20,
              backgroundColor: _typeColor.withOpacity(0.12),
              child: Icon(data['icon'], color: _typeColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          data['title'],
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isRead ? FontWeight.w600 : FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ),
                      if (!isRead)
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(left: 6, top: 3),
                          decoration: const BoxDecoration(
                            color: Color(0xFFF59E0B),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(data['message'], style: TextStyle(fontSize: 12.5, color: mutedColor)),
                  const SizedBox(height: 6),
                  Text(data['time'], style: TextStyle(fontSize: 11, color: mutedColor)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}