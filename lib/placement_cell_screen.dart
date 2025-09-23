import 'package:flutter/material.dart';

class PlacementCellScreen extends StatelessWidget {
  const PlacementCellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Placement Cell'),
         backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Placement Cell Screen'),
      ),
    );
  }
}
