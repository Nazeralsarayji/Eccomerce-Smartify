import 'package:flutter/material.dart';
import 'package:smartify/components/product_card.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/model/all_product.dart';

class SearchCameraScreen extends StatelessWidget {
  final String? capturedImage;
  final AllProduct? detectedProduct;
  final List<AllProduct>? similarProducts;

  const SearchCameraScreen({
    super.key,
    this.capturedImage,
    this.detectedProduct,
    this.similarProducts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: const Text("Search Result"),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (detectedProduct != null) ...[
                Center(
                  child: Text("Detected Product",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                SizedHeight(sized: 0.02),
                ProductCard(
                  productId: detectedProduct!.product_id,
                  imagecover: detectedProduct!.imagecover,
                  description: detectedProduct!.description ?? "No description",
                  price: detectedProduct!.price ?? 0.0,
                  rating: detectedProduct!.rating ?? 0.0,
                ),
                const SizedBox(height: 20),
              ] else
                Center(
                  child: Text("No product detected",
                      style: TextStyle(fontSize: 16, color: Colors.red)),
                ),

              // ✅ عرض المنتجات المشابهة في GridView
              if (similarProducts != null && similarProducts!.isNotEmpty) ...[
                Text("Similar Products",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.65,
                  ),
                  itemCount: similarProducts!.length,
                  itemBuilder: (context, index) {
                    var product = similarProducts![index];
                    return ProductCard(
                      productId: product.product_id,
                      imagecover: product.imagecover,
                      description: product.description,
                      price: product.price,
                      rating: product.rating,
                    );
                  },
                ),
              ] else
                Center(
                  child: Text("No similar products found",
                      style: TextStyle(fontSize: 16, color: Colors.grey)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
