class Applicant {
  final String id;
  String firstName;
  String lastName;
  String email;
  String status; // Pending, Approved, Rejected
  final String avatarUrl;

  Applicant({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.status,
    required this.avatarUrl,
  });

  String get fullName => '$firstName $lastName';
}
