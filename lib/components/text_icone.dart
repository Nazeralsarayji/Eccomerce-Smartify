import 'package:flutter/material.dart';
import 'package:smartify/constants.dart';

class TextIcone extends StatelessWidget {
  const TextIcone({
    super.key,
    required this.icon,
    required this.label,
  });

  final Icon icon;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        right: 10,
        top: 2,
        left: 15,
      ),
      child: Row(
        children: [
          icon,
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: colorText1,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
