import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/components/orders_card.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/order_cubit.dart';
import 'package:smartify/cubit/order_state.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});

  final List<String> orderStatuses = ["Running", "Delivered", "Canceled"];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: const Center(
            child: Text(
              'Order',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: Column(
          children: [
            // قائمة الفلاتر (Running, Delivered, Canceled)
            Container(
              height: 35,
              child: BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: orderStatuses.length,
                    itemBuilder: (context, index) {
                      bool isSelected = state.selectedIndex == index;
                      return GestureDetector(
                        onTap: () =>
                            context.read<OrdersCubit>().selectOrder(index),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 9),
                          decoration: BoxDecoration(
                            color: isSelected ? colorblue : colorSerch,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              orderStatuses[index],
                              style: TextStyle(
                                fontSize: 14,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // قائمة الطلبات حسب الفئة المحددة
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: BlocBuilder<OrdersCubit, OrdersState>(
                  builder: (context, state) {
                    final orders = context.read<OrdersCubit>().filteredOrders;

                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: orders
                          .map((order) => OrdersCard(order: order))
                          .toList(),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
