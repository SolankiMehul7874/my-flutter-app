import 'package:flutter/material.dart';

class ExaminationManagementScreen extends StatelessWidget {
  const ExaminationManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Examination Management'),
         backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Examination Management Screen'),
      ),
    );
  }
}
