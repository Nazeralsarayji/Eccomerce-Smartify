class AllProduct {
  final int product_id;
  String? imagecover;
  String? description; // ✅ تصحيح الخطأ الإملائي
  double? price;
  double? rating;
  String? category;
  int? category_id; // ✅ التأكد من تخزين category_id

  AllProduct({
    required this.product_id,
    this.imagecover,
    this.description, // ✅ تصحيح الاسم
    this.price,
    this.rating,
    this.category,
    this.category_id, // ✅ التأكد من تخزينه في الكائن
  });

  // تحويل JSON إلى كائن
  factory AllProduct.fromJson(Map<String, dynamic> json) {
    return AllProduct(
      product_id: json['product_id'] is int
          ? json['product_id']
          : throw ArgumentError('Product ID is null or invalid'),
      imagecover: json['imagecover'] ?? '', // ✅ تجنب null
      description: json['description'] ?? '', // ✅ تصحيح الاسم
      price: json['price'] is String
          ? double.tryParse(json['price']) ?? 0.0
          : json['price']?.toDouble() ?? 0.0,
      rating: json['rating'] is String
          ? double.tryParse(json['rating']) ?? 0.0
          : json['rating']?.toDouble() ?? 0.0,
      category: json['category'] ?? '',
      category_id: json['category_id'], // ✅ التأكد من جلب category_id
    );
  }

  // تحويل الكائن إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'product_id': product_id,
      'imagecover': imagecover,
      'description': description, // ✅ تصحيح الاسم
      'price': price,
      'rating': rating,
      'category': category,
      'category_id': category_id, // ✅ التأكد من إرساله عند التحويل
    };
  }
}
