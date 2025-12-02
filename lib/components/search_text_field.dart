import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smartify/model/all_product.dart';

import 'package:smartify/screens/search_camera_screen.dart';

import 'package:smartify/services/ai_services.dart';

// ignore: must_be_immutable
class SearchTextField extends StatelessWidget {
  SearchTextField({
    super.key,
    required this.searchController,
    required this.hint,
    required this.iconSearch,
    this.onTap,
  });
  void Function()? onTap;
  final TextEditingController searchController;
  final String hint;
  final Icon iconSearch;
  final ImagePicker picker = ImagePicker();

  // Future<void> openCamera(BuildContext context) async {
  //   final XFile? photo = await picker.pickImage(
  //       source: ImageSource.gallery); // لاختيار صورة من المعرض
  //   if (photo != null) {
  //     String imagePath = photo.path;

  //     // استدعاء `predictProduct`
  //     Map<String, dynamic>? result = await predictProduct(photo, context);

  //     if (result != null) {
  //       AllProduct? detectedProduct = result['main_product'];
  //       List<AllProduct> similarProducts = result['similar_products'];

  //       print(
  //           "📸 Detected Product: $detectedProduct"); // طباعة المنتج لاختبار خروجه من API

  //       if (detectedProduct != null) {
  //         Navigator.push(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) => SearchCameraScreen(
  //               capturedImage: imagePath,
  //               detectedProduct: detectedProduct,
  //               similarProducts: similarProducts,
  //             ),
  //           ),
  //         );
  //       } else {
  //         print("⚠️ No product detected!");
  //       }
  //     }
  //   }
  // }
  Future<void> openCamera(BuildContext context) async {
    final ImagePicker picker = ImagePicker();

    // إظهار مربع حوار لاختيار الكاميرا أو المعرض
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Choose an option'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Take a Picture'),
                onTap: () async {
                  Navigator.pop(dialogContext);

                  await Future.delayed(Duration(milliseconds: 200));

                  final XFile? photo =
                      await picker.pickImage(source: ImageSource.camera);
                  if (photo != null) {
                    await _handleImage(photo, context);
                  } else {
                    print("No image captured");
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text('Choose from Gallery'),
                onTap: () async {
                  Navigator.pop(dialogContext);

                  await Future.delayed(Duration(milliseconds: 200));

                  final XFile? photo =
                      await picker.pickImage(source: ImageSource.gallery);
                  if (photo != null) {
                    await _handleImage(photo, context);
                  } else {
                    print("No image selected");
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleImage(XFile photo, BuildContext context) async {
    try {
      String imagePath = photo.path;

      Map<String, dynamic>? result = await predictProduct(photo, context);

      if (result != null) {
        AllProduct? detectedProduct = result['main_product'];
        List<AllProduct> similarProducts = result['similar_products'];

        print("Detected Product: $detectedProduct");

        if (detectedProduct != null && context.mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchCameraScreen(
                capturedImage: imagePath,
                detectedProduct: detectedProduct,
                similarProducts: similarProducts,
              ),
            ),
          );
        } else {
          print("⚠️ No product detected!");
        }
      }
    } catch (e) {
      print("❌ Error during prediction: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTap: onTap,
      // readOnly: true,
      controller: searchController,
      cursorColor: Colors.grey,
      decoration: InputDecoration(
        hintText: hint,
        labelStyle: TextStyle(
          color: Colors.grey,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Color(0xffEFEFEF),
        prefixIcon: GestureDetector(
          onTap: () => openCamera(context), // استدعاء وظيفة الكاميرا
          child: Padding(
            padding: EdgeInsets.all(9.0),
            child: iconSearch,
          ),
        ),
      ),
    );
  }
}
