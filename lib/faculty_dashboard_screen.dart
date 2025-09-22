import 'package:flutter/material.dart';
import 'package:myapp/applicant_details_screen.dart';
import 'package:myapp/login_screen.dart';
import 'package:myapp/models/applicant.dart';

class FacultyDashboardScreen extends StatefulWidget {
  final String token;
  const FacultyDashboardScreen({super.key, required this.token});

  @override
  State<FacultyDashboardScreen> createState() => _FacultyDashboardScreenState();
}

class _FacultyDashboardScreenState extends State<FacultyDashboardScreen> {
  // --- Placeholder Data ---
  final List<Applicant> _applicants = [
    Applicant(id: '1', firstName: 'Alice', lastName: 'Smith', email: 'alice@example.com', status: 'Pending', avatarUrl: 'https://randomuser.me/api/portraits/women/1.jpg'),
    Applicant(id: '2', firstName: 'Bob', lastName: 'Johnson', email: 'bob@example.com', status: 'Approved', avatarUrl: 'https://randomuser.me/api/portraits/men/2.jpg'),
    Applicant(id: '3', firstName: 'Charlie', lastName: 'Brown', email: 'charlie@example.com', status: 'Rejected', avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg'),
    Applicant(id: '4', firstName: 'Diana', lastName: 'Prince', email: 'diana@example.com', status: 'Pending', avatarUrl: 'https://randomuser.me/api/portraits/women/4.jpg'),
  ];

  List<Applicant> _filteredApplicants = [];
  final TextEditingController _searchController = TextEditingController();

  // Faculty profile data
  String _facultyName = 'Dr. Evelyn Reed';
  String _facultyEmail = 'e.reed@university.edu';
  final String _profileImageUrl = 'https://randomuser.me/api/portraits/women/10.jpg';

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
        title: const Text('Faculty Dashboard'),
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
      drawer: _buildDrawer(),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: _filteredApplicants.isEmpty
                ? const Center(child: Text('No applicants found.'))
                : _buildApplicantsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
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
      ),
    );
  }

  Widget _buildApplicantsList() {
    return ListView.builder(
      itemCount: _filteredApplicants.length,
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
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

  Drawer _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(_facultyName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            accountEmail: Text(_facultyEmail),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(_profileImageUrl),
              radius: 35,
            ),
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
            otherAccountsPictures: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () => _showEditProfileDialog(context),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(Icons.dashboard_outlined, 'Dashboard', () {
                   Navigator.pop(context);
                }),
                 _buildDrawerItem(Icons.person_search_outlined, 'Student Search', () {
                   // Already on the main screen, but can be a placeholder
                }),
                 _buildDrawerItem(Icons.history_edu_outlined, 'Registration History', () {}),
              ],
            ),
          ),
          const Divider(),
          _buildDrawerItem(Icons.logout, 'Logout', () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
              (Route<dynamic> route) => false,
            );
          }),
          const SizedBox(height: 10)
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: onTap,
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    final nameController = TextEditingController(text: _facultyName);
    final emailController = TextEditingController(text: _facultyEmail);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _facultyName = nameController.text;
                  _facultyEmail = emailController.text;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile Updated!'), backgroundColor: Colors.green),
                );
              },
              child: const Text('Save'),
            ),
          ],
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
