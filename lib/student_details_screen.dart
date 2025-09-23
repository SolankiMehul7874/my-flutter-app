import 'package:flutter/material.dart';
import 'package:myapp/models/applicant.dart';

class StudentDetailsScreen extends StatefulWidget {
  final Applicant student;

  const StudentDetailsScreen({super.key, required this.student});

  @override
  State<StudentDetailsScreen> createState() => _StudentDetailsScreenState();
}

class _StudentDetailsScreenState extends State<StudentDetailsScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.student.fullName);
    _emailController = TextEditingController(text: widget.student.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.student.fullName),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24.0),
            _buildEditableProfileDetails(),
            const SizedBox(height: 24.0),
            _buildSectionCard(
              'Internal Marks',
              Icons.bar_chart,
              Colors.orange,
              _buildMarksList(),
            ),
            const SizedBox(height: 16.0),
            _buildSectionCard(
              'Attendance',
              Icons.check_circle_outline,
              Colors.green,
              _buildAttendanceList(),
            ),
            const SizedBox(height: 16.0),
            _buildSectionCard(
              'Progress & Performance',
              Icons.trending_up,
              Colors.blue,
              _buildPerformanceChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(widget.student.avatarUrl),
            radius: 70,
          ),
          const SizedBox(height: 16.0),
          Text(
            widget.student.fullName,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(
            'Enrollment: ${widget.student.enrollmentNo}',
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildEditableProfileDetails() {
    return Card(
      elevation: 6.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Edit Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20.0),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, Color color, Widget content) {
    return Card(
      elevation: 6.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 30),
                const SizedBox(width: 10.0),
                Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20.0),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildMarksList() {
    return Column(
      children: const [
        ListTile(title: Text('Mathematics'), trailing: Text('85 / 100', style: TextStyle(fontWeight: FontWeight.bold))),
        ListTile(title: Text('Science'), trailing: Text('92 / 100', style: TextStyle(fontWeight: FontWeight.bold))),
        ListTile(title: Text('History'), trailing: Text('78 / 100', style: TextStyle(fontWeight: FontWeight.bold))),
      ],
    );
  }

  Widget _buildAttendanceList() {
    return Column(
      children: const [
        ListTile(title: Text('Total Classes'), trailing: Text('120', style: TextStyle(fontWeight: FontWeight.bold))),
        ListTile(title: Text('Attended Classes'), trailing: Text('110', style: TextStyle(fontWeight: FontWeight.bold))),
        ListTile(title: Text('Attendance Percentage'), trailing: Text('91.67%', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green))),
      ],
    );
  }

  Widget _buildPerformanceChart() {
    return const Center(
      child: Text('Performance chart will be displayed here.'),
    );
  }
}
