import 'package:flutter/material.dart';

class ActivityLogScreen extends StatelessWidget {
  const ActivityLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> activities = [
      {
        'title': 'Profile address updated.',
        'time': '1 day ago',
        'icon': Icons.person_outline,
        'color': Colors.blue,
      },
      {
        'title': 'Applied for Bonafide certificate.',
        'time': '3 days ago',
        'icon': Icons.description_outlined,
        'color': Colors.orange,
      },
      {
        'title': 'Viewed Semester 3 results.',
        'time': '1 week ago',
        'icon': Icons.bar_chart_outlined,
        'color': Colors.green,
      },
       {
        'title': 'Tuition fee paid successfully.',
        'time': '2 weeks ago',
        'icon': Icons.payment_outlined,
        'color': Colors.red,
      },
      {
        'title': 'Syllabus for Semester 4 downloaded.',
        'time': '3 weeks ago',
        'icon': Icons.book_outlined,
        'color': Colors.purple,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recent Activity'),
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
          itemCount: activities.length,
          itemBuilder: (context, index) {
            final activity = activities[index];
            return _buildActivityCard(context, activity);
          },
        ),
      ),
    );
  }

  Widget _buildActivityCard(BuildContext context, Map<String, dynamic> activity) {
    return Card(
      elevation: 6.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shadowColor: activity['color'].withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(
            colors: [Colors.white, activity['color'].withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16.0),
          leading: Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: activity['color'].withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(activity['icon'], color: activity['color'], size: 28.0),
          ),
          title: Text(
            activity['title'],
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
          trailing: Text(
            activity['time'],
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
        ),
      ),
    );
  }
}
