import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:myapp/course_details_screen.dart';

class CourseManagementScreen extends StatefulWidget {
  const CourseManagementScreen({super.key});

  @override
  State<CourseManagementScreen> createState() => _CourseManagementScreenState();
}

class _CourseManagementScreenState extends State<CourseManagementScreen> {
  final List<Course> _courses = [
    Course(name: 'Introduction to Programming', code: 'CS101'),
    Course(name: 'Data Structures and Algorithms', code: 'CS201'),
    Course(name: 'Database Management Systems', code: 'CS301'),
  ];

  void _pickSyllabus(Course course) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      // Handle the picked file
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Syllabus uploaded for ${course.name}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Management'),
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
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _courses.length,
        itemBuilder: (context, index) {
          final course = _courses[index];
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
                    builder: (context) => CourseDetailsScreen(course: course),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.school, color: Colors.deepPurple, size: 40),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(course.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4.0),
                          Text(course.code, style: TextStyle(color: Colors.grey[600])),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.upload_file, color: Colors.deepPurple),
                      onPressed: () => _pickSyllabus(course),
                      tooltip: 'Upload Syllabus',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class Course {
  final String name;
  final String code;

  Course({required this.name, required this.code});
}
