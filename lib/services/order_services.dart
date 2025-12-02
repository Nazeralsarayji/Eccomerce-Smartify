import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/model/order.dart';

Future<ApiResponse> makeOrderUser([Order? order]) async {
  ApiResponse apiResponse = ApiResponse();
  final url = Uri.parse(makeOrderURL);

  try {
    if (order != null) {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(order.toJson()),
      );

      final jsonData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        print("Order placed successfully: ${response.body}");
        apiResponse.data = jsonData;
      } else {
        print("Failed to place order: ${response.body}");
        apiResponse.error = jsonData['message'] ?? "Failed to place order";
      }
    } else {
      final response = await http.get(
        url,
        headers: {"Content-Type": "application/json"},
      );

      final jsonData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        print("Orders loaded successfully: ${response.body}");
        apiResponse.data = jsonData;
      } else {
        print("Failed to load orders: ${response.body}");
        apiResponse.error = jsonData['message'] ?? "Failed to load orders";
      }
    }
  } catch (error) {
    print("Error: $error");
    apiResponse.error = "An error occurred: $error";
  }

  return apiResponse;
}
