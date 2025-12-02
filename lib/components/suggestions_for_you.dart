// ignore: must_be_immutable
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SuggestionsForYou extends StatelessWidget {
  SuggestionsForYou({super.key, required this.hint, required this.colorConst});

  String hint;
  Color colorConst;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
      margin: const EdgeInsets.all(2.0),
      // height: 30,
      // width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35.0), color: colorConst,

        // border: Border.all(width: 2.0, color: colorContainer2),
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '${hint}',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
