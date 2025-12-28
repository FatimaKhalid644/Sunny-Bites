import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyD-dXV4NJgs2jszcORvwGWaDceqtIs-tPQ",
      authDomain: "sunny-bites-842d8.firebaseapp.com",
      projectId: "sunny-bites-842d8",
      storageBucket: "sunny-bites-842d8.firebasestorage.app",
      messagingSenderId: "386657108440",
      appId: "1:386657108440:web:c72d149eb339880dd332ad",
    ),
  );
  runApp(const SunnyBitesApp());
}

/* ================= APP ================= */

class SunnyBitesApp extends StatelessWidget {
  const SunnyBitesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

/* ================= LOGIN ================= */

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/img_9.png', height: 130), // Increased size
            const SizedBox(height: 10),
            const Text(
              'Sunny Bites 🍉',
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.green),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: email,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 160,
              height: 42,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () async {
                  try {
                    final user = await FirebaseAuth.instance
                        .signInWithEmailAndPassword(
                      email: email.text.trim(),
                      password: password.text.trim(),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            HomeScreen(userEmail: user.user!.email!),
                      ),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Login Failed: $e')),
                    );
                  }
                },
                child: const Text('Login'),
              ),
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupScreen()),
                );
              },
              child: const Text(
                "If you don't have an account, Sign Up Here",
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= SIGNUP ================= */

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 160,
              height: 42,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () async {
                  try {
                    final user = await FirebaseAuth.instance
                        .createUserWithEmailAndPassword(
                      email: email.text.trim(),
                      password: password.text.trim(),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            HomeScreen(userEmail: user.user!.email!),
                      ),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Signup Failed: $e')),
                    );
                  }
                },
                child: const Text('Sign Up'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= HOME ================= */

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
      Column(
        children: [
          // Banner image full width and increased height
          SizedBox(
            width: double.infinity,
            height: 280, // Increased from 150
            child: Image.asset(
              'assets/images/img_8.png',
              fit: BoxFit.cover,
            ),
          ),
          // Grid of fruits
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemCount: fruits.length,
              itemBuilder: (_, i) {
                final f = fruits[i];
                return Card(
                  elevation: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(f['image'] as String,
                              fit: BoxFit.contain),
                        ),
                      ),
                      Text(f['name'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text("Rs ${f['price']}"),
                      ElevatedButton(
                        style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                        onPressed: () => addToCart(f),
                        child: const Text('Add'),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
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

/* ================= SEARCH ================= */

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
              prefixIcon: Icon(Icons.search, size: 24), // Icon size standard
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

/* ================= CART ================= */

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

/* ================= ACCOUNT ================= */

class AccountScreen extends StatelessWidget {
  final String email;
  const AccountScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Logged in as $email'));
  }
}
