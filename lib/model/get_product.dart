import 'dart:convert';

class GetProductDetails {
  final int id;
  final String name;
  final double rating;
  final double price;

  GetProductDetails({
    required this.id,
    required this.name,
    required this.rating,
    required this.price,
  });

  factory GetProductDetails.fromJson(Map<String, dynamic> json) {
    return GetProductDetails(
      id: json['product_id'] ?? 0,
      name: json['name'] ?? 'Unknown Product', // default value
      rating: json['rating'] ?? 0, // default value for rating
      price: (json['price'] is double)
          ? json['price']
          : (json['price'] is int
              ? json['price'].toDouble()
              : 0.0), // handle different price formats
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rating': rating,
      'price': price,
    };
  }
}

class Item {
  final String color;
  final String size;

  Item({required this.color, required this.size});

  factory Item.fromJson(Map<String, dynamic> json) {
    // Providing default values if the key is missing
    return Item(
      color: json['color'] ?? 'Unknown Color', // default value
      size: json['size'] ?? 'Unknown Size', // default value
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'color': color,
      'size': size,
    };
  }
}

class ImageData {
  final String imageUrl;

  ImageData({required this.imageUrl});

  factory ImageData.fromJson(Map<String, dynamic> json) {
    return ImageData(
        imageUrl:
            json['image_url'] ?? ''); // Default to empty string if no image URL
  }

  Map<String, dynamic> toJson() {
    return {
      'image_url': imageUrl,
    };
  }
}

class DataModel {
  final GetProductDetails product;
  final Item items;
  final List<ImageData> images;

  DataModel({required this.product, required this.items, required this.images});

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      product: GetProductDetails.fromJson(json['product']),
      items: Item.fromJson(json['items']),
      images:
          (json['images'] as List).map((e) => ImageData.fromJson(e)).toList() ??
              [], // If images list is missing, set it as an empty list
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'items': items.toJson(),
      'images': images.map((e) => e.toJson()).toList(),
    };
  }
}

void main() {
  String jsonData =
      '{"product": {"name": "test", "rating": 5, "price": 30}, "items": {"color": "Red", "size": "M"}, "images": [{"image_url": "/uploads/1735405114345-61I2w8sKHDL._AC_SY695_.jpg"}, {"image_url": "/uploads/1735405114345-download (1).jpg"}, {"image_url": "/uploads/1735405114348-download (3).jpg"}]}';

  try {
    Map<String, dynamic> decodedData = jsonDecode(jsonData);
    DataModel dataModel = DataModel.fromJson(decodedData);

    print(dataModel.product.name); // test
    print(dataModel.images[0]
        .imageUrl); // /uploads/1735405114345-61I2w8sKHDL._AC_SY695_.jpg
    print(dataModel.items.color); // Red
    print(dataModel.items.size); // M
  } catch (e) {
    print('Error decoding JSON: $e');
  }
}
