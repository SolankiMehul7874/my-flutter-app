import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Exam Form Deadline Extended',
        'subtitle':
            'The deadline for the winter semester exam form has been extended to 25th September.',
        'category': 'Exam Form',
        'time': '2 hours ago',
        'icon': Icons.assignment_turned_in,
        'color': Colors.orange,
      },
      {
        'title': 'Tech Fest "Innovate 2025"',
        'subtitle':
            'Registrations are now open for our annual tech festival. Don\'t miss out!',
        'category': 'Syllabus',
        'time': '1 day ago',
        'icon': Icons.calendar_today,
        'color': Colors.blue,
      },
      {
        'title': 'Tuition Fee Payment Reminder',
        'subtitle':
            'The last date for tuition fee payment for the upcoming semester is 30th September.',
        'category': 'Payment',
        'time': '3 days ago',
        'icon': Icons.payment,
        'color': Colors.red,
      },
      {
        'title': 'New Results Available',
        'subtitle': 'Your results for the previous semester have been published.',
        'category': 'My Results',
        'time': '1 week ago',
        'icon': Icons.bar_chart,
        'color': Colors.green,
      },
      {
        'title': 'Grade History Updated',
        'subtitle': 'Your grade history has been updated with the latest results.',
        'category': 'Grade History',
        'time': '1 week ago',
        'icon': Icons.history,
        'color': Colors.purple,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primaryContainer,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surface.withOpacity(0.95),
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(12.0),
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final notification = notifications[index];
            return _buildNotificationCard(context, notification);
          },
        ),
      ),
    );
  }

  Widget _buildNotificationCard(BuildContext context, Map<String, dynamic> notification) {
    return Card(
      elevation: 6.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shadowColor: notification['color'].withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(
            colors: [Colors.white, notification['color'].withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16.0),
          leading: Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(notification['icon'], color: notification['color'], size: 28.0),
          ),
          title: Text(
            notification['title'],
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6.0),
              Text(notification['subtitle']),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Chip(
                    label: Text(notification['category']),
                    backgroundColor: notification['color'].withOpacity(0.1),
                    labelStyle: TextStyle(color: notification['color'], fontSize: 12.0),
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  ),
                  const Spacer(),
                  Text(
                    notification['time'],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
