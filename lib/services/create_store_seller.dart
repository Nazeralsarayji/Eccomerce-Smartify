import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:smartify/model/api_response.dart';
import 'package:smartify/model/create_store_saller.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/services/user_services.dart';

Future<ApiResponse> createStoreSallerServices(CreateStoreSaller store) async {
  ApiResponse apiResponse = ApiResponse();
  final url = Uri.parse(createStrorURL);

  try {
    String? token = await getToken(); // استرجاع التوكن من التخزين المحلي
    print("🔑 Token: $token");
    print("📦 Store Data: ${jsonEncode(store.toJson())}");
    if (token == null || token.isEmpty) {
      apiResponse.error = "Unauthorized: No token found";
      return apiResponse;
    }

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // إضافة التوكن في الهيدر
      },
      body: jsonEncode(store.toJson()), // تحويل بيانات المتجر إلى JSON
    );

    final jsonData = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      apiResponse.data = jsonData;
    } else {
      apiResponse.error = jsonData['message'] ?? 'Store creation failed';
    }
  } catch (e) {
    apiResponse.error = 'An error occurred: $e';
  }

  return apiResponse;
}
