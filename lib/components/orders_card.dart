// import 'package:flutter/material.dart';
// import 'package:smartify/components/sized_higth.dart';
// import 'package:smartify/constants.dart';

// class OrdersCard extends StatelessWidget {
//   const OrdersCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Container(
//             width: 325,
//             height: 100,
//             decoration: BoxDecoration(
//               color: colorSerch, // خلفية رمادية للصورة
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(children: [
//                 Container(
//                   width: 60,
//                   height: 60,
//                   decoration: BoxDecoration(
//                     color: colorContainer, // خلفية رمادية للصورة
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     Icons.camera_alt,
//                     color: Colors.white,
//                   ),
//                 ),
//                 Column(
//                   children: [
//                     SizedHeight(sized: 0.02),
//                     Text(
//                       'Order #123456',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     SizedHeight(sized: 0.01),
//                     Text(
//                       ' 12 Feb 2024, 3:45 AM',
//                       style: TextStyle(
//                         color: Color(0xffcccccc),
//                       ),
//                     ),
//                     SizedHeight(sized: 0.01),
//                     Text(
//                       '300.000 SYP',
//                       style: TextStyle(color: colorblue),
//                     ),
//                   ],
//                 ),
//                 Align(
//                   alignment: Alignment.topRight,
//                   widthFactor: 1.7,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10, // الحشوة الأفقية
//                       vertical: 5, // الحشوة الرأسية
//                     ),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(14),
//                       color: Color(0xffFFBF00).withOpacity(0.2),
//                     ),
//                     child: Text(
//                       'Running',
//                       style: TextStyle(
//                         color: Color(0xffFFBF00),
//                       ),
//                     ),
//                   ),
//                 ),
//               ]),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';

class OrdersCard extends StatelessWidget {
  final Map<String, String> order;

  const OrdersCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: 350,
            height: 120,
            decoration: BoxDecoration(
              color: colorSerch,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // أيقونة الطلب
                  Container(
                    width: 50,
                    height: 70,
                    decoration: BoxDecoration(
                      color: colorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                    ),
                  ),

                  // بيانات الطلب
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedHeight(sized: 0.02),
                      Text(
                        'Order ${order["id"]}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedHeight(sized: 0.01),
                      Text(
                        order["date"]!,
                        style: const TextStyle(color: Color(0xffcccccc)),
                      ),
                      SizedHeight(sized: 0.02),
                      Text(
                        order["price"]!,
                        style: TextStyle(color: colorblue),
                      ),
                    ],
                  ),

                  // حالة الطلب
                  Align(
                    alignment: Alignment.topRight,
                    widthFactor: 1.7,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color:
                            getStatusColor(order["status"]!).withOpacity(0.2),
                      ),
                      child: Text(
                        order["status"]!,
                        style:
                            TextStyle(color: getStatusColor(order["status"]!)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // دالة لتحديد لون حالة الطلب
  Color getStatusColor(String status) {
    switch (status) {
      case "Running":
        return const Color(0xffFFBF00);
      case "Delivered":
        return Colors.green;
      case "Canceled":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
