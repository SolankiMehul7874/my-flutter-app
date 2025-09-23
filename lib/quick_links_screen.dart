import 'package:flutter/material.dart';
import 'package:myapp/notifications_screen.dart';
import 'package:myapp/syllabus_screen.dart';
import 'package:myapp/view_application_screen.dart';
import 'package:myapp/admit_card_screen.dart';
import 'package:myapp/payment_screen.dart';
import 'package:myapp/support_screen.dart';
import 'package:myapp/exam_form_screen.dart';
import 'package:myapp/my_results_screen.dart';
import 'package:myapp/grade_history_screen.dart';
import 'package:myapp/activity_log_screen.dart';

class QuickLinksScreen extends StatelessWidget {
  const QuickLinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> quickLinks = [
      {
        'title': 'Notifications',
        'icon': Icons.notifications,
        'page': const NotificationsScreen(),
        'color': Colors.orange,
      },
      {
        'title': 'Syllabus',
        'icon': Icons.book,
        'page': const SyllabusScreen(),
        'color': Colors.blue,
      },
      {
        'title': 'View Application',
        'icon': Icons.assignment,
        'page': const ViewApplicationScreen(),
        'color': Colors.green,
      },
      {
        'title': 'Admit Card',
        'icon': Icons.card_membership,
        'page': const AdmitCardScreen(),
        'color': Colors.purple,
      },
      {
        'title': 'Payment',
        'icon': Icons.payment,
        'page': const PaymentScreen(),
        'color': Colors.red,
      },
      {
        'title': 'Support',
        'icon': Icons.support_agent,
        'page': const SupportScreen(),
        'color': Colors.teal,
      },
      {
        'title': 'Exam Form',
        'icon': Icons.assignment_turned_in,
        'page': const ExamFormScreen(),
        'color': Colors.indigo,
      },
      {
        'title': 'My Results',
        'icon': Icons.bar_chart,
        'page': const MyResultsScreen(),
        'color': Colors.deepPurple,
      },
      {
        'title': 'Grade History',
        'icon': Icons.history,
        'page': const GradeHistoryScreen(),
        'color': Colors.brown,
      },
      {
        'title': 'Activity Log',
        'icon': Icons.timeline,
        'page': const ActivityLogScreen(),
        'color': Colors.pink,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Links'),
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
        child: GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            childAspectRatio: 1.1,
          ),
          itemCount: quickLinks.length,
          itemBuilder: (context, index) {
            final link = quickLinks[index];
            return _buildQuickLinkCard(
                context, link['title'], link['icon'], link['page'], link['color']);
          },
        ),
      ),
    );
  }

  Widget _buildQuickLinkCard(
      BuildContext context, String title, IconData icon, Widget page, Color color) {
    return Card(
      elevation: 8.0,
      shadowColor: color.withOpacity(0.4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            gradient: LinearGradient(
              colors: [
                Colors.white,
                color.withOpacity(0.1),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36.0, color: color),
              ),
              const SizedBox(height: 16.0),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
