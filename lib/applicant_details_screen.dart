import 'package:flutter/material.dart';
import 'package:myapp/models/applicant.dart';
import 'package:url_launcher/url_launcher.dart';

class ApplicantDetailsScreen extends StatefulWidget {
  final Applicant applicant;
  final String token;

  const ApplicantDetailsScreen({
    super.key,
    required this.applicant,
    required this.token,
  });

  @override
  State<ApplicantDetailsScreen> createState() => _ApplicantDetailsScreenState();
}

class _ApplicantDetailsScreenState extends State<ApplicantDetailsScreen> {
  late Applicant _applicant;

  @override
  void initState() {
    super.initState();
    _applicant = widget.applicant;
  }

  void _updateStatus(String newStatus) {
    setState(() {
      _applicant.status = newStatus;
    });
    Navigator.pop(context, {'id': _applicant.id, 'status': newStatus});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Application has been $newStatus')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_applicant.fullName)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24),
            _buildSectionCard('Personal Information', [
              _buildDetailRow(Icons.email_outlined, 'Email', _applicant.email),
              _buildDetailRow(Icons.cake_outlined, 'Date of Birth', '1998-05-21'), // Placeholder
              _buildDetailRow(Icons.phone_outlined, 'Phone', '+1 555-123-4567'), // Placeholder
              _buildDetailRow(Icons.home_outlined, 'Address', '123 University Ave, College Town'), // Placeholder
            ]),
            const SizedBox(height: 24),
            _buildSectionCard('Academic Information', [
              _buildDetailRow(Icons.school_outlined, 'Stream', 'Science'), // Placeholder
              _buildDetailRow(Icons.science_outlined, 'Field', 'Computer Science'), // Placeholder
              _buildDetailRow(Icons.group_outlined, 'Caste', 'General'), // Placeholder
            ]),
            const SizedBox(height: 24),
            _buildSectionCard('Submitted Documents', [
              _buildDocumentLink(context, 'Marksheet', 'document_url_placeholder'),
              _buildDocumentLink(context, 'ID Proof', 'document_url_placeholder'),
              _buildDocumentLink(context, 'Income Certificate', 'document_url_placeholder'),
            ]),
            const SizedBox(height: 32),
            if (_applicant.status == 'Pending') _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(_applicant.avatarUrl),
          ),
          const SizedBox(height: 16),
          Text(
            _applicant.fullName,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Chip(
            label: Text(_applicant.status, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            backgroundColor: _getStatusColor(_applicant.status),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(height: 20, thickness: 1),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor, size: 20),
          const SizedBox(width: 16),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value ?? 'N/A', textAlign: TextAlign.end)),
        ],
      ),
    );
  }

  Widget _buildDocumentLink(BuildContext context, String title, String? urlPath) {
    return ListTile(
      leading: const Icon(Icons.file_present_rounded, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(decoration: TextDecoration.underline, color: Colors.blue)),
      onTap: () async {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Simulating opening document: $title')),
        );
        // In a real app, you would use url_launcher to open the document
        // final uri = Uri.parse(urlPath!];
        // if (await canLaunchUrl(uri)) { await launchUrl(uri); }
      },
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton.icon(
          onPressed: () => _updateStatus('Approved'),
          icon: const Icon(Icons.check_circle_outline),
          label: const Text('Approve'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => _updateStatus('Rejected'),
          icon: const Icon(Icons.cancel_outlined),
          label: const Text('Reject'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return Colors.green.shade400;
      case 'rejected':
        return Colors.red.shade400;
      case 'pending':
        return Colors.orange.shade400;
      default:
        return Colors.grey.shade400;
    }
  }
}
