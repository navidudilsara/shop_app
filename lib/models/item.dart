import 'dart:io';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum PriceModel { unit, weight, volume, fraction }

enum ItemCategory { sweets, biscuits, vegetables }

class Item {
  Item({
    String? id,
    required this.name,
    required this.image,
    required this.priceModel,
    required this.category,
  }) : id = (id ?? uuid.v4());

  String id;
  String name;
  File image;
  PriceModel priceModel;
  ItemCategory category;
}
