import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smartify/cubit/add_product_saller_state.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/services/add_product_saller_services.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit() : super(AddProductInitial());

  File? coverImage;
  List<File> additionalImages = [];

  /// اختيار صورة الغلاف
  Future<void> pickCoverImage() async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        coverImage = File(pickedFile.path);
        emit(AddProductImagePicked(coverImage!, additionalImages));
      }
    } catch (e) {
      emit(AddProductError("Error picking cover image: $e"));
    }
  }

  /// اختيار صور إضافية
  Future<void> pickMultipleImages() async {
    try {
      final pickedFiles = await ImagePicker().pickMultiImage();
      if (pickedFiles.isNotEmpty) {
        for (var file in pickedFiles) {
          File imageFile = File(file.path);
          if (!additionalImages.contains(imageFile)) {
            additionalImages.add(imageFile);
          }
        }
        emit(AddProductImagePicked(coverImage!, additionalImages));
      }
    } catch (e) {
      emit(AddProductError("Error picking images: $e"));
    }
  }

  /// إرسال المنتج إلى API
  Future<void> submitProduct({
    required String name,
    required String description,
    required String category,
    required String size,
    required int quantity,
    required double price,
  }) async {
    if (_validateInputs(name, description, category, size, quantity, price)) {
      emit(AddProductLoading());

      try {
        ApiResponse apiResponse = await addProductSallerServices(
          name,
          description,
          category,
          size,
          quantity,
          price,
          coverImage!,
          additionalImages,
        );

        if (apiResponse.error != null) {
          emit(AddProductError(apiResponse.error!));
        } else {
          emit(AddProductSuccess());
        }
      } catch (e) {
        emit(AddProductError("Failed to add product: $e"));
      }
    }
  }

  /// التحقق من صحة المدخلات
  bool _validateInputs(String name, String description, String category,
      String size, int quantity, double price) {
    if (name.isEmpty ||
        description.isEmpty ||
        category.isEmpty ||
        size.isEmpty ||
        quantity <= 0 ||
        price <= 0 ||
        coverImage == null ||
        additionalImages.isEmpty) {
      emit(AddProductError("Please fill all fields and select images"));
      return false;
    }
    return true;
  }
}
