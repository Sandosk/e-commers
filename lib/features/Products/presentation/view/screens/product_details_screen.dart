import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';
import 'package:e_commerce/features/Products/presentation/view/widget/custom_button.dart';
import 'package:flutter/material.dart';

import 'cart_screen.dart';

class ProductDetailsScreen extends StatelessWidget {
  // 💡 التعديل هنا: استقبل الـ Entity بدلاً من الـ Map
  final ProductsResponseEntity product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // استخراج الاسم باستخدام الـ getter الخاص بالـ Entity
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // استخراج الوصف من الـ Entity
            Text(product.description, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Center(
              child: CustomButton(
                text: 'Add To Cart',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CartScreen(
                        price: product.price.toString(),
                        title: product.title,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
