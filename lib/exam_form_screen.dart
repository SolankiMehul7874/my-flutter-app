import 'package:flutter/material.dart';

class ExamFormScreen extends StatelessWidget {
  const ExamFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exam Form')),
      body: const Center(
        child: Text('Exam Form Page'),
      ),
    );
  }
}
