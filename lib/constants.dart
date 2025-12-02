import 'package:flutter/material.dart';

Color colorText1 = Color(0xff313131);
Color colorFormFild = Color(0xffB6B6B6);
Color colorblue = Color(0xff2A60FF);
Color colorText2 = Color(0xffB6B6B6);
Color colorContainer = Color(0xffD9D9D9);
Color colorContainer2 = Color(0xffE9E9E9);
Color colorSerch = Color(0xffF9F8FD);

const baseURL = 'https://4c4d-37-19-199-130.ngrok-free.app';
const registerURL = '$baseURL/api/customers/register';
const allProductURl = '$baseURL/api/admin/all-product';
final getProductURL = '$baseURL/api/admin/viewproduct/';
final addToCardURL = '$baseURL/api/customers/addtocart';
final signUpWithSaller = '$baseURL/api/seller/createseller';
final signInWithSaller = '$baseURL/api/seller/login';
final loginUrl = '$baseURL/api/customers/login';
final createStrorURL = '$baseURL/api/seller/createstore';
final aiURL = '$baseURL/api/customers/serach-by-image';
final getStoreURL = '$baseURL/api/seller/storeinfo';
final makeOrderURL = '$baseURL/api/customers/make-order';
final addProductWithSeller = '$baseURL/api/seller/addproducttostore';
final paymentURL = "$baseURL/api/customers/add-to-wishlsit";
// final String? imageName = 'imagecover'; // اسم الصورة القادم من الـ API
// final String imageUrl =
//     imageName != null ? '$baseURL$imageName' : ''; // تكوين الرابط الكامل

// ----- Errors -----
const serverError = 'Server error';
const unauthorized = 'Unauthorized';
const somethingWentWrong = 'Something went wrong, try again!';

// button

TextButton kTextButton(String label, Function onPressed) {
  return TextButton(
    style: ButtonStyle(
        backgroundColor: WidgetStateColor.resolveWith((states) => Colors.blue),
        padding: WidgetStateProperty.resolveWith(
            (states) => EdgeInsets.symmetric(vertical: 10))),
    onPressed: () => onPressed(),
    child: Text(
      label,
      style: const TextStyle(color: Colors.white),
    ),
  );
}
