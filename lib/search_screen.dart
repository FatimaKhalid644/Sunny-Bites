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
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Search fruits...',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (_) {
            setState(() {});
          },
        ),
        Expanded(
          child: ListView(
            children: fruits
                .where((f) =>
                (f['name'] as String)
                    .toLowerCase()
                    .contains(controller.text.toLowerCase()))
                .map((fruit) => ListTile(
              title: Text(fruit['name'] as String),
              trailing: IconButton(
                icon: const Icon(Icons.add_shopping_cart),
                onPressed: () => widget.onAddToCart(fruit),
              ),
            ))
                .toList(),
          ),
        ),
      ],
    );
  }
}
