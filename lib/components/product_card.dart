import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/screens/product_card_details.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    this.productId,
    this.imagecover,
    this.rating,
    this.price,
    this.description,
  });
  final int? productId;
  final String? imagecover; // رابط الصورة
  final String? description; // اسم المنتج
  final double? price; // السعر
  final double? rating; // التقييم

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductCardDetails(
              productId: productId!,
            ),
          ),
        );
      },
      child: Container(
        width: 160, // عرض البطاقة
        padding: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.white, // لون الخلفية
          borderRadius: BorderRadius.circular(12), // الزوايا المستديرة
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1), // الظل
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          //mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // صورة المنتج
            Container(
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[300], // خلفية رمادية للصورة
                borderRadius: BorderRadius.circular(8),
              ),
              child: imagecover != null && imagecover!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: baseURL + imagecover!,
                      fit: BoxFit.fill,
                      placeholder: (context, url) => CircularProgressIndicator(
                        color: colorblue,
                      ),
                      errorWidget: (context, url, error) => Icon(
                        Icons.broken_image,
                        color: Colors.grey,
                      ),
                    )
                  : Icon(
                      Icons.camera_alt, // أيقونة الكاميرا
                      color: Colors.grey,
                      size: 40,
                    ),
            ),
            SizedHeight(sized: 0.01), // مسافة بين الصورة والنص
            // التقييم
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.yellow[700], size: 16),
                SizedBox(width: 4),
                Text(
                  rating != null ? '(${rating!.toStringAsFixed(1)})' : '(0.0)',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedHeight(sized: 0.01),
            // النص

            Text(
              description ?? 'no description',
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.normal,
                  color: Colors.black),
            ),

            SizedHeight(sized: 0.01),
            // السعر
            Text(
              price != null ? '${price!.toStringAsFixed(2)} \$' : 'not price',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
