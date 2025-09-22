import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:myapp/services/api_service.dart';

class ApplicantDetailsScreen extends StatefulWidget {
  final String applicantId;
  final String token;

  const ApplicantDetailsScreen({
    super.key,
    required this.applicantId,
    required this.token,
  });

  @override
  State<ApplicantDetailsScreen> createState() => _ApplicantDetailsScreenState();
}

class _ApplicantDetailsScreenState extends State<ApplicantDetailsScreen> {
  final ApiService _apiService = ApiService();
  late Future<Map<String, dynamic>> _applicantDetailsFuture;

  @override
  void initState() {
    super.initState();
    _applicantDetailsFuture = _apiService.getApplicantDetails(
      widget.applicantId,
      widget.token,
    );
  }

  Future<void> _approve() async {
    try {
      final result = await _apiService.approveApplication(
        widget.applicantId,
        widget.token,
      );
      if (mounted) {
        if (result.containsKey('message')) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Application Approved!')),
          );
          Navigator.pop(context, true); // Return true to indicate success
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed to approve application: ${result['error'] ?? 'Unknown error'}',
              ),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
      }
    }
  }

  Future<void> _reject() async {
    try {
      final result = await _apiService.rejectApplication(
        widget.applicantId,
        widget.token,
      );
      if (mounted) {
        if (result.containsKey('message')) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Application Rejected!')),
          );
          Navigator.pop(context, true); // Return true to indicate success
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed to reject application: ${result['error'] ?? 'Unknown error'}',
              ),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Applicant Details')),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _applicantDetailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData ||
              snapshot.data!.isEmpty ||
              snapshot.data!.containsKey('error')) {
            final error = snapshot.hasError
                ? snapshot.error.toString()
                : snapshot.data!['error'];
            return Center(
              child: Text('Could not load applicant details: $error'),
            );
          }

          final applicant = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            '${ApiService.baseUrl}${applicant['photo']}',
                          ),
                          onBackgroundImageError: (exception, stackTrace) {
                            developer.log(
                              "Error loading applicant photo",
                              error: exception,
                              stackTrace: stackTrace,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Could not load applicant's photo.",
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Name: ${applicant['first_name'] ?? ''} ${applicant['last_name'] ?? ''}"
                            .trim(),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(height: 20, thickness: 1),
                      _buildDetailRow('Email', applicant['email']),
                      _buildDetailRow(
                        'Date of Birth',
                        applicant['date_of_birth'],
                      ),
                      _buildDetailRow('Address', applicant['address']),
                      _buildDetailRow('Phone', applicant['phone_number']),
                      _buildDetailRow('Stream', applicant['stream']),
                      _buildDetailRow('Field', applicant['field']),
                      _buildDetailRow('Caste', applicant['caste']),
                      const Divider(height: 20, thickness: 1),
                      const Text(
                        'Documents',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildDocumentLink(
                        context,
                        'Marksheet',
                        applicant['marksheet'],
                      ),
                      _buildDocumentLink(
                        context,
                        'ID Proof',
                        applicant['identity_proof'],
                      ),
                      if (applicant['income_certificate'] != null)
                        _buildDocumentLink(
                          context,
                          'Income Certificate',
                          applicant['income_certificate'],
                        ),
                      if (applicant['caste_certificate'] != null)
                        _buildDocumentLink(
                          context,
                          'Caste Certificate',
                          applicant['caste_certificate'],
                        ),
                      if (applicant['ncl_certificate'] != null)
                        _buildDocumentLink(
                          context,
                          'NCL Certificate',
                          applicant['ncl_certificate'],
                        ),
                      const SizedBox(height: 30),
                      if (applicant['status'] == 'Pending')
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _approve,
                              icon: const Icon(Icons.check),
                              label: const Text('Approve'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                            ),
                            ElevatedButton.icon(
                              onPressed: _reject,
                              icon: const Icon(Icons.close),
                              label: const Text('Reject'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        )
                      else
                        Center(
                          child: Text(
                            'Status: ${applicant['status']}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: applicant['status'] == 'Approved'
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value ?? 'N/A'),
          ],
        ),
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _buildDocumentLink(
    BuildContext context,
    String title,
    String? urlPath,
  ) {
    if (urlPath == null || urlPath.isEmpty) {
      return ListTile(
        leading: const Icon(Icons.error_outline, color: Colors.red),
        title: Text('$title: Not available'),
      );
    }
    final fullUrl = ApiService.baseUrl + urlPath;

    return ListTile(
      leading: const Icon(Icons.file_present),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
      ),
      onTap: () async {
        final uri = Uri.parse(fullUrl);
        try {
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          } else {
            developer.log('Could not launch $fullUrl');
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Could not launch $fullUrl')),
              );
            }
          }
        } catch (e, s) {
          developer.log('Error launching URL', error: e, stackTrace: s);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'An error occurred while trying to launch the URL.',
                ),
              ),
            );
          }
        }
      },
    );
  }
}
