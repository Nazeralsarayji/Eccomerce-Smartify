import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';
import 'package:smartify/model/add_to_cart.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/services/user_services.dart';

Future<ApiResponse> addProductToCart(int productId, int quantity) async {
  ApiResponse apiResponse = ApiResponse();
  String? token = await getToken();

  if (token == null) {
    apiResponse.error = "No token found! User must be logged in.";
    print(apiResponse.error);
    return apiResponse;
  }

  try {
    final url = Uri.parse(addToCardURL);
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final body = jsonEncode({
      'product_id': productId,
      'quantity': quantity,
    });

    print('Sending data to API: $body');

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      try {
        final jsonData = jsonDecode(response.body);

        // تعديل هنا للتأكد من أن الاستجابة تحتوي على cartItems
        if (jsonData is Map<String, dynamic> &&
            jsonData.containsKey('cartItems')) {
          // استخراج بيانات cartItems
          var cartItems = jsonData['cartItems'];
          apiResponse.data = AddToCartModel.fromJson(cartItems);
          print('Product added successfully: ${apiResponse.data}');
        } else {
          apiResponse.error = 'Invalid response format: ${response.body}';
          print('Invalid response format: ${response.body}');
        }
      } catch (e) {
        apiResponse.error = 'Error decoding response: $e';
        print('Error decoding response: $e');
      }
    } else {
      apiResponse.error = 'Error: ${response.statusCode}, ${response.body}';
      print('Error: ${response.statusCode}, ${response.body}');
    }
  } catch (e) {
    apiResponse.error = 'An error occurred: $e';
    print('An error occurred: $e');
  }

  return apiResponse;
}
