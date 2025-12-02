import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smartify/constants.dart';
import 'package:http/http.dart' as http;
import 'package:smartify/model/all_product.dart';

Future<Map<String, dynamic>?> predictProduct(
    XFile photo, BuildContext context) async {
  try {
    final uri = Uri.parse(aiURL);
    var request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('image', photo.path));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    final response = await request.send();
    Navigator.pop(context); // إغلاق مؤشر التحميل

    if (response.statusCode == 200) {
      final responseData = await response.stream.bytesToString();
      final data = jsonDecode(responseData);

      print("✅ Response Data: $data");

      // ✅ التأكد من أن البيانات تحتوي على المنتجات
      List<dynamic> products = data['products'] ?? [];

      if (products.isNotEmpty) {
        // ✅ أخذ أول منتج كـ "منتج رئيسي"
        var mainProductData = products[0]; // استخدام أول منتج في المصفوفة
        AllProduct? mainProduct = AllProduct.fromJson(mainProductData);

        // ✅ استخراج المنتجات المشابهة
        List<AllProduct> similarProducts = products.map((product) {
          return AllProduct.fromJson(product);
        }).toList();

        return {
          'main_product': mainProduct,
          'similar_products': similarProducts,
        };
      } else {
        print("❌ No products found");
        return null;
      }
    } else {
      print("❌ API Error: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("❌ Exception: $e");
    return null;
  }
}
