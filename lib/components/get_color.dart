import 'dart:ui';

import 'package:flutter/material.dart';

Color getColor(int index) {
  switch (index) {
    case 0:
      return const Color.fromARGB(255, 193, 38, 27);
    case 1:
      return const Color.fromARGB(255, 8, 97, 11);
    case 2:
      return const Color.fromARGB(255, 15, 70, 114);
    case 3:
      return Colors.black;

    default:
      return Colors.grey;
  }
}
