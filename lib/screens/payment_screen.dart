import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Оплата")),
      body: Center(
        child: Text("Экран Оплаты", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
