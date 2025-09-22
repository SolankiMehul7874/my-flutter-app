import 'package:flutter/material.dart';
import 'package:myapp/services/api_service.dart';

class StudentDashboardScreen extends StatefulWidget {
  final String token;
  const StudentDashboardScreen({super.key, required this.token});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  final ApiService _apiService = ApiService();
  String _status = 'Loading...';

  @override
  void initState() {
    super.initState();
    _fetchStatus();
  }

  void _fetchStatus() async {
    final result = await _apiService.getApplicationStatus(widget.token);
    if (mounted) {
      setState(() {
        if (result.containsKey('status')) {
          _status = result['status'];
        } else {
          _status = result['error'] ?? 'Failed to load status';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Application Status')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to your dashboard!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            const Text(
              'Current Application Status:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Chip(
              label: Text(
                _status,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              backgroundColor: _getStatusColor(_status),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
