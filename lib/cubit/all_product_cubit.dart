import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/cubit/all_product_state.dart';
import 'package:smartify/model/all_product.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/services/all_product_services.dart';

class AllProductCubit extends Cubit<AllProductState> {
  AllProductCubit() : super(AllProductInitial());

  List<Map<String, String>> categories = [
    {"name": "All"},
    {"name": "Men Shose"},
    {"name": "Men Clothes"},
    {"name": "Women Shose"},
    {"name": "Women Clothes"},
  ];

  // ✅ جلب المنتجات من API
  Future<void> fetchProducts() async {
    emit(AllProductLoading());

    ApiResponse response = await getAllProduct();

    if (response.data != null && response.data is List<AllProduct>) {
      List<AllProduct> allProducts = response.data as List<AllProduct>;

      emit(AllProductLoaded(
        allProducts: allProducts,
        filteredProducts: allProducts, // في البداية، جميع المنتجات معروضة
        selectedIndex: 0,
      ));
    } else {
      emit(AllProductError(
          message: response.error ?? 'Failed to fetch products'));
    }
  }

  // ✅ تصفية المنتجات حسب الفئة
  void filterProducts(String category, int index) {
    if (state is AllProductLoaded) {
      final currentState = state as AllProductLoaded;
      List<AllProduct> filteredProducts;

      if (category == 'All') {
        filteredProducts = currentState.allProducts;
      } else {
        filteredProducts = currentState.allProducts
            .where((product) => product.category == category)
            .toList();
      }

      emit(currentState.copyWith(
        filteredProducts: filteredProducts,
        selectedIndex: index,
      ));
    }
  }
}
