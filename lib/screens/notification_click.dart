import 'package:flutter/material.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';

class NotificationClick extends StatelessWidget {
  const NotificationClick({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/image/Rectangle 38 (1).png'),
          SizedHeight(sized: 0.02),
          Container(
            width: 388,
            height: 228,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.camera_alt,
              size: 100,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Delivery is free!',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: colorblue),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Discount code for our distinguished customers. You order and we deliver. Use the code mt.',
              style: TextStyle(fontSize: 16, color: Colors.grey[400]),
            ),
          ),
        ],
      ),
    );
  }
}
