class Applicant {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  String status;
  final String avatarUrl;
  final String enrollmentNo; // Added enrollment number

  Applicant({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.status,
    required this.avatarUrl,
    this.enrollmentNo = 'N/A', // Default value
  });

  String get fullName => '$firstName $lastName';
}
