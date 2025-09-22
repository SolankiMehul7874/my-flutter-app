import 'package:flutter/material.dart';

class QuickLinksScreen extends StatelessWidget {
  const QuickLinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quick Links')),
      body: const Center(
        child: Text('Quick Links Page'),
      ),
    );
  }
}
