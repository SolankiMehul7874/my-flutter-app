import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:myapp/services/api_service.dart';
import 'package:myapp/login_screen.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

enum UserRole { student, faculty }

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  UserRole _selectedRole = UserRole.student;

  // Common fields
  final _fullNameController = TextEditingController();
  final _dobController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _mobileController = TextEditingController();
  final _usernameController = TextEditingController();

  // Student fields
  final _addressController = TextEditingController();
  String? _selectedCaste;
  String? _selectedDegree;
  String? _selectedBranch;
  File? _marksheetFile;
  File? _idProofFile;
  File? _photoFile;
  File? _casteCertificateFile;
  File? _incomeCertificateFile;
  File? _nclCertificateFile;

  // Faculty fields
  final _employeeIdController = TextEditingController();
  final _departmentController = TextEditingController();
  final _designationController = TextEditingController();
  final _subjectSpecializationController = TextEditingController();
  final _universityController = TextEditingController();
  final _yearOfPassingController = TextEditingController();
  final _experienceController = TextEditingController();
  final _publicationsController = TextEditingController();
  File? _appointmentLetterFile;
  File? _highestQualificationCertificateFile;

  final _emailOtpController = TextEditingController();

  bool _isLoading = false;
  bool _isEmailOtpSent = false;

  final ImagePicker _picker = ImagePicker();
  final ApiService _apiService = ApiService();

  Future<void> _pickImage(Function(File) onFilePicked) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        onFilePicked(File(image.path));
      });
    }
  }

  void _pickFile(Function(File) onFilePicked) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (result != null) {
      setState(() {
        onFilePicked(File(result.files.single.path!));
      });
    }
  }

  void _sendEmailOtp() async {
    if (_emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email address.')),
      );
      return;
    }
    setState(() {
      _isLoading = true;
    });
    final result = await _apiService.sendEmailOtp(_emailController.text);
    setState(() {
      _isLoading = false;
    });

    if (result.containsKey('message')) {
      setState(() {
        _isEmailOtpSent = true;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('OTP sent to your email!')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to send OTP: ${result['error']}')),
        );
      }
    }
  }

  void _submitRegistration() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedRole == UserRole.student) {
        _submitStudentRegistration();
      } else {
        _submitFacultyRegistration();
      }
    }
  }

  void _submitStudentRegistration() async {
    if (_marksheetFile == null || _idProofFile == null || _photoFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload all required documents.'),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final result = await _apiService.register(
      firstName: _fullNameController.text.split(' ')[0],
      lastName: _fullNameController.text.split(' ').length > 1
          ? _fullNameController.text.split(' ')[1]
          : "",
      dob: _dobController.text,
      address: _addressController.text,
      phoneNumber: _mobileController.text,
      username: _usernameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      stream: _selectedDegree ?? "",
      field: _selectedBranch ?? "",
      caste: _selectedCaste ?? "",
      marksheet: _marksheetFile!,
      identityProof: _idProofFile!,
      photo: _photoFile!,
      incomeCertificate: _incomeCertificateFile,
      casteCertificate: _casteCertificateFile,
      nclCertificate: _nclCertificateFile,
    );

    setState(() {
      _isLoading = false;
    });

    if (result['success'] == true) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration successful! Please login.'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration failed: ${result['error']}')),
        );
      }
    }
  }

  void _submitFacultyRegistration() async {
    if (_idProofFile == null ||
        _appointmentLetterFile == null ||
        _highestQualificationCertificateFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload all required documents.'),
        ),
      );
      return;
    }
    setState(() {
      _isLoading = true;
    });

    // TODO: Implement faculty registration API call in ApiService
    // For now, we'll just simulate a successful registration
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              'Faculty registration submitted for admin approval. You will be notified upon activation.'),
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _emailOtpController.dispose();
    _employeeIdController.dispose();
    _departmentController.dispose();
    _designationController.dispose();
    _subjectSpecializationController.dispose();
    _universityController.dispose();
    _yearOfPassingController.dispose();
    _experienceController.dispose();
    _publicationsController.dispose();
    _usernameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Theme.of(context).colorScheme.primary.withOpacity(0.2),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              elevation: 8.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Create Your Account',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        'Fill out the form to get started',
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24.0),
                      SegmentedButton<UserRole>(
                        segments: const <ButtonSegment<UserRole>>[
                          ButtonSegment<UserRole>(
                              value: UserRole.student,
                              label: Text('Student'),
                              icon: Icon(Icons.school)),
                          ButtonSegment<UserRole>(
                              value: UserRole.faculty,
                              label: Text('Faculty'),
                              icon: Icon(Icons.person)),
                        ],
                        selected: <UserRole>{_selectedRole},
                        onSelectionChanged: (Set<UserRole> newSelection) {
                          setState(() {
                            _selectedRole = newSelection.first;
                          });
                        },
                      ),
                      const SizedBox(height: 24.0),
                      ..._buildCommonFields(),
                      if (_selectedRole == UserRole.student)
                        ..._buildStudentFields()
                      else
                        ..._buildFacultyFields(),
                      const SizedBox(height: 24.0),
                      _isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton(
                              onPressed: _submitRegistration,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    Theme.of(context).colorScheme.primary,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              child: const Text('Submit Application'),
                            ),
                      const SizedBox(height: 16.0),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation1, animation2) =>
                                      const LoginScreen(),
                              transitionDuration: Duration.zero,
                            ),
                          );
                        },
                        child: const Text('Already have an account? Login'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCommonFields() {
    return [
      TextFormField(
        controller: _fullNameController,
        decoration: const InputDecoration(
          labelText: 'Full Name',
        ),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your full name' : null,
      ),
      TextFormField(
        controller: _usernameController,
        decoration: const InputDecoration(
          labelText: 'Username',
        ),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your username' : null,
      ),
      TextFormField(
        controller: _dobController,
        decoration: const InputDecoration(
          labelText: 'Date of Birth (YYYY-MM-DD)',
        ),
        onTap: () async {
          FocusScope.of(context).requestFocus(FocusNode());
          DateTime? picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          );
          if (picked != null) {
            _dobController.text =
                "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
          }
        },
        validator: (value) =>
            value!.isEmpty ? 'Please enter your date of birth' : null,
      ),
      TextFormField(
        controller: _emailController,
        decoration: const InputDecoration(labelText: 'Email'),
        validator: (value) => value!.isEmpty ? 'Please enter your email' : null,
      ),
      if (!_isEmailOtpSent)
        ElevatedButton(
          onPressed: _sendEmailOtp,
          child: const Text('Send Email OTP'),
        ),
      if (_isEmailOtpSent)
        TextFormField(
          controller: _emailOtpController,
          decoration: const InputDecoration(
            labelText: 'Email OTP',
          ),
          validator: (value) =>
              value!.isEmpty ? 'Please enter the email OTP' : null,
        ),
      IntlPhoneField(
        controller: _mobileController,
        decoration: const InputDecoration(
          labelText: 'Mobile Number',
          border: OutlineInputBorder(borderSide: BorderSide()),
        ),
        initialCountryCode: 'IN',
        validator: (phoneNumber) {
          if (phoneNumber == null || phoneNumber.number.isEmpty) {
            return 'Please enter your mobile number';
          }
          return null;
        },
      ),
      TextFormField(
        controller: _passwordController,
        decoration: const InputDecoration(
          labelText: 'Password',
        ),
        obscureText: true,
        validator: (value) =>
            value!.isEmpty ? 'Please create a password' : null,
      ),
    ];
  }

  List<Widget> _buildStudentFields() {
    return [
      TextFormField(
        controller: _addressController,
        decoration: const InputDecoration(labelText: 'Address'),
        validator: (value) => value!.isEmpty ? 'Please enter your address' : null,
      ),
      DropdownButtonFormField<String>(
        initialValue: _selectedCaste,
        decoration: const InputDecoration(
          labelText: 'Caste Category',
        ),
        items: ['General', 'SEBC', 'ST', 'SC'].map((
          String value,
        ) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            _selectedCaste = newValue;
          });
        },
        validator: (value) => value == null ? 'Please select your caste' : null,
      ),
      if (['SEBC', 'ST', 'SC'].contains(_selectedCaste)) ...[
        ElevatedButton.icon(
          onPressed: () => _pickFile(
            (file) => _incomeCertificateFile = file,
          ),
          icon: const Icon(Icons.upload_file),
          label: Text(
            _incomeCertificateFile?.path.split('/').last ??
                'Upload Income Certificate',
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => _pickFile((file) => _casteCertificateFile = file),
          icon: const Icon(Icons.upload_file),
          label: Text(
            _casteCertificateFile?.path.split('/').last ??
                'Upload Caste Certificate',
          ),
        ),
      ],
      if (_selectedCaste == 'SEBC')
        ElevatedButton.icon(
          onPressed: () => _pickFile((file) => _nclCertificateFile = file),
          icon: const Icon(Icons.upload_file),
          label: Text(
            _nclCertificateFile?.path.split('/').last ??
                'Upload NCL Certificate',
          ),
        ),
      ElevatedButton.icon(
        onPressed: () => _pickFile((file) => _marksheetFile = file),
        icon: const Icon(Icons.upload_file),
        label: Text(
          _marksheetFile?.path.split('/').last ?? 'Upload Marksheet (Required)',
        ),
      ),
      ElevatedButton.icon(
        onPressed: () => _pickFile((file) => _idProofFile = file),
        icon: const Icon(Icons.upload_file),
        label: Text(
          _idProofFile?.path.split('/').last ?? 'Upload ID Proof (Required)',
        ),
      ),
      ElevatedButton.icon(
        onPressed: () => _pickImage((file) => _photoFile = file),
        icon: const Icon(Icons.upload_file),
        label: Text(
          _photoFile?.path.split('/').last ?? 'Upload Photo (Required)',
        ),
      ),
      DropdownButtonFormField<String>(
        initialValue: _selectedDegree,
        decoration: const InputDecoration(
          labelText: 'Select Degree',
        ),
        items: const [
          'Bachelor of Engineering',
          'Medical',
          'Pharmacy',
          'Diploma',
          'BCA',
          'Management',
        ].map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            _selectedDegree = newValue;
            _selectedBranch = null;
          });
        },
        validator: (value) => value == null ? 'Please select a degree' : null,
      ),
      if (_selectedDegree != null)
        DropdownButtonFormField<String>(
          isExpanded: true,
          initialValue: _selectedBranch,
          decoration: const InputDecoration(
            labelText: 'Select Branch',
          ),
          items: (_getBranchesForDegree(_selectedDegree!)).map((
            String value,
          ) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedBranch = newValue;
            });
          },
          validator: (value) => value == null ? 'Please select a branch' : null,
        ),
    ];
  }

  List<Widget> _buildFacultyFields() {
    return [
      TextFormField(
        controller: _employeeIdController,
        decoration: const InputDecoration(labelText: 'Faculty/Employee ID'),
        validator: (value) => value!.isEmpty ? 'Please enter your ID' : null,
      ),
      TextFormField(
        controller: _departmentController,
        decoration: const InputDecoration(labelText: 'Department'),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your department' : null,
      ),
      TextFormField(
        controller: _designationController,
        decoration: const InputDecoration(labelText: 'Designation'),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your designation' : null,
      ),
      TextFormField(
        controller: _subjectSpecializationController,
        decoration: const InputDecoration(labelText: 'Subject Specialization'),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your specialization' : null,
      ),
      TextFormField(
        controller: _universityController,
        decoration: const InputDecoration(labelText: 'University'),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your university' : null,
      ),
      TextFormField(
        controller: _yearOfPassingController,
        decoration: const InputDecoration(labelText: 'Year of Passing'),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your year of passing' : null,
      ),
      TextFormField(
        controller: _experienceController,
        decoration:
            const InputDecoration(labelText: 'Teaching/Industry Experience'),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your experience' : null,
      ),
      TextFormField(
        controller: _publicationsController,
        decoration:
            const InputDecoration(labelText: 'Research/Publications (Optional)'),
      ),
      ElevatedButton.icon(
        onPressed: () => _pickFile((file) => _idProofFile = file),
        icon: const Icon(Icons.upload_file),
        label: Text(
          _idProofFile?.path.split('/').last ?? 'Upload ID Proof (Required)',
        ),
      ),
      ElevatedButton.icon(
        onPressed: () => _pickFile((file) => _appointmentLetterFile = file),
        icon: const Icon(Icons.upload_file),
        label: Text(
          _appointmentLetterFile?.path.split('/').last ??
              'Upload Appointment/Offer Letter (Required)',
        ),
      ),
      ElevatedButton.icon(
        onPressed: () =>
            _pickFile((file) => _highestQualificationCertificateFile = file),
        icon: const Icon(Icons.upload_file),
        label: Text(
          _highestQualificationCertificateFile?.path.split('/').last ??
              'Upload Highest Qualification Certificate (Required)',
        ),
      ),
    ];
  }

  List<String> _getBranchesForDegree(String degree) {
    final Map<String, List<String>> branches = {
      'Bachelor of Engineering': [
        "Computer Science and Engineering (CSE)",
        "Information Technology (IT)",
        "Electronics and Communication Engineering (ECE)",
        "Electrical Engineering (EE)",
        "Mechanical Engineering (ME)",
        "Civil Engineering (CE)",
        "Chemical Engineering (ChE)",
        "Automobile Engineering",
        "Instrumentation and Control Engineering",
        "Production Engineering",
      ],
      'Medical': [
        "MBBS (Bachelor of Medicine, Bachelor of Surgery)",
        "BDS (Bachelor of Dental Surgery)",
        "BAMS (Ayurveda)",
        "BHMS (Homeopathy)",
        "BUMS (Unani Medicine)",
        "BNYS (Naturopathy and Yogic Sciences)",
        "BPT (Physiotherapy)",
        "B.Sc Nursing",
        "B.Sc Radiology",
        "B.Sc Medical Laboratory Technology (MLT)",
        "B.Sc Anesthesia Technology",
        "B.Sc Optometry",
        "B.Sc Cardiac Care Technology",
        "B.Sc Dialysis Technology",
        "B.Sc Operation Theatre Technology",
        "Bachelor of Occupational Therapy",
      ],
      'Pharmacy': [
        "B.Pharm (Bachelor of Pharmacy)",
        "M.Pharm (Master of Pharmacy)",
        "Pharm.D (Doctor of Pharmacy)",
        "D.Pharm (Diploma in Pharmacy)",
        "Pharmaceutical Chemistry",
        "Pharmacology",
        "Pharmaceutics",
        "Pharmaceutical Biotechnology",
        "Pharmaceutical Analysis",
      ],
      'Diploma': [
        "Diploma in Computer Engineering",
        "Diploma in Information Technology",
        "Diploma in Electrical Engineering",
        "Diploma in Electronics & Communication",
        "Diploma in Mechanical Engineering",
        "Diploma in Civil Engineering",
        "Diploma in Chemical Engineering",
        "Diploma in Automobile Engineering",
        "Diploma in Biomedical Engineering",
        "Diploma in Architecture",
        "Diploma in Textile Technology",
      ],
      'BCA': [
        "BCA in Artificial Intelligence",
        "BCA in Data Science",
        "BCA in Cyber Security",
        "BCA in Cloud Computing",
        "BCA in Web Development",
        "BCA in Mobile App Development",
        "BCA in Internet of Things (IoT)",
        "BCA in Software Development",
        "BCA in Game Development",
        "BCA in Information Security",
        "BCA in Blockchain Technology",
      ],
      'Management': [
        "BBA (Bachelor of Business Administration)",
        "MBA (Master of Business Administration)",
        "BMS (Bachelor of Management Studies)",
        "BBM (Bachelor of Business Management)",
        "PGDM (Post Graduate Diploma in Management)",
        "Human Resource Management (HRM)",
        "Finance Management",
        "Marketing Management",
        "Operations Management",
        "International Business",
        "Supply Chain Management",
        "Hospital and Healthcare Management",
      ],
    };
    return branches[degree] ?? [];
  }
}
