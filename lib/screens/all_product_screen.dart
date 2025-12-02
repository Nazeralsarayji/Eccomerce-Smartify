import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/components/arrowforward.dart';
import 'package:smartify/components/product_card.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/all_product_cubit.dart';
import 'package:smartify/cubit/all_product_state.dart';
import 'package:smartify/screens/home_screen.dart';
import 'package:smartify/screens/product_card_details.dart';

class AllProductScreen extends StatelessWidget {
  const AllProductScreen({super.key, required this.categoryName});
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AllProductCubit()..fetchProducts(),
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
                ArrowForward(screen: HomeScreen()),
                Spacer(),
                Text(
                  categoryName,
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
                Spacer(),
              ],
            ),
          ),
        ),
        body: BlocBuilder<AllProductCubit, AllProductState>(
          builder: (context, state) {
            if (state is AllProductLoading) {
              return Center(child: CircularProgressIndicator(color: colorblue));
            } else if (state is AllProductError) {
              return Center(child: Text(state.message));
            } else if (state is AllProductLoaded) {
              final cubit = context.read<AllProductCubit>();

              return Column(
                children: [
                  // ✅ شريط الفئات
                  Container(
                    padding: EdgeInsets.all(8.0),
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cubit.categories.length,
                      itemBuilder: (context, index) {
                        bool isSelected = state.selectedIndex == index;
                        return GestureDetector(
                          onTap: () {
                            cubit.filterProducts(
                                cubit.categories[index]["name"]!, index);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            padding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? colorblue : colorSerch,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: Text(
                                cubit.categories[index]["name"]!,
                                style: TextStyle(
                                  fontSize: 14,
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // ✅ عرض المنتجات
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: state.filteredProducts.isEmpty
                          ? Center(child: Text('No products found'))
                          : SingleChildScrollView(
                              child: Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: state.filteredProducts.map((product) {
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ProductCardDetails(
                                            productId: product.product_id,
                                          ),
                                        ),
                                      );
                                    },
                                    child: ProductCard(
                                      productId: product.product_id,
                                      imagecover: product.imagecover,
                                      description: product.description,
                                      price: product.price,
                                      rating: product.rating,
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                    ),
                  ),
                ],
              );
            }
            return Container();
          },
        ),
      ),
    );
  }
}
