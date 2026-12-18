import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shop_app/databases/shop_database.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/screens/add_item_screen.dart';
import 'package:shop_app/widgets/item_widget.dart';

class ItemScreen extends StatefulWidget {
  const ItemScreen({super.key});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  List<Map> _items = [];
  bool _isLoading = true;

  void itemsList() async {
    final shopDb = ShopDatabase();
    final db = await shopDb.database;
    final rows = await db.query('items');

    if (!mounted) {
      return;
    }
    setState(() {
      _items = rows;
      _isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    itemsList();
  }

  @override
  Widget build(BuildContext context) {
    List itemsList = _items;

    Widget content = const Center(child: CircularProgressIndicator());
    if (!_isLoading) {
      content = Expanded(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = constraints.maxWidth * 0.65;

            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              scrollDirection: Axis.horizontal,
              itemCount: itemsList.length,
              itemBuilder: (context, index) {
                PriceModel? priceModel;
                if (itemsList[index]['priceModel'] == 'unit') {
                  priceModel = PriceModel.unit;
                }
                if (itemsList[index]['priceModel'] == 'weight') {
                  priceModel = PriceModel.weight;
                }
                if (itemsList[index]['priceModel'] == 'volume') {
                  priceModel = PriceModel.volume;
                }
                if (itemsList[index]['priceModel'] == 'fraction') {
                  priceModel = PriceModel.fraction;
                }

                ItemCategory? itemCategory;

                if (itemsList[index]['category'] == 'sweets') {
                  itemCategory = ItemCategory.sweets;
                }
                if (itemsList[index]['category'] == 'vegetables') {
                  itemCategory = ItemCategory.vegetables;
                }
                if (itemsList[index]['category'] == 'biscuits') {
                  itemCategory = ItemCategory.biscuits;
                }

                Item item = Item(
                  name: itemsList[index]['name'],
                  image: File(itemsList[index]['imagePath']),
                  priceModel: priceModel!,
                  category: itemCategory!,
                );
                return SizedBox(
                  width: itemWidth,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ItemWidget(item: item),
                  ),
                );
              },
            );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Items'),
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

      body: content,
    );
  }
}
