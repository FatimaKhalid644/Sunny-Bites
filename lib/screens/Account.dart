import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  final String email;
  const AccountScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Logged in as $email'));
  }
}
