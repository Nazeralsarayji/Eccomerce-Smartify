import 'package:flutter/material.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/screens/add_product_screen.dart';
import 'package:smartify/screens/create_store_saller_screen.dart';

class SellerDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Saller DashBord",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: const Text(
                "Manage your store",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            SizedHeight(sized: 0.1),

            // زر إنشاء متجر جديد
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CreateStoreSallerScreen()));
              },
              icon: const Icon(Icons.store),
              label: const Text("Create a new store"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 95),
              ),
            ),

            SizedHeight(sized: 0.02),

            // زر إضافة منتج
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AddProductSallerScreen()));
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text("Add product"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 115),
              ),
            ),

            SizedHeight(sized: 0.02),

            // زر تعديل المتجر
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, "/editStore");
              },
              icon: const Icon(Icons.edit),
              label: const Text("Edit store information"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 88),
              ),
            ),
            SizedHeight(sized: 0.02),

            // زر حذف المتجر
            ElevatedButton.icon(
              onPressed: () {
                showDeleteDialog(context);
              },
              icon: const Icon(Icons.delete),
              label: const Text("Delete Store"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 115),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Confirm deletion"),
          content: const Text(
              "Are you sure you want to delete the store? This operation cannot be undone."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "cancellation",
                style: TextStyle(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // استدعاء دالة الحذف هنا
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }
}
