class Order {
  final int ordersId;
  final int cartId; // تأكد من أن cartId موجود هنا
  final int customerId; // تأكد من أن customerId موجود هنا
  final String name;
  final String orderDate;
  final double totalPrice;
  final String status;

  Order({
    required this.ordersId,
    required this.cartId, // تأكد من تمرير cartId بشكل صحيح
    required this.customerId, // تأكد من تمرير customerId بشكل صحيح
    required this.name,
    required this.orderDate,
    required this.totalPrice,
    required this.status,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      ordersId: json["orders_id"],
      cartId: json["cart_id"], // تأكد من أن cartId يتم تعيينه بشكل صحيح
      customerId:
          json["customer_id"], // تأكد من أن customerId يتم تعيينه بشكل صحيح
      name: json["name"],
      orderDate: json["order_date"],
      totalPrice: json["totla_price"].toDouble(),
      status: json["status"] ?? "Unknown",
    );
  }

  // دالة toJson لتحويل الكائن إلى JSON بشكل صحيح
  Map<String, dynamic> toJson() {
    return {
      "orders_id": ordersId,
      "cart_id": cartId, // تأكد من تضمين cartId
      "customer_id": customerId, // تأكد من تضمين customerId
      "name": name,
      "order_date": orderDate,
      "totla_price": totalPrice,
      "status": status,
    };
  }
}
