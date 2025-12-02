import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ArrowForward extends StatelessWidget {
  ArrowForward({
    super.key,
    required this.screen,
  });

  Widget screen;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Container(
        decoration: BoxDecoration(
          //     color: colorblue,
          borderRadius: BorderRadius.circular(15),
        ),
        //  padding: const EdgeInsets.all(0),
        child: InkWell(
          onTap: () {
            Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => screen),
            );
          },
          child: Center(
            child: const Icon(
              Icons.arrow_back_ios,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
