import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/cubit/auth_cubit.dart';
import 'package:smartify/cubit/cart_cubi.dart';
import 'package:smartify/cubit/main_screen_cubit.dart';
import 'package:smartify/screens/cart_screen.dart';
import 'package:smartify/screens/main_screen.dart';
import 'package:smartify/screens/orders_screen.dart';
import 'package:smartify/screens/search_screen.dart';
import 'package:smartify/screens/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
            create: (context) => AuthCubit()), // إضافة AuthCubit
        BlocProvider<MainScreenCubit>(
            create: (context) => MainScreenCubit()), // إضافة MainScreenCubit
        BlocProvider<CartCubit>(
            create: (context) => CartCubit()), // ✅ إضافة CartCubit
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SignInScreen(), // الشاشة الرئيسية، يمكن تغييرها حسب الحاجة
        routes: {
          '/main': (context) => MainScreen(),
          //   '/orders': (context) => OrdersScreen(),
          '/search': (context) => SearchScreen(),
          '/Home': (context) => MainScreen(),
          '/cart': (context) => BlocProvider.value(
                value: BlocProvider.of<CartCubit>(
                    context), // ✅ تمرير CartCubit عند التنقل إلى صفحة السلة
                child: CartScreen(),
              ),
          // '/seller_dashboard': (context) =>
          //     SellerDashboard(), // إضافة المسار الجديد
        },
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:smartify/screens/SellerDashboard_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: SellerDashboard(),
//     );
//   }
// }
