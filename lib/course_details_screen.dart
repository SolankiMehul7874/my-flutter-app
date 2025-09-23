import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:myapp/course_management_screen.dart';
import 'package:myapp/models/note.dart';

class CourseDetailsScreen extends StatefulWidget {
  final Course course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  final List<Note> _notes = [
    Note(title: 'Chapter 1: Introduction', description: 'A brief overview of the course.', filePath: ''),
    Note(title: 'Chapter 2: Basic Concepts', description: 'Fundamental concepts and definitions.', filePath: ''),
  ];

  final double _syllabusProgress = 0.6; // Dummy progress value

  void _addNote() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      final pickedFile = result.files.single;
      final titleController = TextEditingController();
      final descriptionController = TextEditingController();
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Add Note'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _notes.add(Note(
                      title: titleController.text,
                      description: descriptionController.text,
                      filePath: pickedFile.path!,
                    ));
                  });
                  Navigator.pop(context);
                },
                child: const Text('Add'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.course.name),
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
            _buildSyllabusProgress(),
            const SizedBox(height: 24.0),
            _buildNotesSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        backgroundColor: Theme.of(context).colorScheme.primary,
        tooltip: 'Add Note',
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildSyllabusProgress() {
    return Card(
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade200, Colors.deepPurple.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Syllabus Progress', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 16.0),
              LinearProgressIndicator(
                value: _syllabusProgress,
                minHeight: 12,
                backgroundColor: Colors.white.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: 10.0),
              Align(
                alignment: Alignment.centerRight,
                child: Text('${(_syllabusProgress * 100).toInt()}% Complete', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Study Notes', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16.0),
        _notes.isEmpty
            ? const Center(child: Text('No notes yet.'))
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  final note = _notes[index];
                  return Card(
                    elevation: 4.0,
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    child: ListTile(
                      leading: const Icon(Icons.description, color: Colors.deepPurple),
                      title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(note.description),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        // Handle note tap - e.g., open the file
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Opening note: ${note.title}')),
                        );
                      },
                    ),
                  );
                },
              ),
      ],
    );
  }
}
