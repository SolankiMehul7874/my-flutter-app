import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://09a62f238125.ngrok-free.app/";

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String dateOfBirth,
    required String address,
    required String phoneNumber,
    required String username,
    required String email,
    required String password,
    required String stream,
    required String field,
    required String caste,
    required File marksheet,
    required File identityProof,
    required File photo,
    File? incomeCertificate,
    File? casteCertificate,
    File? nclCertificate,
  }) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('${baseUrl}api/register/'),
    );
    request.fields.addAll({
      'first_name': firstName,
      'last_name': lastName,
      'date_of_birth': dateOfBirth,
      'address': address,
      'phone_number': phoneNumber,
      'username': username,
      'email': email,
      'password': password,
      'stream': stream,
      'field': field,
      'caste': caste,
    });
    request.files.add(
      await http.MultipartFile.fromPath('marksheet', marksheet.path),
    );
    request.files.add(
      await http.MultipartFile.fromPath('identity_proof', identityProof.path),
    );
    request.files.add(await http.MultipartFile.fromPath('photo', photo.path));
    if (incomeCertificate != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'income_certificate',
          incomeCertificate.path,
        ),
      );
    }
    if (casteCertificate != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'caste_certificate',
          casteCertificate.path,
        ),
      );
    }
    if (nclCertificate != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'ncl_certificate',
          nclCertificate.path,
        ),
      );
    }

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      return {'message': 'Registration successful'};
    } else {
      final respStr = await response.stream.bytesToString();
      return {'error': json.decode(respStr)};
    }
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('${baseUrl}login/'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'username': username,
        'password': password,
      }),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return {'error': 'Invalid credentials'};
    }
  }

  Future<Map<String, dynamic>> facultyLogin(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('${baseUrl}faculty/login/'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'username': username,
        'password': password,
      }),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return {'error': 'Invalid credentials'};
    }
  }

  Future<Map<String, dynamic>> sendEmailOtp(String email) async {
    final response = await http.post(
      Uri.parse('${baseUrl}send-email-otp/'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{'email': email}),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return {'error': 'Email not provided.'};
    }
  }

  Future<Map<String, dynamic>> checkApplicationStatus(String token) async {
    final response = await http.get(
      Uri.parse('${baseUrl}status/'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return {'error': 'User not authenticated'};
    }
  }

  Future<List<dynamic>> getApplicants(String token) async {
    final response = await http.get(
      Uri.parse('${baseUrl}faculty/dashboard/'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load applicants');
    }
  }

  Future<Map<String, dynamic>> getApplicantDetails(
    String applicantId,
    String token,
  ) async {
    final response = await http.get(
      Uri.parse('${baseUrl}faculty/applicant/$applicantId/'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load applicant details');
    }
  }

  Future<Map<String, dynamic>> approveApplication(String applicantId) async {
    final response = await http.post(
      Uri.parse('${baseUrl}api/applications/$applicantId/approve/'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to approve application');
    }
  }

  Future<Map<String, dynamic>> rejectApplication(String applicantId) async {
    final response = await http.post(
      Uri.parse('${baseUrl}api/applications/$applicantId/reject/'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to reject application');
    }
  }
}
