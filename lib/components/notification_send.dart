import 'package:flutter/material.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/constants.dart';

class Notification_send extends StatelessWidget {
  const Notification_send({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: colorSerch, // لون الخلفية (يمكنك تغييره حسب الصورة)
            borderRadius: BorderRadius.circular(14.0), // الزوايا الدائرية
          ),
          child: Row(
            children: [
              Icon(Icons.camera_alt),
              SizedWidth(sized: 0.02),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Delivery is free', // النص العلوي
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    '2024/1/12', // النص السفلي (التاريخ)
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
