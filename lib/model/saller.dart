class SellerModel {
  String? name;
  String? email;
  String? password;
  String? phonenumber;
  SellerModel({
    this.name,
    this.email,
    this.password,
    this.phonenumber,
  });

  SellerModel.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? '';

    email = json['email'] ?? '';
    password = json['password'] ?? '';

    phonenumber = json['phonenumber'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;

    data['email'] = email;
    data['password'] = password;

    data['phonenumber'] = phonenumber;
    return data;
  }
}
