import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/cubit/cart_state.dart';
import 'package:smartify/model/get_product.dart';

import 'package:smartify/services/add_to_card_services.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState(cartItems: []));
  Future<void> addToCart(
      int productId, String name, double price, int quantity) async {
    emit(CartState(
        cartItems: state.cartItems, isLoading: true)); // 🕐 حالة التحميل

    List<CartItem> updatedCart = List.from(state.cartItems);
    final existingItemIndex =
        updatedCart.indexWhere((item) => item.productId == productId);

    if (existingItemIndex != -1) {
      updatedCart[existingItemIndex] = updatedCart[existingItemIndex].copyWith(
        quantity: updatedCart[existingItemIndex].quantity + 1,
      );
    } else {
      updatedCart.add(CartItem(
        productId: productId,
        name: name,
        price: price,
        quantity: quantity,
      ));
    }

    // 🔥 استدعاء API لإضافة المنتج إلى السلة
    final response = await addProductToCart(productId, quantity);
    if (response.error == null) {
      print('✅ Product successfully added to API');
    } else {
      print('❌ Error adding product: ${response.error}');
    }

    emit(CartState(cartItems: updatedCart, isLoading: false)); // ✅ تحديث الحالة
  }

  void removeFromCart(int productId) {
    final updatedCart = List<CartItem>.from(state.cartItems);
    final index = updatedCart.indexWhere((item) => item.productId == productId);

    if (index != -1) {
      if (updatedCart[index].quantity > 1) {
        updatedCart[index] = updatedCart[index].copyWith(
          quantity: updatedCart[index].quantity - 1,
        );
      } else {
        updatedCart.removeAt(index);
      }
    }

    emit(CartState(cartItems: updatedCart));
  }

  void updateQuantity(int productId, int quantity) {
    final updatedCart = List<CartItem>.from(state.cartItems);
    final index = updatedCart.indexWhere((item) => item.productId == productId);

    if (index != -1) {
      if (quantity > 0) {
        updatedCart[index] = updatedCart[index].copyWith(quantity: quantity);
      } else {
        updatedCart.removeAt(index);
      }
    }

    emit(CartState(cartItems: updatedCart));
  }
}
