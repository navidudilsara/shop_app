import 'dart:io';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum PriceModel {unit, weight, volume, fraction}

class Item {
  Item({
    required this.name,
    required this.image,
    required this.priceModel,
    required this.wholesalePrice,
    required this.retailPrice,
    required this.expireDate,
  }) : id = uuid.v4();

  String id;
  String name;
  File image;
  PriceModel priceModel;
  int wholesalePrice;
  int retailPrice;
  DateTime expireDate;
}
