import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/model/all_product.dart';

Future<ApiResponse> getAllProduct() async {
  ApiResponse apiResponse = ApiResponse();

  try {
    final url = Uri.parse(allProductURl);
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      List<AllProduct> products =
          jsonData.map((data) => AllProduct.fromJson(data)).toList();

      apiResponse.data = products;
    } else {
      apiResponse.error = 'Error: ${response.statusCode}';
    }
  } catch (e) {
    apiResponse.error = 'An error occurred: $e';
  }

  return apiResponse;
}

Future<ApiResponse> getAllProductByStore(String storeId) async {
  try {
    final response =
        await http.get(Uri.parse('$allProductURl?store_id=$storeId'));

    if (response.statusCode == 200) {
      List<AllProduct> products = (jsonDecode(response.body) as List)
          .map((item) => AllProduct.fromJson(item))
          .toList();
      return ApiResponse(data: products);
    } else {
      return ApiResponse(error: jsonDecode(response.body)['message']);
    }
  } catch (e) {
    return ApiResponse(error: 'An error occurred: $e');
  }
}
