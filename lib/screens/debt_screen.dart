import 'package:flutter/material.dart';

class DebtScreen extends StatefulWidget {
  const DebtScreen({super.key});

  @override
  State<DebtScreen> createState() => _DebtScreenState();
}

class _DebtScreenState extends State<DebtScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debt')),
      body: const Center(
        child: Text('Debt', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
