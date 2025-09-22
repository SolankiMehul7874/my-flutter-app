import 'package:flutter/material.dart';
import 'package:myapp/services/api_service.dart';
import 'package:myapp/applicant_details_screen.dart';

class FacultyDashboardScreen extends StatefulWidget {
  final String token;
  const FacultyDashboardScreen({super.key, required this.token});

  @override
  State<FacultyDashboardScreen> createState() => _FacultyDashboardScreenState();
}

class _FacultyDashboardScreenState extends State<FacultyDashboardScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<dynamic>> _applicantsFuture;

  @override
  void initState() {
    super.initState();
    _applicantsFuture = _apiService.getApplicants(widget.token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Faculty Dashboard')),
      body: FutureBuilder<List<dynamic>>(
        future: _applicantsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError ||
              (snapshot.hasData && snapshot.data!.first.containsKey('error'))) {
            final error = snapshot.hasError
                ? snapshot.error.toString()
                : snapshot.data!.first['error'];
            return Center(child: Text('Error: $error'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No applicants found.'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final applicant = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  elevation: 4.0,
                  child: ListTile(
                    title: Text(
                      "${applicant['first_name'] ?? ''} ${applicant['last_name'] ?? ''}"
                          .trim(),
                    ),
                    subtitle: Text(applicant['email'] ?? 'No Email'),
                    trailing: Chip(
                      label: Text(applicant['status'] ?? 'Unknown'),
                      backgroundColor: _getStatusColor(applicant['status']),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ApplicantDetailsScreen(
                            applicantId: applicant['id'].toString(),
                            token: widget.token,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return Colors.green.shade100;
      case 'rejected':
        return Colors.red.shade100;
      case 'pending':
        return Colors.orange.shade100;
      default:
        return Colors.grey.shade200;
    }
  }
}
