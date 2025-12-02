import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smartify/components/build_card.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/screens/sign_in_screen.dart';
import 'package:smartify/services/user_services.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
            'Settings',
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: colorContainer,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Icon(
                      Icons.person,
                      color: Colors.black,
                    ),
                  ),
                ),
                Column(
                  children: [
                    Text(
                      'User Name',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      '(+963) 939-582-025',
                      style: TextStyle(fontSize: 14, color: Color(0xffcccccc)),
                    )
                  ],
                ),
                SizedWidth(sized: 0.43),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Card 1: Offers
                  Column(
                    children: [
                      Container(
                        width: 112,
                        height: 110,
                        decoration: BoxDecoration(
                          color: colorblue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(9.0),
                              child: Center(
                                child: SvgPicture.asset(
                                    'assets/icons/Vector (2).svg'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedHeight(sized: 0.01),
                      Text(
                        'Offers',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  // Card 2: Wallet
                  buildCard(
                    svgAssetName: 'assets/icons/wallet-svgrepo-com 1.svg',
                    title: "Wallet",
                    subtitle: "0.0 SYP ",
                    subtitle1: "Ammount ",
                  ),
                  // Card 3: Loyalty Points
                  buildCard(
                      svgAssetName: 'assets/icons/Group 53.svg',
                      title: "Loyalty Points",
                      subtitle: "0 ",
                      subtitle1: "Point "),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'General Settings',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            buildListItem(
              svgAssetName: 'assets/icons/fluent_location-12-filled.svg',
              title: "Address",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName: 'assets/icons/solar_shuffle-linear.svg',
              title: "Compare Products",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName: 'assets/icons/noun-language-5148453 1.svg',
              title: "Language",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName:
                  'assets/icons/connected-persons-triangle-svgrepo-com 1.svg',
              title: "Refer & Earn",
            ),
            buildDivider(),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  SvgPicture.asset('assets/icons/mdi_bell.svg'),
                  SizedWidth(sized: 0.01),
                  const Text(
                    'Notifications',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  Switch(
                      activeColor: const Color(0xff34C759),
                      value: true,
                      onChanged: (a) {
                        print('accse');
                      }),
                ],
              ),
            ),
            SizedHeight(sized: 0.1),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Help & Support',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            buildListItem(
              svgAssetName: 'assets/icons/ic_round-phone.svg',
              title: "Contact Us",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName: 'assets/icons/fluent_person-support-32-filled.svg',
              title: "Support Tickets",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName: 'assets/icons/noun-information-5854725 1.svg',
              title: "FAQ",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName: 'assets/icons/noun-faq-7121353 1.svg',
              title: "About Us",
            ),
            buildDivider(),
            buildListItem(
              svgAssetName: 'assets/icons/uis_signout.svg',
              title: "Sign Out",
              onTap: () async {
                await logOut();

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => SignInScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildListItem(
    {required String svgAssetName,
    required String title,
    VoidCallback? onTap}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: GestureDetector(
      onTap: onTap, // إضافة ال onTap للتفاعل مع العنصر
      child: Row(
        children: [
          SvgPicture.asset(svgAssetName),
          SizedWidth(sized: 0.02),
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Icon(Icons.chevron_right, size: 24),
        ],
      ),
    ),
  );
}

Widget buildDivider() {
  return Divider(
    color: Color(0xffEEEEEE),
    height: 1,
    thickness: 1,
    indent: 16,
    endIndent: 16,
  );
}
