import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/databases/shop_database.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/models/stock.dart';
import 'package:shop_app/widgets/form_fields.dart';
import 'package:shop_app/widgets/item_card.dart';

class AddStockScreen extends StatefulWidget {
  const AddStockScreen({super.key, required this.item});

  final Item item;

  @override
  State<AddStockScreen> createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State<AddStockScreen> {
  final _stockFormKey = GlobalKey<FormState>();
  int? _quantity;
  int? _wholesalePrice;
  int? _retailPrice;
  DateTime? _receivedDate;
  DateTime? _expireDate;

  void _onFormSaved() async {
    if (_stockFormKey.currentState!.validate()) {
      _stockFormKey.currentState!.save();

      Stock stock = Stock(
        item: widget.item,
        quantity: _quantity!,
        wholesalePrice: _wholesalePrice!,
        retailPrice: _retailPrice!,
        receivedDate: _receivedDate!,
        expireDate: _expireDate!,
      );

      final shopDb = ShopDatabase();
      final db = await shopDb.database;

      await db.insert('stock', {
        'stockId': stock.id,
        'itemId': stock.item.id,
        'quantity': stock.quantity,
        'wholesalePrice': stock.wholesalePrice,
        'retailPrice': stock.retailPrice,
        'receivedDate': stock.receivedDate.toIso8601String(),
        'expireDate': stock.expireDate.toIso8601String(),
      });

      if (!mounted) {
        return;
      }

      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    String? perPriceText;
    if (widget.item.priceModel == PriceModel.unit) {
      perPriceText = 'per item';
    }
    if (widget.item.priceModel == PriceModel.weight) {
      perPriceText = 'per 1kg';
    }
    if (widget.item.priceModel == PriceModel.volume) {
      perPriceText = 'per 1L';
    }
    if (widget.item.priceModel == PriceModel.fraction) {
      perPriceText = 'per 1/1';
    }

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Add Stock')),
        body: SingleChildScrollView(
          child: Form(
            key: _stockFormKey,
            child: Column(
              children: [
                ItemCard(item: widget.item),
                const SizedBox(height: 10),
                QuantityInputField(
                  onQuantitySaved: (quantityValue) {
                    _quantity = int.tryParse(quantityValue!);
                  },
                ),
                const SizedBox(height: 15),
                WholesaleInputField(
                  perPriceText: perPriceText!,
                  onWholeSaleSaved: (wholesalePriceValue) {
                    _wholesalePrice = int.tryParse(wholesalePriceValue!);
                  },
                ),
                const SizedBox(height: 15),
                RetailInputField(
                  perPriceText: perPriceText,
                  onRetailPriceSaved: (retailPriceValue) {
                    _retailPrice = int.tryParse(retailPriceValue!);
                  },
                ),
                const SizedBox(height: 15),
                ReceivedDatePicker(
                  onPickReceivedDate: (receivedDateValue) {
                    _receivedDate = receivedDateValue;
                  },
                ),
                const SizedBox(height: 15),
                ExpireDatePicker(
                  onPickExpireDate: (expireDateValue) {
                    _expireDate = expireDateValue;
                  },
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                  child: ElevatedButton(
                    onPressed: _onFormSaved,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: const Color(0xFFE9E9E9),
                      foregroundColor: const Color(0xFF282828),
                      textStyle: GoogleFonts.inter(
                        color: const Color(0xFF282828),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: const Text('Save Item'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
