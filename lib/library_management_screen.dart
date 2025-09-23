import 'package:flutter/material.dart';

class LibraryManagementScreen extends StatelessWidget {
  const LibraryManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Management'),
         backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Library Management Screen'),
      ),
    );
  }
}
