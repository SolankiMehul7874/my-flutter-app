import 'package:flutter/material.dart';

class HostelManagementScreen extends StatelessWidget {
  const HostelManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hostel Management'),
         backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Hostel Management Screen'),
      ),
    );
  }
}
