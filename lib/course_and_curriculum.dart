import 'package:flutter/material.dart';

class CourseAndCurriculumScreen extends StatelessWidget {
  const CourseAndCurriculumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course & Curriculum'),
         backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Course & Curriculum Screen'),
      ),
    );
  }
}
