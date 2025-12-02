import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/home_state.dart';
import 'package:smartify/model/featured_deal.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  TextEditingController searchController = TextEditingController();
  List<Map<String, String>> sellerData = [];
  // إضافة قائمة المحافظات السورية
  List<String> syrianProvinces = [
    "Damascus-Syria",
    "Aleppo-Syria",
    "Homs-Syria",
    "Hama-Syria",
    "Lattakia-Syria",
    "Tartous-Syria",
    "Raqqa-Syria",
    "Deir ez-Zor-Syria",
    "Hasakah-Syria",
    "Daraa-Syria",
    "Sweida-Syria",
    "Quneitra-Syria",
    "Idlib-Syria"
  ];

  String selectedGovernorate = "Damascus-Syria"; // القيمة الافتراضية للموقع

  List<Map<String, String>> categories = [
    {"name": "Accessories", "image": "assets/image/Frame 3.png"},
    {"name": "Clothes", "image": "assets/image/noun-clothes-7105659 1.png"},
    {"name": "Electronic", "image": "assets/image/noun-dog-bone-6623098 1.png"},
    {"name": "Accessories", "image": "assets/image/noun-laptop-1759551 1.png"},
    {
      "name": "Handbags",
      "image": "assets/image/noun-supermarket-7053684 1.png",
    },
  ];

  // تغيير الموقع (المحافظة)
  void changeLocation(String newLocation) {
    selectedGovernorate = newLocation;
    emit(HomeUpdatedGovernorate(selectedGovernorate)); // إرسال الموقع الجديد
  }

  // تحميل العروض المميزة
  void loadFeaturedDeals() {
    emit(HomeLoading());
    try {
      List<FeaturedDeal> deals = featuredDeals; // العروض المميزة (من constants)
      emit(HomeLoaded(
          categories: categories,
          featuredDeals: deals,
          sellerData: sellerData));
    } catch (e) {
      emit(HomeError(message: "Failed to load data"));
    }
  }

  Future<void> getStoreInfo() async {
    emit(HomeLoading());
    try {
      final String url = getStoreURL;
      final response = await http.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        List<Map<String, String>> stores = data.map((store) {
          return {
            'store_id': store['store_id'].toString(),
            'store_image': store['store_image'].toString(),
          };
        }).toList();

        emit(HomeLoaded(
            categories: categories, featuredDeals: [], sellerData: stores));
      } else {
        emit(HomeError(message: jsonDecode(response.body)['message']));
      }
    } catch (e) {
      emit(HomeError(message: 'An error occurred: $e'));
    }
  }
}
