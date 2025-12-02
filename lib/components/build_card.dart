import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';

Widget buildCard(
    {required String svgAssetName,
    required String title,
    required String subtitle,
    required String subtitle1}) {
  return Column(
    children: [
      Container(
        width: 112,
        height: 110,
        decoration: BoxDecoration(
          color: colorblue,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(9.0),
              child: Align(
                  alignment: Alignment.topLeft,
                  child: SvgPicture.asset(svgAssetName)),
            ),
            SizedHeight(sized: 0.04),
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                subtitle1,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
            SizedHeight(sized: 0.00),
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                subtitle,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
      SizedHeight(sized: 0.01),
      Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ],
  );
}
