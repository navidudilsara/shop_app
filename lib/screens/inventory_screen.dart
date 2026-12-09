import 'package:flutter/material.dart';
import 'package:shop_app/screens/add_item_screen.dart';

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
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const AddItemScreen(),
                  ),
                );
              },
              label: const Text(
                'Add Item',
                style: TextStyle(
                  color: Color.fromARGB(255, 50, 50, 50),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              icon: const Icon(
                Icons.add,
                color: Color.fromARGB(255, 50, 50, 50),
              ),
              style: const ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.white),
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
