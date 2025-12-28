import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'search_screen.dart';
import 'account_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userEmail;
  const HomeScreen({super.key, required this.userEmail});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  final List<Map<String, dynamic>> cart = [];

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

  void addToCart(Map<String, dynamic> fruit) {
    final i = cart.indexWhere((e) => e['name'] == fruit['name']);
    if (i == -1) {
      cart.add({...fruit, 'qty': 1});
    } else {
      cart[i]['qty']++;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemCount: fruits.length + 1,
        itemBuilder: (_, i) {
          if (i == 0) {
            return SizedBox(
              width: double.infinity,
              height: 440,
              child: Image.asset(
                'assets/images/img_8.png',
                fit: BoxFit.cover,
              ),
            );
          }
          final f = fruits[i - 1];
          return Card(
            elevation: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(f['image'] as String, fit: BoxFit.contain),
                  ),
                ),
                Text(f['name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("Rs ${f['price']}"),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () => addToCart(f),
                  child: const Text('Add'),
                )
              ],
            ),
          );
        },
      ),
      SearchScreen(onAddToCart: addToCart),
      CartScreen(cart: cart, email: widget.userEmail),
      AccountScreen(email: widget.userEmail),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sunny Bites 🍉'),
        backgroundColor: Colors.green,
      ),
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey[700],
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}
