import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.price, required this.title});

  final String title;
  final String price;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // 1️⃣ قمنا بإزالة const وتحويل القائمة لتكون قابلة للتعديل (Mutable)
  final List<Map<String, dynamic>> cartItems = [
    {'title': 'Product 1', 'price': '50'},
  ];

  @override
  void initState() {
    super.initState();
    // 3️⃣ استدعاء الفانكشن فوراً عند فتح الشاشة لإضافة المنتج المبعوث
    _addProductToCart();
  }

  // 2️⃣ الـ Function المسؤولة عن إضافة البيانات القادمة إلى الـ Cart
  void _addProductToCart() {
    cartItems.add({'title': widget.title, 'price': widget.price});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          return CartItemTile(
            title: cartItems[index]['title'],
            price: cartItems[index]['price'].toString(),
          );
        },
      ),
    );
  }
}

// ─── Custom Widget Reusable ──────────────────────────────────────────────────
class CartItemTile extends StatelessWidget {
  const CartItemTile({super.key, required this.title, required this.price});

  final String title;
  final String price;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.shopping_cart, color: Colors.blue),
      title: Text(title),
      subtitle: Text('$price \$'),
    );
  }
}
