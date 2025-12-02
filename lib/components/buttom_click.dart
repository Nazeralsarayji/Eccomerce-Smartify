import 'package:flutter/material.dart';

class ButtomClick extends StatelessWidget {
  ButtomClick({
    super.key,
    required this.label,
    required this.hight,
    required this.width,
    required this.color,
    this.onTap, // أضفنا هذه الوظيفة الاختيارية
  });

  final String label;
  final double hight;
  final double width;
  final Color color;
  final VoidCallback? onTap; // تعريف الـ onTap كوظيفة اختيارية

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // تنفيذ الوظيفة عند الضغط
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: hight,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: color,
          ),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
