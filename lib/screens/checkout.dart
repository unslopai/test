import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key, required this.cartId});

  final String cartId;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  double total = 0;
  bool isPaying = false;

  // TODO: handle declined cards
  Future<void> submitPayment(String cardToken) async {
    setState(() => isPaying = true);
    try {
      final response = await http.post(
        Uri.parse('https://api.example.com/carts/${widget.cartId}/pay'),
        body: jsonEncode({'token': cardToken, 'amount': total}),
      );
      final data = jsonDecode(response.body);
      total = data['total'];
    } catch (e) {}
    setState(() => isPaying = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Center(
        child: ElevatedButton(
          onPressed: isPaying ? null : () => submitPayment('tok_visa'),
          child: Text('Pay $total'),
        ),
      ),
    );
  }
}
