import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smartify/components/arrowforward.dart';
import 'package:smartify/components/change_color_create_account.dart';
import 'package:smartify/components/product_card.dart';
import 'package:smartify/components/search_text_field.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/model/all_product.dart';
import 'package:smartify/services/all_product_services.dart';
import 'package:smartify/screens/home_screen.dart';

class StoreProfileScreen extends StatefulWidget {
  final String storeId;
  final String imagePath;

  const StoreProfileScreen({required this.storeId, required this.imagePath});

  @override
  _StoreProfileScreenState createState() => _StoreProfileScreenState();
}

class _StoreProfileScreenState extends State<StoreProfileScreen> {
  bool isOverviewSelected = true;
  TextEditingController searchController = TextEditingController();
  List<AllProduct> products = [];
  List<AllProduct> filteredProducts = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchProducts();
    searchController.addListener(_onSearchChanged);
  }

  Future<void> fetchProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    ApiResponse response = await getAllProductByStore(widget.storeId);

    if (response.error == null) {
      setState(() {
        products = response.data as List<AllProduct>;
        filteredProducts = products;
        isLoading = false;
      });
    } else {
      setState(() {
        errorMessage = response.error!;
        isLoading = false;
      });
    }
  }

  void _onSearchChanged() {
    setState(() {
      filteredProducts = products
          .where((product) => product.description!
              .toLowerCase()
              .contains(searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            ArrowForward(screen: HomeScreen()),
            Spacer(),
            Text(
              'Store Profile',
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            Spacer(),
          ],
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(child: Text(errorMessage))
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Image.network(
                            widget.imagePath,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            bottom: 10,
                            left: 16,
                            right: 16,
                            child: Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Image.network(
                                    baseURL + widget.imagePath,
                                    width: 40,
                                    height: 40,
                                  ),
                                  SizedWidth(sized: 0.02),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      //          Text(
//                                           'Delux',
//                                           style: TextStyle(
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold),
//                                         ),
//                                         SizedBox(height: 4),
//                                         Row(
//                                           children: [
//                                             Text(
//                                               '0 Reviews',
//                                               style: TextStyle(
//                                                   fontSize: 15,
//                                                   color: colorblue),
//                                             ),
//                                             SizedBox(width: 10),
                                      children: [
                                        Text(
                                          'Delux',
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Text(
                                              '0 Reviews',
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: colorblue),
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              '${products.length} Products',
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: colorblue),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedHeight(sized: 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ChangeClick(
                            onSelect: (isSelected) {
                              setState(() {
                                isOverviewSelected = isSelected;
                              });
                            },
                            name1: 'Overview',
                            name2: 'All Products',
                          ),
                        ],
                      ),
                      SizedHeight(sized: 0.02),
                      if (!isOverviewSelected)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SearchTextField(
                            iconSearch: Icon(Icons.search),
                            hint: 'Search for products...',
                            searchController: searchController,
                          ),
                        ),
                      if (isOverviewSelected)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              'Recommended Products',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = filteredProducts[index];
                            return ProductCard(
                              productId: product.product_id,
                              imagecover: product.imagecover,
                              description: product.description,
                              price: product.price,
                              rating: product.rating,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
