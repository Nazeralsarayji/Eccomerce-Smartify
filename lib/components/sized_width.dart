import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SizedWidth extends StatelessWidget {
  SizedWidth({super.key, required this.sized});

  double sized;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * sized,
    );
  }
}
