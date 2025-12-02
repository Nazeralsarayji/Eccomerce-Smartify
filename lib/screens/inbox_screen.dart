import 'package:flutter/material.dart';

import 'package:smartify/components/search_text_field.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/suggestions_for_you.dart';
import 'package:smartify/constants.dart';

// ignore: must_be_immutable
class InboxScreen extends StatelessWidget {
  InboxScreen({super.key});
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Center(
          child: Text(
            'Inbox',
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SearchTextField(
                searchController: searchController,
                hint: 'Search...',
                iconSearch: Icon(Icons.search)),
            SizedHeight(sized: 0.02),
            Row(
              children: [
                SuggestionsForYou(hint: 'Saller', colorConst: colorblue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
