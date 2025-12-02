import 'package:flutter/material.dart';
import 'package:story_view/controller/story_controller.dart';
import 'package:story_view/widgets/story_view.dart';

class StoreyScreen extends StatelessWidget {
  StoreyScreen({super.key});
  final StoryController storyController = StoryController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StoryView(
        storyItems: [
          StoryItem.pageImage(
            url:
                'assets/image/WhatsApp Image 2024-10-22 at 16.19.09_d86c2fdd.jpg',
            controller: storyController,
          ),
          StoryItem.pageImage(
            url: 'assets/image/mdi_heart2.png',
            controller: storyController,
          ),
        ],
        controller: storyController,
        onComplete: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
