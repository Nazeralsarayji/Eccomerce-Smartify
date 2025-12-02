import 'package:flutter/material.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/screens/storey_screen.dart';

class StoryItemWidget extends StatelessWidget {
  final String title;
  final String imageUrl;

  const StoryItemWidget(this.title, this.imageUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StoreyScreen(),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            width: 70,
            height: 70,
            //   color: colorblue,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40.0),
              image: DecorationImage(
                image: AssetImage(imageUrl),
                // image: AssetImage(
                //     'assets/image/WhatsApp Image 2024-10-22 at 16.19.09_d86c2fdd.jpg'),
                // fit: BoxFit.cover,
                // scale: 2,
              ),
            ),
          ),
          SizedHeight(sized: 0.001),
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
