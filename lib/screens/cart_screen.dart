import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/components/add_to_card_list.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';

import 'package:smartify/cubit/cart_cubi.dart';
import 'package:smartify/cubit/cart_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(
          'My Cart',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.cartItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/image/noun-trolley-798560 1.jpg'),
                  const SizedBox(height: 10),
                  const Text('Your Cart Is Empty',
                      style: TextStyle(fontSize: 16)),
                  const Text(
                    'There are no products in your cart',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  SizedHeight(sized: 0.03),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorblue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/Home');
                    },
                    child: const Text(
                      'Continue Shopping',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return ListView.builder(
              itemCount: state.cartItems.length,
              itemBuilder: (context, index) {
                final cartItem = state.cartItems[index];
                return GestureDetector(
                  onTap: () {
                    final cartCubit = BlocProvider.of<CartCubit>(context);
                    cartCubit.addToCart(cartItem.productId, cartItem.name,
                        cartItem.price, cartItem.quantity);
                  },
                  child: AddToCartList(
                    productId: cartItem.productId,
                    quantity: cartItem.quantity,
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
