import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartify/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentService {
  static String apiUrl = paymentURL; // رابط الـ API

  static Future<void> createPayment(
      double price, String currency, String paymentCurrency) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "price": price,
          "currency": currency,
          "payment_currency": paymentCurrency,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String paymentUrl = data['payment_url'];

        // فتح رابط الدفع في المتصفح
        if (await canLaunch(paymentUrl)) {
          await launch(paymentUrl);
        } else {
          throw "Could not launch payment URL";
        }
      } else {
        print("❌ فشل إنشاء الدفع: ${response.body}");
      }
    } catch (e) {
      print("🚨 خطأ في إنشاء الدفع: $e");
    }
  }
}
