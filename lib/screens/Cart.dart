import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CartScreen extends StatelessWidget {
  final List<Map<String, dynamic>> cart;
  final String email;
  const CartScreen({super.key, required this.cart, required this.email});

  @override
  Widget build(BuildContext context) {
    final total = cart.fold<int>(
      0,
          (s, e) => s + (e['price'] as int) * (e['qty'] as int),
    );

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Expanded(
            child: cart.isEmpty
                ? const Center(child: Text('Your cart is empty'))
                : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (_, i) {
                final e = cart[i];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: Image.asset(e['image'], width: 50),
                    title: Text(e['name']),
                    subtitle: Text('Qty: ${e['qty']}'),
                    trailing: Text(
                        'Rs ${(e['price'] as int) * (e['qty'] as int)}'),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Total: Rs $total',
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 160,
            height: 42,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: cart.isEmpty
                  ? null
                  : () async {
                await FirebaseFirestore.instance.collection('orders').add({
                  'email': email,
                  'items': cart,
                  'total': total,
                  'time': FieldValue.serverTimestamp(),
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Order Saved')),
                );
              },
              child: const Text('Place Order'),
            ),
          ),
        ],
      ),
    );
  }
}
