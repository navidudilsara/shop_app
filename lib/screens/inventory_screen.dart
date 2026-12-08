import 'package:flutter/material.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ElevatedButton.icon(
              onPressed: () {},
              label: const Text(
                'Manage',
                style: TextStyle(
                  color: Color(0xFF4A4459),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              icon: const Icon(
                Icons.inventory_2_outlined,
                color: Color.fromARGB(255, 37, 34, 44),
                weight: 20,
              ),
            ),
          ),
        ],
      ),
      body: const Center(
        child: Text('Inventory', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
