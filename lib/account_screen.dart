import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('👤 Buyer Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('Name: Fatima Khalid'),
          Text('Email: fatima@gmail.com'),
          Text('Address: Faisalabad, Pakistan'),
        ],
      ),
    );
  }
}
