import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/main_screen_cubit.dart';
import 'package:smartify/screens/cart_screen.dart';
import 'package:smartify/screens/home_screen.dart';
import 'package:smartify/screens/inbox_screen.dart';
import 'package:smartify/screens/orders_screen.dart';
import 'package:smartify/screens/settings_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final List<Widget> pages = [
    HomeScreen(),
    InboxScreen(),
    CartScreen(),
    OrdersScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<MainScreenCubit, int>(
        builder: (context, currentIndex) {
          return IndexedStack(
            index: currentIndex,
            children: pages,
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<MainScreenCubit, int>(
        builder: (context, currentIndex) {
          return BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) => context.read<MainScreenCubit>().changeTab(index),
            type: BottomNavigationBarType.fixed,
            selectedItemColor: colorblue,
            unselectedItemColor: Colors.black,
            items: [
              _buildNavItem(Icons.home, 'Home'),
              _buildNavItem(Icons.mail, 'Inbox'),
              _buildNavItem(Icons.shopping_cart, 'Cart'),
              _buildNavItem(Icons.list, 'Orders'),
              _buildNavItem(Icons.settings, 'Settings'),
            ],
          );
        },
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      label: label,
    );
  }
}
