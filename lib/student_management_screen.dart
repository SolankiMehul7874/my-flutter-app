import 'package:flutter/material.dart';
import 'package:myapp/models/applicant.dart';
import 'package:myapp/student_details_screen.dart';

class StudentManagementScreen extends StatefulWidget {
  final String token;

  const StudentManagementScreen({super.key, required this.token});

  @override
  State<StudentManagementScreen> createState() => _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen> {
  final List<Applicant> _students = [
    Applicant(id: '1', firstName: 'Alice', lastName: 'Smith', email: 'alice@example.com', status: 'Enrolled', avatarUrl: 'https://randomuser.me/api/portraits/women/1.jpg', enrollmentNo: '2023001'),
    Applicant(id: '2', firstName: 'Bob', lastName: 'Johnson', email: 'bob@example.com', status: 'Enrolled', avatarUrl: 'https://randomuser.me/api/portraits/men/2.jpg', enrollmentNo: '2023002'),
    Applicant(id: '3', firstName: 'Charlie', lastName: 'Brown', email: 'charlie@example.com', status: 'Enrolled', avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg', enrollmentNo: '2023003'),
  ];

  List<Applicant> _filteredStudents = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredStudents = _students;
    _searchController.addListener(_filterStudents);
  }

  void _filterStudents() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredStudents = _students.where((student) {
        return student.fullName.toLowerCase().contains(query) ||
               student.enrollmentNo.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management'),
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSearchBar(),
            const SizedBox(height: 16.0),
            Expanded(
              child: _filteredStudents.isEmpty
                  ? const Center(child: Text('No students found.'))
                  : _buildStudentList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          labelText: 'Search by name or enrollment no.',
          prefixIcon: Icon(Icons.search, color: Colors.deepPurple),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
        ),
      ),
    );
  }

  Widget _buildStudentList() {
    return ListView.builder(
      itemCount: _filteredStudents.length,
      itemBuilder: (context, index) {
        final student = _filteredStudents[index];
        return Card(
          elevation: 6.0,
          margin: const EdgeInsets.symmetric(vertical: 10.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
          child: InkWell(
            borderRadius: BorderRadius.circular(15.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StudentDetailsScreen(student: student),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(student.avatarUrl),
                    radius: 35,
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(student.fullName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4.0),
                        Text('Enrollment: ${student.enrollmentNo}', style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, color: Colors.deepPurple),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
