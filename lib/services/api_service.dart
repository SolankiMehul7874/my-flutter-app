import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:developer' as developer;

class ApiService {
  static const String baseUrl = 'https://d5f9ca3dc0a1.ngrok-free.app';

  Future<Map<String, dynamic>> sendEmailOtp(String email) async {
    final url = Uri.parse('$baseUrl/send-email-otp/');
    developer.log('Sending OTP request to $url for email: $email');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );

      developer.log('OTP Response Status Code: ${response.statusCode}');
      developer.log('OTP Response Body: ${response.body}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        try {
          final errorBody = jsonDecode(response.body);
          return {
            'error':
                errorBody['error'] ??
                'Failed to send OTP. Status code: ${response.statusCode}',
          };
        } catch (e) {
          return {
            'error': 'Failed to send OTP. Status code: ${response.statusCode}',
          };
        }
      }
    } catch (e, s) {
      developer.log('Error sending OTP', error: e, stackTrace: s);
      return {'error': 'An unexpected network error occurred: $e'};
    }
  }

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String dob,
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
    final url = Uri.parse('$baseUrl/api/register/');
    final request = http.MultipartRequest('POST', url);

    request.fields.addAll({
      'first_name': firstName,
      'last_name': lastName,
      'date_of_birth': dob,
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

    try {
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      developer.log(
        'Registration Response Status Code: ${response.statusCode}',
      );
      developer.log('Registration Response Body: $responseBody');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decodedBody = jsonDecode(responseBody);
        return {
          'success': true,
          'message': decodedBody['message'] ?? 'Registration successful',
        };
      } else {
        try {
          final decodedError = jsonDecode(responseBody);
          return {
            'success': false,
            'error':
                decodedError['error'] ?? 'An unknown server error occurred.',
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Server returned an error: ${response.statusCode}',
          };
        }
      }
    } catch (e, s) {
      developer.log(
        'Error during registration submission',
        error: e,
        stackTrace: s,
      );
      return {
        'success': false,
        'error': 'An unexpected network error occurred: $e',
      };
    }
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    final url = Uri.parse('$baseUrl/login/');
    developer.log('Logging in user: $username');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );
      developer.log('Login Response Status Code: ${response.statusCode}');
      developer.log('Login Response Body: ${response.body}');

      final body = jsonDecode(response.body);
      if (response.statusCode == 200 && body.containsKey('token')) {
        return body;
      } else {
        return {
          'error':
              body['error'] ??
              'Login Failed. Status code: ${response.statusCode}',
        };
      }
    } catch (e, s) {
      developer.log('Error during login', error: e, stackTrace: s);
      return {'error': 'An unexpected error occurred: $e'};
    }
  }

  Future<Map<String, dynamic>> facultyLogin(
    String username,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/faculty/login/');
    developer.log('Logging in faculty: $username');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );
      developer.log(
        'Faculty Login Response Status Code: ${response.statusCode}',
      );
      developer.log('Faculty Login Response Body: ${response.body}');

      final body = jsonDecode(response.body);
      if (response.statusCode == 200 && body.containsKey('token')) {
        return body;
      } else {
        return {
          'error':
              body['error'] ??
              'Login Failed. Status code: ${response.statusCode}',
        };
      }
    } catch (e, s) {
      developer.log('Error during faculty login', error: e, stackTrace: s);
      return {'error': 'An unexpected error occurred: $e'};
    }
  }

  Future<Map<String, dynamic>> getApplicationStatus(String token) async {
    final url = Uri.parse('$baseUrl/status/');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'error': 'An unexpected error occurred: $e'};
    }
  }

  Future<List<dynamic>> getApplicants(String token) async {
    final url = Uri.parse('$baseUrl/faculty/dashboard/');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return [
        {'error': 'An unexpected error occurred: $e'},
      ];
    }
  }

  Future<Map<String, dynamic>> getApplicantDetails(
    String applicantId,
    String token,
  ) async {
    final url = Uri.parse('$baseUrl/faculty/applicant/$applicantId/');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'error': 'An unexpected error occurred: $e'};
    }
  }

  Future<Map<String, dynamic>> approveApplication(
    String applicantId,
    String token,
  ) async {
    final url = Uri.parse('$baseUrl/api/applications/$applicantId/approve/');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      developer.log('Approve Response Status Code: ${response.statusCode}');
      developer.log('Approve Response Body: ${response.body}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        try {
          final errorBody = jsonDecode(response.body);
          return {
            'error':
                errorBody['error'] ??
                'Failed to approve application. Status code: ${response.statusCode}',
          };
        } catch (e) {
          return {
            'error':
                'Failed to approve application. Status code: ${response.statusCode}',
          };
        }
      }
    } catch (e) {
      return {'error': 'An unexpected error occurred: $e'};
    }
  }

  Future<Map<String, dynamic>> rejectApplication(
    String applicantId,
    String token,
  ) async {
    final url = Uri.parse('$baseUrl/api/applications/$applicantId/reject/');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      developer.log('Reject Response Status Code: ${response.statusCode}');
      developer.log('Reject Response Body: ${response.body}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        try {
          final errorBody = jsonDecode(response.body);
          return {
            'error':
                errorBody['error'] ??
                'Failed to reject application. Status code: ${response.statusCode}',
          };
        } catch (e) {
          return {
            'error':
                'Failed to reject application. Status code: ${response.statusCode}',
          };
        }
      }
    } catch (e) {
      return {'error': 'An unexpected error occurred: $e'};
    }
  }
}
