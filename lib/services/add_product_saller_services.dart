import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';

import 'package:smartify/model/api_response.dart';

Future<ApiResponse> addProductSallerServices(
  String name,
  String description,
  String category,
  String size,
  int quantity,
  double price,
  File coverImage,
  List<File> additionalImages,
) async {
  try {
    var request = http.MultipartRequest(
        'POST', Uri.parse("https://your-api-endpoint.com/products"));

    request.fields['name'] = name;
    request.fields['description'] = description;
    request.fields['category'] = category;
    request.fields['size'] = size;
    request.fields['quantity'] = quantity.toString();
    request.fields['price'] = price.toString();

    // إضافة صورة الغلاف
    request.files
        .add(await http.MultipartFile.fromPath('cover_image', coverImage.path));

    // إضافة الصور الإضافية
    for (var image in additionalImages) {
      request.files
          .add(await http.MultipartFile.fromPath('images[]', image.path));
    }

    var response = await request.send();
    var responseData = await response.stream.bytesToString();
    var jsonResponse = jsonDecode(responseData);

    if (response.statusCode == 200) {
      return ApiResponse(data: jsonResponse);
    } else {
      return ApiResponse(error: jsonResponse['error'] ?? "An error occurred");
    }
  } catch (e) {
    return ApiResponse(error: "Failed to send product: $e");
  }
}
