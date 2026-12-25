import 'package:shop_app/models/item.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Stock {
  Stock({
    String? id,
    required this.item,
    required this.quantity,
    required this.wholesalePrice,
    required this.retailPrice,
    required this.receivedDate,
    required this.expireDate,
  }) : id = id ?? uuid.v4();

  String id;
  Item item;
  int quantity;
  int wholesalePrice;
  int retailPrice;
  DateTime receivedDate;
  DateTime expireDate;

}
