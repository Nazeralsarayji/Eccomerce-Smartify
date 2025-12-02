import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/product_card_details_state.dart';
import 'package:smartify/services/get_product_services.dart';

class ProductCardDetailsCubit extends Cubit<ProductCardDetailsState> {
  ProductCardDetailsCubit() : super(ProductCardDetailsInitial());

  Future<void> fetchProduct(int productId) async {
    emit(ProductCardDetailsLoading());
    try {
      final product = await getProducts(productId);
      emit(ProductCardDetailsLoaded(
        product: product,
        selectedImage: baseURL + product.images[0].imageUrl,
        isSpecificationsSelected: true,
      ));
    } catch (e) {
      emit(ProductCardDetailsError('Failed to load product details: $e'));
    }
  }

  void selectImage(String imageUrl) {
    if (state is ProductCardDetailsLoaded) {
      final currentState = state as ProductCardDetailsLoaded;
      emit(currentState.copyWith(
        selectedImage: imageUrl,
        isSpecificationsSelected: currentState.isSpecificationsSelected,
      ));
    }
  }

  void toggleTab(bool isSpecificationsSelected) {
    if (state is ProductCardDetailsLoaded) {
      final currentState = state as ProductCardDetailsLoaded;
      emit(currentState.copyWith(
        isSpecificationsSelected: isSpecificationsSelected,
      ));
    }
  }
}
