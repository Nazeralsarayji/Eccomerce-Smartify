import 'package:flutter/material.dart';

class RememberMe extends StatefulWidget {
  const RememberMe({
    super.key,
  });

  @override
  State<RememberMe> createState() => _RememberMeState();
}

class _RememberMeState extends State<RememberMe> {
  bool isChecked = false; // حالة لمعرفة إذا كان "Remember Me" مفعلاً أم لا
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22,
      child: Checkbox(
        value: isChecked,
        onChanged: (bool? value) {
          setState(() {
            isChecked = value ?? false;
          });
        },
        activeColor: Colors.green,
        shape: const CircleBorder(),
      ),
    );
  }
}
