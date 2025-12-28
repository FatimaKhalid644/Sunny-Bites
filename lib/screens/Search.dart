import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  final Function(Map<String, dynamic>) onAddToCart;
  const SearchScreen({super.key, required this.onAddToCart});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();

  final fruits = [
    {'name': 'Apple', 'price': 250, 'image': 'assets/images/img.png'},
    {'name': 'Banana', 'price': 120, 'image': 'assets/images/img_1.png'},
    {'name': 'Orange', 'price': 180, 'image': 'assets/images/img_2.png'},
    {'name': 'Grapes', 'price': 180, 'image': 'assets/images/img_3.png'},
    {'name': 'Mango', 'price': 120, 'image': 'assets/images/img_4.png'},
    {'name': 'WaterMellon', 'price': 300, 'image': 'assets/images/img_5.png'},
    {'name': 'PineApple', 'price': 180, 'image': 'assets/images/img_6.png'},
    {'name': 'Cherry', 'price': 180, 'image': 'assets/images/img_7.png'},
  ];

  @override
  Widget build(BuildContext context) {
    final result = fruits
        .where((f) => (f['name'] as String)
        .toLowerCase()
        .contains(controller.text.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Search fruits...',
              prefixIcon: Icon(Icons.search, size: 24),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
        Expanded(
          child: result.isEmpty
              ? const Center(child: Text('No fruits available'))
              : ListView(
            children: result
                .map((f) => ListTile(
              leading: Image.asset(f['image'] as String),
              title: Text(f['name'] as String),
              trailing: IconButton(
                icon: const Icon(Icons.add_shopping_cart),
                onPressed: () => widget.onAddToCart(f),
              ),
            ))
                .toList(),
          ),
        ),
      ],
    );
  }
}
