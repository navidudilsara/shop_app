import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/widgets/form_fields.dart';
import 'package:shop_app/widgets/item_card.dart';

class AddStockScreen extends StatelessWidget {
  const AddStockScreen({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    String? perPriceText;
    if (item.priceModel == PriceModel.unit) {
      perPriceText = 'per item';
    }
    if (item.priceModel == PriceModel.weight) {
      perPriceText = 'per 1kg';
    }
    if (item.priceModel == PriceModel.volume) {
      perPriceText = 'per 1L';
    }
    if (item.priceModel == PriceModel.fraction) {
      perPriceText = 'per 1/1';
    }

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Add Stock')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ItemCard(item: item),
              const SizedBox(height: 10),
              WholesaleInputField(
                perPriceText: perPriceText!,
                onWholeSaleSaved: (wholesalePrice) {},
              ),
              const SizedBox(height: 15),
              RetailInputField(
                perPriceText: perPriceText,
                onRetailPriceSaved: (retailPrice) {},
              ),
              const SizedBox(height: 15),
              ReceivedDatePicker(onPickReceivedDate: (receivedDate) {}),
              const SizedBox(height: 15),
              ExpireDatePicker(onPickExpireDate: (date) {}),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 15,
                ),
                child: ElevatedButton(
                  onPressed: () {},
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
    );
  }
}
