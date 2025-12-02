import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/model/api_response.dart';

Future<void> saveToken(String token) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString("token", token);
}

Future<String?> getToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString("token");
}

Future<void> removeToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.remove("token");
}

Future<ApiResponse> register(String firstname, String lastname, String email,
    String password, String address, String phoneNumber) async {
  ApiResponse apiResponse = ApiResponse();
  final url = Uri.parse(registerURL);

  final body = {
    "first_name": firstname,
    "last_name": lastname,
    "email": email,
    "password": password,
    "address": address,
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
      print('✅ Registration successful: ${response.body}');
      apiResponse.data = jsonData;
    } else {
      print('❌ Registration failed: ${response.body}');
      apiResponse.error = jsonData['message'] ?? 'Registration failed';
    }
  } catch (e) {
    print('❌ Exception: $e');
    apiResponse.error = 'An error occurred: $e';
  }

  return apiResponse;
}

Future<ApiResponse> logIn(String email, String password) async {
  ApiResponse apiResponse = ApiResponse();
  final url = Uri.parse(loginUrl);

  final body = {
    "email": email,
    "password": password,
  };

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    final jsonData = jsonDecode(response.body);

    if (response.statusCode == 200 && jsonData['token'] != null) {
      String token = jsonData['token'];
      await saveToken(token);

      print('✅ Login successful: Token saved.');
      apiResponse.data = jsonData;
    } else {
      print('❌ Login failed: ${response.body}');
      apiResponse.error = jsonData['message'] ?? 'Login failed';
    }
  } catch (e) {
    print('❌ Exception: $e');
    apiResponse.error = 'An error occurred: $e';
  }

  return apiResponse;
}

Future<void> logOut() async {
  await removeToken();
  print('✅ Logged out successfully.');
}

Future<ApiResponse> logInSaller(String email, String password) async {
  ApiResponse apiResponse = ApiResponse();
  final url = Uri.parse(signInWithSaller);

  final body = {
    "email": email,
    "password": password,
  };

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    final jsonData = jsonDecode(response.body);

    if (response.statusCode == 200 && jsonData['token'] != null) {
      String token = jsonData['token'];
      await saveToken(token);

      print('✅ Login successful: Token saved.');
      apiResponse.data = jsonData;
    } else {
      print('Login failed: ${response.body}');
      apiResponse.error = jsonData['message'] ?? 'Login failed';
    }
  } catch (e) {
    print('Exception: $e');
    apiResponse.error = 'An error occurred: $e';
  }

  return apiResponse;
}
