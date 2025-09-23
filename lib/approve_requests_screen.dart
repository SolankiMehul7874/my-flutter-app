import 'package:flutter/material.dart';
import 'package:myapp/applicant_details_screen.dart';
import 'package:myapp/models/applicant.dart';

class ApproveRequestsScreen extends StatefulWidget {
  final String token;
  const ApproveRequestsScreen({super.key, required this.token});

  @override
  State<ApproveRequestsScreen> createState() => _ApproveRequestsScreenState();
}

class _ApproveRequestsScreenState extends State<ApproveRequestsScreen> {
  final List<Applicant> _applicants = [
    Applicant(id: '1', firstName: 'Alice', lastName: 'Smith', email: 'alice@example.com', status: 'Pending', avatarUrl: 'https://randomuser.me/api/portraits/women/1.jpg'),
    Applicant(id: '2', firstName: 'Bob', lastName: 'Johnson', email: 'bob@example.com', status: 'Approved', avatarUrl: 'https://randomuser.me/api/portraits/men/2.jpg'),
    Applicant(id: '3', firstName: 'Charlie', lastName: 'Brown', email: 'charlie@example.com', status: 'Rejected', avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg'),
    Applicant(id: '4', firstName: 'Diana', lastName: 'Prince', email: 'diana@example.com', status: 'Pending', avatarUrl: 'https://randomuser.me/api/portraits/women/4.jpg'),
  ];

  List<Applicant> _filteredApplicants = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredApplicants = _applicants;
    _searchController.addListener(_filterApplicants);
  }

  void _filterApplicants() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredApplicants = _applicants.where((applicant) {
        return applicant.fullName.toLowerCase().contains(query) ||
               applicant.email.toLowerCase().contains(query);
      }).toList();
    });
  }

  void _updateApplicantStatus(String applicantId, String newStatus) {
    setState(() {
      final applicant = _applicants.firstWhere((a) => a.id == applicantId);
      applicant.status = newStatus;
      _filterApplicants(); // Refresh the filtered list
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Approve Requests'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pending Applications", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16.0),
            _buildSearchBar(),
            const SizedBox(height: 16.0),
            _filteredApplicants.isEmpty
                ? const Center(child: Padding(padding: EdgeInsets.all(20), child: Text('No applicants found.')))
                : _buildApplicantsList(),
          ],
        ),
      ),
    );
  }

   Widget _buildSearchBar() {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          labelText: 'Search Students',
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
        ),
      ),
    );
  }

  Widget _buildApplicantsList() {
    return ListView.builder(
      shrinkWrap: true, 
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredApplicants.length,
      itemBuilder: (context, index) {
        final applicant = _filteredApplicants[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          elevation: 3.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(applicant.avatarUrl),
              radius: 25,
            ),
            title: Text(applicant.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(applicant.email),
            trailing: Chip(
              label: Text(applicant.status, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              backgroundColor: _getStatusColor(applicant.status),
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
            ),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ApplicantDetailsScreen(
                    applicant: applicant,
                    token: widget.token,
                  ),
                ),
              );

              if (result != null && result is Map) {
                _updateApplicantStatus(result['id'], result['status']);
              }
            },
          ),
        );
      },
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
