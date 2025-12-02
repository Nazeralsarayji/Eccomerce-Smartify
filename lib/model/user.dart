class UserModel {
  String? firstname;
  String? lastname;
  String? email;
  String? password;
  String? address;
  String? phonenumber;

  UserModel({
    this.firstname,
    this.lastname,
    this.email,
    this.password,
    this.address,
    this.phonenumber,
  });

  // Function to convert JSON data to User model
  UserModel.fromJson(Map<String, dynamic> json) {
    firstname = json['firstname'] ?? '';
    lastname = json['lastname'] ?? '';
    email = json['email'] ?? '';
    password = json['password'] ?? '';
    address = json['address'] ?? '';
    phonenumber = json['phonenumber'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstname'] = firstname;
    data['lastname'] = lastname;
    data['email'] = email;
    data['password'] = password; // تم تصحيح التهجئة هنا
    data['address'] = address;
    data['phonenumber'] = phonenumber;
    return data;
  }
}
