import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';

import 'package:smartify/model/get_product.dart';

Future<DataModel> getProducts(int productId) async {
  try {
    final Uri url = Uri.parse('$baseURL/api/admin/viewproduct/$productId');
    Map<String, String> headers = {'Content-Type': 'application/json'};

    final response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = jsonDecode(response.body);

      if (jsonData.isNotEmpty &&
          jsonData.containsKey('product') &&
          jsonData.containsKey('items') &&
          jsonData.containsKey('images')) {
        return DataModel.fromJson(jsonData);
      } else {
        throw Exception('Invalid data format from API');
      }
    } else {
      throw Exception(
          'Server Error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  } catch (e) {
    throw Exception('An error occurred: $e');
  }
}
