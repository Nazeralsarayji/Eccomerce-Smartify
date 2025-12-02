import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:smartify/components/arrowforward.dart';
import 'package:smartify/components/change_color_create_account.dart';
import 'package:smartify/components/container_camera.dart';

import 'package:smartify/components/product_card.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/constants.dart';

import 'package:smartify/cubit/cart_cubi.dart';
import 'package:smartify/cubit/product_card_details_cubit.dart';
import 'package:smartify/cubit/product_card_details_state.dart';
import 'package:smartify/model/add_to_cart.dart';
import 'package:smartify/model/all_product.dart';

import 'package:smartify/model/get_product.dart';

import 'package:smartify/screens/main_screen.dart';

// ignore: must_be_immutable
class ProductCardDetails extends StatelessWidget {
  ProductCardDetails(
      {super.key, required this.productId, this.similarProducts});
  final int productId;
  bool isSpecifictionsSelected = true;
  late Future<DataModel> productData;
  String? selectedImage;
  AddToCartModel addToCart = AddToCartModel();
  final List<AllProduct>? similarProducts;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCardDetailsCubit()..fetchProduct(productId),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                ArrowForward(screen: MainScreen()),
                Spacer(),
                Text(
                  'Product Details',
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
        body: BlocBuilder<ProductCardDetailsCubit, ProductCardDetailsState>(
            builder: (context, state) {
          if (state is ProductCardDetailsLoading) {
            return Center(
                child: CircularProgressIndicator(
              color: colorblue,
            ));
          } else if (state is ProductCardDetailsError) {
            return Center(child: Text(state.message));
          } else if (state is ProductCardDetailsLoaded) {
            final product = state.product;
            //        final customerId = context.read<AuthCubit>().state.customerId;

            return SingleChildScrollView(
              child: Column(
                children: [
                  // Product main image
                  CachedNetworkImage(
                    imageUrl: state.selectedImage,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => CircularProgressIndicator(
                      color: colorblue,
                    ),
                    errorWidget: (context, url, error) =>
                        Icon(Icons.broken_image, color: Colors.grey, size: 40),
                  ),
                  SizedBox(
                    height: 65,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: product.images.length,
                      itemBuilder: (context, index) {
                        String imageUrl =
                            baseURL + product.images[index].imageUrl;
                        return GestureDetector(
                          onTap: () => context
                              .read<ProductCardDetailsCubit>()
                              .selectImage(imageUrl),
                          child: Container_Camera(
                            heigth: 50,
                            width: 61,
                            images: product.images[index],
                          ),
                        );
                      },
                    ),
                  ),
                  // Product name and rating
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        ...List.generate(
                          5,
                          (starIndex) => Icon(
                            Icons.star,
                            color: starIndex < product.product.rating
                                ? Colors.amber
                                : Colors.grey.shade300,
                            size: 25,
                          ),
                        ),
                        SizedWidth(sized: 0.02),
                        Text(
                          '(${product.product.rating})',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        SizedWidth(sized: 0.2),
                        Expanded(
                          child: Text(
                            product.product.name,
                            style: TextStyle(fontSize: 15, color: Colors.black),
                            //maxLines: 3,
                            //  overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Price
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        SvgPicture.asset('assets/icons/solar_share-linear.svg'),
                        SizedWidth(sized: 0.02),
                        SvgPicture.asset('assets/icons/Group 31.svg'),
                        SizedWidth(sized: 0.02),
                        SvgPicture.asset('assets/icons/Vector.svg'),
                        SizedWidth(sized: 0.58),
                        Expanded(
                          child: Text(
                            '${product.product.price}\$',
                            style: TextStyle(fontSize: 16, color: colorblue),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Available Colors
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Text(
                          'Available Colors :',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedWidth(sized: 0.02),
                        ...List.generate(
                          1,
                          (index) => Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(int.parse(product.items.color
                                    .replaceFirst('#', '0xFF'))),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedHeight(sized: 0.02),
                  // Specification or Reviews
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ChangeClick(
                        onSelect: (isSelected) {
                          context
                              .read<ProductCardDetailsCubit>()
                              .toggleTab(isSelected);
                        },
                        name1: 'Specifictions',
                        name2: 'Reviews',
                      ),
                    ],
                  ),
                  SizedHeight(sized: 0.02),
                  if (!state.isSpecificationsSelected)
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              'More From The Shop',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                        if (similarProducts != null &&
                            similarProducts!.isNotEmpty) ...[
                          Text("Similar Products",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.65,
                            ),
                            itemCount: similarProducts!.length,
                            itemBuilder: (context, index) {
                              var product = similarProducts![index];
                              return ProductCard(
                                productId: product.product_id,
                                imagecover: product.imagecover,
                                description: product.description,
                                price: product.price,
                                rating: product.rating,
                              );
                            },
                          ),
                        ] else
                          Center(
                            child: Text("No similar products found",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.grey)),
                          ),
                      ],
                    ),
                  if (state.isSpecificationsSelected)
                    Column(
                      children: [
                        Container(
                          width: 320,
                          height: 200,
                          decoration: BoxDecoration(
                            color: colorSerch,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              SizedHeight(sized: 0.02),
                              Text(
                                'Customer Reviews',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedHeight(sized: 0.02),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ...List.generate(
                                    5,
                                    (starIndex) => Icon(
                                      Icons.star,
                                      color: starIndex < 5
                                          ? Colors.amber
                                          : Colors.grey.shade300,
                                      size: 20,
                                    ),
                                  ),
                                  Text(
                                    product.product.rating.toString(),
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                              Text(
                                'Total Reviews 100',
                                style: TextStyle(
                                  color: Color(0xffcccccc),
                                  fontSize: 15,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.shopping_cart,
                                    color: colorblue,
                                    size: 40,
                                  ),
                                  SizedWidth(sized: 0.02),
                                  GestureDetector(
                                    onTap: () {
                                      context.read<CartCubit>().addToCart(
                                            product.product.id,
                                            product.product.name,
                                            product.product.price,
                                            addToCart.quantity ?? 0,
                                            // customerId,
                                          );
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content:
                                                Text('Product added to cart!')),
                                      );
                                    },
                                    child: Container(
                                      width: 270,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: colorblue,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                              'assets/icons/Vector (1).svg'),
                                          SizedWidth(sized: 0.02),
                                          Text(
                                            'Add To Card',
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          }
          return SizedBox();
        }),
      ),
    );
  }
}
