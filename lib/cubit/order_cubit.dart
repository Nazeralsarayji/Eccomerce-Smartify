import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/model/api_response.dart';
import 'package:smartify/model/order.dart';
import 'package:smartify/services/order_services.dart';
import 'order_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit()
      : super(const OrdersState(orders: [
          {
            "id": "1",
            "status": "Running",
            "date": "12 Feb 2024, 3:45 AM",
            "price": "300.000 SYP"
          },
          {
            "id": "2",
            "status": "Delivered",
            "date": "10 Feb 2024, 2:30 PM",
            "price": "250.000 SYP"
          },
          {
            "id": "3",
            "status": "Canceled",
            "date": "5 Feb 2024, 1:00 PM",
            "price": "150.000 SYP"
          },
        ]));

  void selectOrder(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  List<Map<String, String>> get filteredOrders {
    final statusFilter =
        ["Running", "Delivered", "Canceled"][state.selectedIndex];
    return state.orders
        .where((order) => order["status"] == statusFilter)
        .toList();
  }
}
