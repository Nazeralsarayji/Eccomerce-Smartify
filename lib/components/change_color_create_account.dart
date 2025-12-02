import 'package:flutter/material.dart';
import 'package:smartify/constants.dart';

// ignore: must_be_immutable
class ChangeClick extends StatefulWidget {
  ChangeClick({
    super.key,
    required this.onSelect,
    required this.name1,
    required this.name2,
  });

  final Function(bool) onSelect; // وظيفة لاستقبال التبديل
  final String name1;
  final String name2;

  @override
  State<ChangeClick> createState() => _ChangeClickState();
}

class _ChangeClickState extends State<ChangeClick> {
  bool isSelected = true; // الحالة الافتراضية

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Sign in
        InkWell(
          onTap: () {
            setState(() {
              isSelected = true; // تغيير الحالة
            });
            widget.onSelect(true); // استدعاء الوظيفة عند التحديد
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.name1,
                style: TextStyle(
                  fontSize: 15,
                  color: isSelected ? colorblue : Colors.black,
                ),
              ),
              if (isSelected)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  height: 2,
                  width: 60,
                  color: colorblue,
                ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        // Sign up
        InkWell(
          onTap: () {
            setState(() {
              isSelected = false; // تغيير الحالة
            });
            widget.onSelect(false); // استدعاء الوظيفة عند التحديد
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.name2,
                style: TextStyle(
                  fontSize: 15,
                  color: !isSelected ? colorblue : Colors.black,
                ),
              ),
              if (!isSelected)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  height: 2,
                  width: 60,
                  color: colorblue,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
