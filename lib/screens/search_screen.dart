import 'package:flutter/material.dart';
import 'package:smartify/components/arrowforward.dart';
import 'package:smartify/components/search_text_field.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/components/suggestions_for_you.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/screens/home_screen.dart';

// ignore: must_be_immutable
class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              ArrowForward(screen: HomeScreen()),
              Spacer(),
              Text(
                'Search Product ',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SearchTextField(
              searchController: searchController,
              hint: 'Search laptops pets products resturants...',
              iconSearch: Icon(Icons.photo_camera),
            ),
          ),
          SizedHeight(sized: 0.02),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Previous Search',
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: 123,
              height: 30,
              decoration: BoxDecoration(
                color: colorContainer2,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  SizedWidth(sized: 0.02),
                  Text('Gaming Laptop'),
                  Icon(
                    Icons.close,
                    size: 15,
                  ),
                ],
              ),
            ),
          ),
          SizedHeight(sized: 0.02),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Popular Tags',
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Row(
            children: [
              SuggestionsForYou(
                hint: 'Wired',
                colorConst: colorContainer2,
              ),
              SizedWidth(sized: 0.02),
              SuggestionsForYou(
                hint: 'Gaming',
                colorConst: colorContainer2,
              ),
              SizedWidth(sized: 0.02),
              SuggestionsForYou(
                hint: 'Wireless',
                colorConst: colorContainer2,
              ),
              SizedWidth(sized: 0.02),
              SuggestionsForYou(
                hint: 'Philips',
                colorConst: colorContainer2,
              ),
              SizedWidth(sized: 0.02),
              SuggestionsForYou(
                hint: 'Keyboard',
                colorConst: colorContainer2,
              ),
            ],
          )
        ],
      ),
    );
  }
}
