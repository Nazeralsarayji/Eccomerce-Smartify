import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';

import 'package:smartify/cubit/cart_cubi.dart';

import 'package:smartify/cubit/cart_state.dart';
import 'package:smartify/screens/orders_screen.dart';
import 'package:smartify/screens/payment_screen.dart';

class AddToCartList extends StatelessWidget {
  final int productId;
  final int quantity;

  const AddToCartList({
    super.key,
    required this.productId,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final cartItem = state.cartItems.firstWhere(
          (item) => item.productId == productId,
          orElse: () => CartItem(
              productId: productId, name: "Unknown", price: 0, quantity: 0),
        );

        return GestureDetector(
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => PaymentScreen()));
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: colorblue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          cartItem.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${cartItem.price} \$',
                          style:
                              const TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Tax (included)',
                          style: TextStyle(color: Colors.blue, fontSize: 12),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      width: 33,
                      height: 92,
                      decoration: BoxDecoration(
                        color: colorblue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              int newQuantity =
                                  cartItem.quantity + 1; // ✅ زيادة الكمية
                              print(
                                  "Adding product to cart: productId=$productId, quantity=$newQuantity");

                              context.read<CartCubit>().addToCart(
                                    productId,
                                    cartItem.name,
                                    cartItem.price,
                                    1, // ✅ مرر الكمية الجديدة هنا
                                  );
                            },
                            child: const Icon(Icons.add, color: Colors.white),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${cartItem.quantity}',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 18),
                          ),
                          GestureDetector(
                            onTap: () {
                              context
                                  .read<CartCubit>()
                                  .removeFromCart(productId);
                            },
                            child:
                                const Icon(Icons.remove, color: Colors.white),
                          ),
                          PaymentScreen(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
