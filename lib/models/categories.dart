import 'package:flutter/material.dart';
import 'package:shop_app/models/item.dart';

class Categories {
  static const Map<ItemCategory, IconData> categoryIconList = {
    ItemCategory.sweets: Icons.icecream_outlined,
    ItemCategory.biscuits: Icons.cookie_outlined,
    ItemCategory.vegetables: Icons.eco_outlined,
  };
}