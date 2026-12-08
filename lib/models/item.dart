import 'dart:io';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum PriceModel {quantity, weight, volume, fraction}

class Item {
  Item({
    required this.title,
    required this.image,
    required this.priceModel,
    required this.wholesalePrice,
    required this.retailPrice,
    required this.expireDate,
  }) : id = uuid.v4();

  String id;
  String title;
  File image;
  PriceModel priceModel;
  int wholesalePrice;
  int retailPrice;
  DateTime expireDate;
}
