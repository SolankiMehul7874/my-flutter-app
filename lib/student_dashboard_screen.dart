import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/login_screen.dart';
import 'package:myapp/quick_links_screen.dart';
import 'package:myapp/notifications_screen.dart';
import 'package:myapp/syllabus_screen.dart';
import 'package:myapp/view_application_screen.dart';
import 'package:myapp/admit_card_screen.dart';
import 'package:myapp/payment_screen.dart';
import 'package:myapp/support_screen.dart';
import 'package:myapp/exam_form_screen.dart';
import 'package:myapp/my_results_screen.dart';
import 'package:myapp/grade_history_screen.dart';
import 'package:myapp/activity_log_screen.dart';

class StudentDashboardScreen extends StatefulWidget {
  final String token;
  const StudentDashboardScreen({super.key, required this.token});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  String _studentName = 'John Doe';
  String _studentEmail = 'john.doe@example.com';
  String _enrollmentNo = 'ENR123456';
  String _phoneNo = '+1 123-456-7890';
  String _address = '123 Main Street, Anytown, USA';
  File? _profileImage;

  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primaryContainer,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: _buildDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surface.withOpacity(0.95),
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildProfileCard(),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Card(
      elevation: 12.0,
      shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.blue.shade50,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!)
                        : const NetworkImage('https://picsum.photos/200')
                            as ImageProvider,
                  ),
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: const Icon(Icons.camera_alt,
                          color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),
              Text(
                _studentName,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4.0),
              Text(
                _studentEmail,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 24.0),
              Divider(
                color: Colors.grey.shade300,
                thickness: 1,
              ),
              const SizedBox(height: 16.0),
              _buildDetailRow(Icons.badge_outlined, 'Enrollment No.', _enrollmentNo),
              _buildDetailRow(Icons.phone_outlined, 'Phone No.', _phoneNo),
              _buildDetailRow(Icons.location_on_outlined, 'Address', _address),
              const SizedBox(height: 32.0),
              ElevatedButton.icon(
                onPressed: () => _showUpdateProfileSheet(context),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Update Profile'),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
          const SizedBox(width: 20.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 2.0),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Drawer _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 60, 16, 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primaryContainer,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: _profileImage != null
                            ? FileImage(_profileImage!)
                            : const NetworkImage(
                                'https://picsum.photos/200') as ImageProvider,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _studentName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        _studentEmail,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                _buildDrawerItem(Icons.person_outline, 'Profile', () {
                  Navigator.pop(context);
                }),
                _buildDrawerItem(Icons.link, 'Quick Links', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const QuickLinksScreen()));
                }),
                _buildDrawerItem(Icons.notifications, 'Notifications', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationsScreen()));
                }),
                _buildDrawerItem(Icons.book, 'Syllabus', () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SyllabusScreen()));
                }),
                _buildDrawerItem(Icons.assignment, 'View Application', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewApplicationScreen()));
                }),
                _buildDrawerItem(Icons.card_membership, 'Admit Card', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AdmitCardScreen()));
                }),
                 _buildDrawerItem(Icons.payment, 'Payment', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentScreen()));
                }),
                 _buildDrawerItem(Icons.support_agent, 'Support', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportScreen()));
                }),
                _buildDrawerItem(Icons.assignment_turned_in, 'Exam Form', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ExamFormScreen()));
                }),
                _buildDrawerItem(Icons.bar_chart, 'My Results', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const MyResultsScreen()));
                }),
                _buildDrawerItem(Icons.history, 'Grade History', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const GradeHistoryScreen()));
                }),
                 _buildDrawerItem(Icons.timeline, 'Activity Log', () {
                   Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ActivityLogScreen()));
                }),
              ],
            ),
          ),
          const Divider(thickness: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _buildDrawerItem(Icons.logout, 'Logout', () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (Route<dynamic> route) => false,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        onTap: onTap,
        splashColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      ),
    );
  }

  void _showUpdateProfileSheet(BuildContext context) {
    final nameController = TextEditingController(text: _studentName);
    final emailController = TextEditingController(text: _studentEmail);
    final phoneController = TextEditingController(text: _phoneNo);
    final addressController = TextEditingController(text: _address);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Edit Profile',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 24),
                _buildTextField(nameController, 'Full Name', Icons.person),
                const SizedBox(height: 16),
                _buildTextField(emailController, 'Email', Icons.email),
                const SizedBox(height: 16),
                _buildTextField(phoneController, 'Phone Number', Icons.phone),
                const SizedBox(height: 16),
                _buildTextField(addressController, 'Address', Icons.home),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _studentName = nameController.text;
                      _studentEmail = emailController.text;
                      _phoneNo = phoneController.text;
                      _address = addressController.text;
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Profile Updated Successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Save Changes'),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}
