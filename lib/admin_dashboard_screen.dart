import 'package:flutter/material.dart';
import 'package:myapp/login_screen.dart';
import 'package:myapp/user_management_screen.dart';
import 'package:myapp/course_and_curriculum.dart';
import 'package:myapp/attendance_records_screen.dart';
import 'package:myapp/examination_management_screen.dart';
import 'package:myapp/fee_management_screen.dart';
import 'package:myapp/communication_screen.dart';
import 'package:myapp/reports_analytics_screen.dart';
import 'package:myapp/system_settings_screen.dart';
import 'package:myapp/library_management_screen.dart';
import 'package:myapp/hostel_management_screen.dart';
import 'package:myapp/transport_management_screen.dart';
import 'package:myapp/placement_cell_screen.dart';
import 'package:myapp/event_management_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  final String token;

  const AdminDashboardScreen({super.key, required this.token});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      drawer: _buildDrawer(),
      body: _buildDashboardBody(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text(
              'Admin Portal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            accountEmail: const Text(
              'admin@example.com',
              style: TextStyle(
                color: Colors.white70,
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.admin_panel_settings,
                size: 40.0,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(Icons.dashboard, 'Dashboard', () => Navigator.pop(context)),
                _buildDrawerItem(Icons.people, 'User Management', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const UserManagementScreen()));
                }),
                _buildDrawerItem(Icons.book, 'Course & Curriculum', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CourseAndCurriculumScreen()));
                }),
                _buildDrawerItem(Icons.event_note, 'Attendance & Academics', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AttendanceRecordsScreen()));
                }),
                _buildDrawerItem(Icons.assessment, 'Examination', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ExaminationManagementScreen()));
                }),
                _buildDrawerItem(Icons.payment, 'Fees & Finance', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const FeeManagementScreen()));
                }),
                _buildDrawerItem(Icons.campaign, 'Communication', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CommunicationScreen()));
                }),
                _buildDrawerItem(Icons.bar_chart, 'Reports & Analytics', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportsAnalyticsScreen()));
                }),
                _buildDrawerItem(Icons.settings, 'System Settings', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SystemSettingsScreen()));
                }),
                const Divider(),
                _buildDrawerItem(Icons.local_library, 'Library Management', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const LibraryManagementScreen()));
                }),
                _buildDrawerItem(Icons.hotel, 'Hostel Management', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const HostelManagementScreen()));
                }),
                _buildDrawerItem(Icons.directions_bus, 'Transport Management', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const TransportManagementScreen()));
                }),
                _buildDrawerItem(Icons.work, 'Placement Cell', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PlacementCellScreen()));
                }),
                _buildDrawerItem(Icons.event, 'Event Management', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const EventManagementScreen()));
                }),
              ],
            ),
          ),
          const Divider(),
          _buildDrawerItem(Icons.logout, 'Logout', () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          }),
        ],
      ),
    );
  }

  ListTile _buildDrawerItem(IconData icon, String title, GestureTapCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }

  Widget _buildDashboardBody() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSummaryCard('Total Students', '1,250', Icons.person, Colors.blue),
        _buildSummaryCard('Total Faculty', '85', Icons.school, Colors.green),
        _buildSummaryCard('Total Courses', '45', Icons.library_books, Colors.orange),
        _buildSummaryCard('Fee Collection', '\$550,000', Icons.attach_money, Colors.purple),
        const SizedBox(height: 20),
        _buildQuickLinks(),
        const SizedBox(height: 20),
        _buildUpcomingEvents(),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 16.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickLinks() {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Quick Links', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10.0,
              runSpacing: 10.0,
              children: [
                _buildQuickLinkChip('Approve Faculty', Icons.person_add, () {}),
                _buildQuickLinkChip('Approve Admissions', Icons.person_add_alt_1, () {}),
                _buildQuickLinkChip('Create Exam', Icons.note_add, () {}),
                _buildQuickLinkChip('Send Announcement', Icons.campaign, () {}),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildQuickLinkChip(String label, IconData icon, VoidCallback onPressed) {
    return ActionChip(
      avatar: Icon(icon, size: 20),
      label: Text(label),
      onPressed: onPressed,
    );
  }

  Widget _buildUpcomingEvents() {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Upcoming Exams & Events', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.event, color: Colors.red),
              title: const Text('Mid-Term Exams'),
              subtitle: const Text('Starts on: 2024-08-15'),
            ),
            ListTile(
              leading: const Icon(Icons.event, color: Colors.blue),
              title: const Text('Annual Tech Fest'),
              subtitle: const Text('Starts on: 2024-09-01'),
            ),
          ],
        ),
      ),
    );
  }
}
