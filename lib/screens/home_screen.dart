import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:smartify/cubit/home_cubit.dart';
import 'package:smartify/components/featured_deals_card.dart';
import 'package:smartify/components/row_name.dart';
import 'package:smartify/components/search_text_field.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/components/story_item_widget.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/home_state.dart';

import 'package:smartify/screens/all_product_screen.dart';
import 'package:smartify/screens/notifications_screen.dart';
import 'package:smartify/screens/search_screen.dart';
import 'package:smartify/screens/store_profile_screen.dart';

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          HomeCubit()..getStoreInfo(), // تفعيل الـ Cubit وتحميل العروض
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: TextStyle(fontSize: 12, color: colorText2),
                  ),
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      String location = (state is HomeUpdatedGovernorate)
                          ? state.selectedGovernorate
                          : "Damascus-Syria"; // الحالة الافتراضية
                      return GestureDetector(
                        onTap: () {
                          showGovernorateDialog(context);
                        },
                        child: Row(
                          children: [
                            Icon(Icons.location_on, color: colorblue, size: 16),
                            Text(
                              location,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold),
                            ),
                            Icon(Icons.keyboard_arrow_down,
                                color: Colors.blue, size: 16),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
              Spacer(),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  color: Colors.grey[400], // لون الخلفية
                ),
                width: 33,
                height: 33,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    FontAwesomeIcons.solidHeart,
                    size: 18, // تصغير حجم الأيقونة
                  ),
                ),
              ),
              SizedWidth(sized: 0.02),
              SizedWidth(sized: 0.02),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  color: Colors.grey[400], // لون الخلفية
                ),
                width: 33,
                height: 33,
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationsScreen(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.notifications,
                    size: 18, // تصغير حجم الأيقونة
                  ),
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return Center(
                  child: CircularProgressIndicator(
                color: colorblue,
              ));
            } else if (state is HomeError) {
              return Center(child: Text(state.message));
            } else if (state is HomeLoaded) {
              return SingleChildScrollView(
                child: SafeArea(
                  child: Column(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SearchTextField(
                        iconSearch: Icon(Icons.photo_camera),
                        searchController: searchController,
                        hint: 'Search laptops pets products resturants...',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SearchScreen()),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Stores',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Wrap(runSpacing: 10, spacing: 10, children: [
                      SizedBox(
                        height: 120,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            StoryItemWidget('Clothes',
                                'assets/image/360_F_330270431_go3NvZfIWvE0KeY56nGwODQsgB0JsPDP 1.png'),
                            StoryItemWidget('Braceland',
                                'assets/image/attachment_65514994 1.png'),
                            StoryItemWidget('Fashion',
                                'assets/image/65257_4337108_707338_image 1.png'),
                          ],
                        ),
                      ),
                    ]),
                    SizedWidth(sized: 0.04),
                    // BlocBuilder<HomeCubit, HomeState>(
                    //   builder: (context, state) {
                    //     if (state is HomeSellerLoaded) {
                    //       return SellerCarousel(
                    //           sellerImages: state.sellerImages);
                    //     }
                    //     return const Center(child: Text('No data available'));
                    //   },
                    // ),
                    CarouselSlider(
                      items: state.sellerData.map((seller) {
                        String imagePath = seller['store_image'] ??
                            'assets/image/2147961775 1.png';
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => StoreProfileScreen(
                                  storeId: seller['store_id'] ??
                                      'defualt_id', // تمرير store_id
                                  imagePath: baseURL + imagePath,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            child: Image.network(
                              baseURL + imagePath,
                              fit: BoxFit.cover,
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
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: rowName('Categories', 'view all'),
                    ),
                    SizedHeight(sized: 0.001),
                    Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.categories.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14.0),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AllProductScreen(
                                        categoryName: state.categories[index]
                                            ['name']!,
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundImage: AssetImage(
                                          state.categories[index]['image']!),
                                      backgroundColor: Colors.white,
                                    ),
                                    SizedHeight(sized: 0.02),
                                    Text(
                                      state.categories[index]['name']!,
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    rowName('Featured Deals', 'View all'),
                    SizedHeight(sized: 0.003),
                    Padding(
                      padding: EdgeInsets.all(16.0),
                      child: SizedBox(
                        height: 180,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.featuredDeals.length,
                          itemBuilder: (context, index) {
                            return FeaturedDealCard(
                                deal: state.featuredDeals[index]);
                          },
                        ),
                      ),
                    ),
                  ]),
                ),
              );
            } else {
              return Center(child: Text('Unknown State'));
            }
          },
        ),
      ),
    );
  }
}

void showGovernorateDialog(BuildContext context) {
  final homeCubit = BlocProvider.of<HomeCubit>(context);
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Choose your location'),
        content: Container(
          width: double.maxFinite,
          height: 250,
          child: ListView.builder(
            itemCount: homeCubit.syrianProvinces.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(homeCubit.syrianProvinces[index]),
                onTap: () {
                  // عند اختيار المحافظة، تحديث الموقع
                  homeCubit.changeLocation(homeCubit.syrianProvinces[index]);
                  Navigator.pop(context); // إغلاق الـ Dialog
                },
              );
            },
          ),
        ),
      );
    },
  );
}
