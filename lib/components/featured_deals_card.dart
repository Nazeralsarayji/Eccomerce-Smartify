import 'package:flutter/material.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/model/featured_deal.dart';

class FeaturedDealCard extends StatelessWidget {
  final FeaturedDeal deal;

  const FeaturedDealCard({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: colorSerch,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius.horizontal(left: Radius.circular(15)),
                child: Image.asset(
                  'assets/image/—Pngtree—physical ultra-thin laptop_4452380 1.png',
                  width: 100, // تحديد عرض الصورة
                  height: 120, // تحديد ارتفاع الصورة
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedHeight(sized: 0.07),
                    Text(
                      deal.title,
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      children: List.generate(
                        5,
                        (starIndex) => Icon(
                          Icons.star,
                          color: starIndex < deal.rating
                              ? Colors.amber
                              : Colors.grey.shade300,
                          size: 16,
                        ),
                      ),
                    ),
                    SizedHeight(sized: 0.02),
                    Text(
                      deal.price,
                      style: TextStyle(fontSize: 14, color: colorblue),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Icon(
              Icons.favorite,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
