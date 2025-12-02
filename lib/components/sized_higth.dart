import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SizedHeight extends StatelessWidget {
  SizedHeight({super.key, required this.sized});

  double sized;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * sized,
    );
  }
}
