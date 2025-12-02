import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:smartify/constants.dart';
import 'package:smartify/model/api_response.dart';

Future<ApiResponse> registerSallers(
    String name, String email, String password, String phoneNumber) async {
  ApiResponse apiResponse = ApiResponse();
  final url = Uri.parse(signUpWithSaller);

  final body = {
    "name": name,
    "email": email,
    "password": password,
    "phone_number": phoneNumber
  };

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    final jsonData = jsonDecode(response.body);
    if (response.statusCode == 200) {
      print('Registration successful: ${response.body}');
      apiResponse.data = jsonData;
    } else {
      print('Registration failed: ${response.body}');
      apiResponse.error = jsonData['message'] ?? 'Registration failed';
    }
  } catch (e) {
    print('Exception: $e');
    apiResponse.error = 'An error occurred: $e';
  }

  return apiResponse;
}
