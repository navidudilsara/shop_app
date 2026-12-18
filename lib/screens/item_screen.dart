import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shop_app/databases/shop_database.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/screens/add_item_screen.dart';
import 'package:shop_app/widgets/category_selector.dart';
import 'package:shop_app/widgets/item_widget.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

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

  ItemCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    List itemsList = _items;

    void onSelectCategory(ItemCategory? selectedItemCategory) {
      setState(() {
        selectedCategory = selectedItemCategory;
      });
    }

    final filteredItemList = itemsList.where((item) {
      if (selectedCategory == null) {
        return true;
      }
      return item['category'] == selectedCategory!.name.toString();
    }).toList();

    Widget content = const Center(child: CircularProgressIndicator());
    if (!_isLoading) {
      content = Expanded(
        child: MasonryGridView.builder(
          gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          mainAxisSpacing: 20,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          itemCount: filteredItemList.length,
          itemBuilder: (context, index) {
            PriceModel? priceModel;
            if (filteredItemList[index]['priceModel'] == 'unit') {
              priceModel = PriceModel.unit;
            }
            if (filteredItemList[index]['priceModel'] == 'weight') {
              priceModel = PriceModel.weight;
            }
            if (filteredItemList[index]['priceModel'] == 'volume') {
              priceModel = PriceModel.volume;
            }
            if (filteredItemList[index]['priceModel'] == 'fraction') {
              priceModel = PriceModel.fraction;
            }

            ItemCategory? itemCategory;

            if (filteredItemList[index]['category'] == 'sweets') {
              itemCategory = ItemCategory.sweets;
            }
            if (filteredItemList[index]['category'] == 'vegetables') {
              itemCategory = ItemCategory.vegetables;
            }
            if (filteredItemList[index]['category'] == 'biscuits') {
              itemCategory = ItemCategory.biscuits;
            }

            Item item = Item(
              name: filteredItemList[index]['name'],
              image: File(filteredItemList[index]['imagePath']),
              priceModel: priceModel!,
              category: itemCategory!,
            );
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ItemWidget(item: item),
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

      body: Column(
        children: [
          CategorySelector(
            selectedCategory: selectedCategory,
            onSelectCategory: onSelectCategory,
          ),
          content,
        ],
      ),
    );
  }
}
