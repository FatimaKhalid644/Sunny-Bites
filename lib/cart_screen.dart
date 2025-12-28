import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  const CartScreen({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    double total = cartItems.fold(
      0,
          (sum, item) =>
      sum + (item['price'] as int) * (item['quantity'] as int),
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('🛍️ Your Cart',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ...cartItems.map((item) => ListTile(
            title: Text(item['name'] as String),
            subtitle: Text('Rs. ${item['price']} x ${item['quantity']}'),
          )),
          const Divider(),
          Text('Total: Rs. $total',
              style:
              const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
