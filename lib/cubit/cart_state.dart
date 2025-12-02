import 'package:equatable/equatable.dart';

class CartItem {
  final int productId;
  final String name;
  final double price;
  final int quantity;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      productId: productId,
      name: name,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartState extends Equatable {
  final List<CartItem> cartItems;
  final bool isLoading;
  final String? error;
  CartState({
    required this.cartItems,
    this.isLoading = false,
    this.error,
  });

  @override
  List<Object?> get props => [cartItems, isLoading, error ?? ''];
}
