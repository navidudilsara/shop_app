import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shop_app/databases/shop_database.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/models/stock.dart';
import 'package:shop_app/widgets/stock_widget.dart';

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  bool _isLoading = true;
  List<Item> _itemList = [];
  List<Stock> _stockList = [];
  final List<Item> _itemsWithStocks = [];

  PriceModel _rowPriceModel(String priceModelName) {
    if (priceModelName == 'unit') {
      return PriceModel.unit;
    }
    if (priceModelName == 'weight') {
      return PriceModel.weight;
    }
    if (priceModelName == 'volume') {
      return PriceModel.volume;
    }
    return PriceModel.unit;
  }

  ItemCategory _rowItemCategory(String itemCategoryName) {
    return switch (itemCategoryName) {
      'sweets' => ItemCategory.sweets,
      'biscuits' => ItemCategory.biscuits,
      'vegetables' => ItemCategory.vegetables,
      _ => ItemCategory.sweets,
    };
  }

  void itemsList() async {
    final shopDb = ShopDatabase();
    final db = await shopDb.database;
    final itemMap = await db.query('items');
    final stockMap = await db.query('stock');

    _itemList = itemMap.map((row) {
      return Item(
        id: row['id'] as String,
        name: row['name'] as String,
        image: File(row['imagePath'] as String),
        priceModel: _rowPriceModel(row['priceModel'] as String),
        category: _rowItemCategory(row['category'] as String),
      );
    }).toList();

    _stockList = stockMap.map((row) {
      return Stock(
        item: _itemList.firstWhere((item) {
          return item.id == row['itemId'] as String;
        }),
        quantity: row['quantity'] as int,
        wholesalePrice: row['wholesalePrice'] as int,
        retailPrice: row['retailPrice'] as int,
        receivedDate: DateTime.tryParse(row['receivedDate'] as String)!,
        expireDate: DateTime.tryParse(row['expireDate'] as String)!,
      );
    }).toList();

    for (final stock in _stockList) {
      _itemsWithStocks.add(stock.item);
    }

    if (!mounted) {
      return;
    }
    setState(() {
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
    List<Item> itemsWithStocksSet = _itemsWithStocks.toSet().toList();

    Widget content = const Center(child: CircularProgressIndicator());

    if (!_isLoading) {
      content = ListView.builder(
        itemCount: itemsWithStocksSet.length,
        itemBuilder: (ctx, index) {
          return StockWidget(
            item: itemsWithStocksSet[index],
            stockList: _stockList,
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Stock')),
      body: content,
    );
  }
}
