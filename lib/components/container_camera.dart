import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/model/get_product.dart';

// ignore: must_be_immutable
class Container_Camera extends StatelessWidget {
  Container_Camera({
    super.key,
    required this.heigth,
    required this.width,
    required this.images, // إضافة خاصية جديدة للرابط
  });

  double heigth;
  double width;
  ImageData images; // إضافة خاصية لإرسال رابط الصورة

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          width: width,
          height: heigth,
          decoration: BoxDecoration(
            color: colorContainer,
            borderRadius: BorderRadius.circular(5),
          ),
          child: CachedNetworkImage(
            // هنا تأكد من أن 'imageUrl' هي الخاصية الصحيحة داخل كائن ImageData
            imageUrl:
                baseURL + images.imageUrl, // تعديل هنا للوصول إلى رابط الصورة
            fit: BoxFit.cover,
            placeholder: (context, url) => CircularProgressIndicator(
              color: colorblue,
            ),
            errorWidget: (context, url, error) => Icon(
              Icons.broken_image,
              color: Colors.grey,
              size: 40,
            ),
          )),
    );
  }
}
