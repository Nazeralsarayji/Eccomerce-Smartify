import 'package:equatable/equatable.dart';

class OrdersState extends Equatable {
  final int selectedIndex;
  final List<Map<String, String>> orders;

  const OrdersState({
    this.selectedIndex = 0,
    this.orders = const [],
  });

  @override
  List<Object> get props => [selectedIndex, orders];

  OrdersState copyWith(
      {int? selectedIndex, List<Map<String, String>>? orders}) {
    return OrdersState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      orders: orders ?? this.orders,
    );
  }
}
