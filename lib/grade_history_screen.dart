import 'package:flutter/material.dart';

class GradeHistoryScreen extends StatelessWidget {
  const GradeHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grade History')),
      body: const Center(
        child: Text('Grade History Page'),
      ),
    );
  }
}
