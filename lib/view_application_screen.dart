import 'package:flutter/material.dart';

class ViewApplicationScreen extends StatelessWidget {
  const ViewApplicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Application')),
      body: const Center(
        child: Text('View Application Page'),
      ),
    );
  }
}
