import 'package:flutter/material.dart';
import 'package:smartify/constants.dart';

Padding rowName(String name1, String name2) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${name1}',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        GestureDetector(
          // onTap: ()
          // {
          //   Navigator.push(context, MaterialPageRoute(builder: (context)=>))
          // },
          child: Text(
            '${name2}',
            style: TextStyle(
              fontSize: 16,
              // fontWeight: FontWeight.bold,
              color: colorblue,
            ),
          ),
        ),
      ],
    ),
  );
}
