import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/cubit/create_store_saller_state.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/model/create_store_saller.dart';
import 'package:smartify/services/create_store_seller.dart';

class StoreCubit extends Cubit<StoreState> {
  StoreCubit() : super(StoreInitialState());

  Future<void> createStore(
      String name, String description, File imageFile) async {
    emit(StoreLoadingState());

    try {
      // تجهيز بيانات المتجر وإرسالها
      CreateStoreSaller store = CreateStoreSaller(
        storeName: name,
        description: description,
        storeImage: imageFile.path, // تأكد من رفع الصورة بالشكل الصحيح
      );

      ApiResponse response = await createStoreSallerServices(store);

      if (response.data != null) {
        emit(StoreSuccessState());
      } else {
        emit(StoreErrorState(response.error ?? "Failed to create store"));
      }
    } catch (e) {
      emit(StoreErrorState("An error occurred: $e"));
    }
  }
}
