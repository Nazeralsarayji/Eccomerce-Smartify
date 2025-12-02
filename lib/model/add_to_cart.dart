class AddToCartModel {
  int? productId;
  int? quantity;

  AddToCartModel({this.productId, this.quantity});

  AddToCartModel.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'] is int ? json['product_id'] : null;
    quantity = json['quantity'] is int ? json['quantity'] : 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'quantity': quantity,
    };
  }

  @override
  String toString() {
    return 'AddToCart(productId: $productId, quantity: $quantity)';
  }
}
