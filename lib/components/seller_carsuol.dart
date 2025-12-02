import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class SellerCarousel extends StatelessWidget {
  final List<String> sellerImages;

  const SellerCarousel({super.key, required this.sellerImages});

  @override
  Widget build(BuildContext context) {
    if (sellerImages.isEmpty) {
      return Center(child: Text('No images available'));
    }

    return CarouselSlider(
      items: sellerImages.map((imageUrl) {
        return GestureDetector(
          onTap: () {
            // عند الضغط على الصورة، يمكن فتح صفحة المتجر
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.0),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: 140,
        aspectRatio: 16 / 9,
        viewportFraction: 0.8,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
      ),
    );
  }
}
