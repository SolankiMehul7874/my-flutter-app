import 'package:flutter/material.dart';

class TransportManagementScreen extends StatelessWidget {
  const TransportManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transport Management'),
         backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Transport Management Screen'),
      ),
    );
  }
}
