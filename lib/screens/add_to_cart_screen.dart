import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/components/add_to_card_list.dart';

import 'package:smartify/cubit/cart_cubi.dart';

import 'package:smartify/cubit/cart_state.dart';

class AddToCartScreen extends StatelessWidget {
  const AddToCartScreen({super.key});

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
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.cartItems.isEmpty) {
            return Center(child: Text("Your cart is empty"));
          }

          return ListView.builder(
            itemCount: state.cartItems.length,
            itemBuilder: (context, index) {
              final cartItem = state.cartItems[index];
              return AddToCartList(
                productId: cartItem.productId,
                quantity: cartItem.quantity, // مثال فقط
              );
            },
          );
        },
      ),
    );
  }
}
