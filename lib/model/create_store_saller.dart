class CreateStoreSaller {
  String storeName;
  String description;
  String storeImage;

  CreateStoreSaller({
    required this.storeName,
    required this.description,
    required this.storeImage,
  });

  Map<String, dynamic> toJson() {
    return {
      "store_name": storeName,
      "description": description,
      "store_image": storeImage,
    };
  }

  factory CreateStoreSaller.fromJson(Map<String, dynamic> json) {
    return CreateStoreSaller(
      storeName: json["store_name"],
      description: json["description"],
      storeImage: json["store_image"],
    );
  }
}
