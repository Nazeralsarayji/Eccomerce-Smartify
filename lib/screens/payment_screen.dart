import 'package:flutter/material.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/services/bay_services.dart';

class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(" NowPayments"))),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorblue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () {
            PaymentService.createPayment(10.0, "USD", "BTC");
          },
          child: Text(
            "pay now",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
