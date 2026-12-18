import 'package:flutter/material.dart';
import 'package:shop_app/models/item.dart';

class Categories {
  Map<ItemCategory, IconData> categoryList = {
    ItemCategory.sweets: Icons.icecream_outlined,
    ItemCategory.biscuits: Icons.cookie_outlined,
    ItemCategory.vegetables: Icons.eco_outlined, 
  };
}