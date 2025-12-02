class AddProductSallerModel {
  final String productName;
  final String description;
  final String category;
  final String color;
  final String size;
  final int quantity;
  final double price;
  final String coverImage;
  final List<String> additionalImages;

  AddProductSallerModel({
    required this.productName,
    required this.description,
    required this.category,
    required this.color,
    required this.size,
    required this.quantity,
    required this.price,
    required this.coverImage,
    required this.additionalImages,
  });

  Map<String, dynamic> toMap() {
    return {
      'productName': productName,
      'description': description,
      'category': category,
      'color': color,
      'size': size,
      'quantity': quantity,
      'price': price,
      'coverImage': coverImage,
      'additionalImages': additionalImages,
    };
  }

  factory AddProductSallerModel.fromMap(Map<String, dynamic> map) {
    return AddProductSallerModel(
      productName: map['name'],
      description: map['description'],
      category: map['category'],
      color: map['color'],
      size: map['size'],
      quantity: map['quantity'],
      price: map['price'].toDouble(),
      coverImage: map['coverImage'],
      additionalImages: List<String>.from(map['additionalImages']),
    );
  }
}
