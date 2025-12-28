import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  // Sign in user
  static Future<User?> signIn(String email, String password) async {
    try {
      final user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return user.user;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Sign up user
  static Future<User?> signUp(String email, String password) async {
    try {
      final user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return user.user;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Place order
  static Future<void> placeOrder(String email, List<Map<String, dynamic>> cart, int total) async {
    await FirebaseFirestore.instance.collection('orders').add({
      'email': email,
      'items': cart,
      'total': total,
      'time': FieldValue.serverTimestamp(),
    });
  }

  // Sign out
  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
