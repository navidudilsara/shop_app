import 'package:flutter/material.dart';
import 'package:shop_app/widgets/form_fields.dart';

class RestockScreen extends StatelessWidget {
  const RestockScreen({super.key});

  @override
  Widget build(BuildContext context) {
  int? _wholesalePrice;
  int? _retailPrice;
  DateTime? _expireDate;

  void _onWholesalePriceSaved(String? wholesalePrice) {
    _wholesalePrice = int.tryParse(wholesalePrice!);
  }

  void _onRetailPriceSaved(String? retailPrice) {
    _retailPrice = int.tryParse(retailPrice!);
  }

  void _onSavedExpireDate(DateTime? expireDate) {
    _expireDate = expireDate;
  }

    return Scaffold(appBar: AppBar(title: const Text('Restock')),
    body: Column(
      children: [
        Row(
                      children: [
                        Expanded(
                          child: WholesaleInputField(
                            onWholeSaleSaved: _onWholesalePriceSaved,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: RetailInputField(
                            onRetailPriceSaved: _onRetailPriceSaved,
                          ),
                        ),
                      ],
                    ),
                    ExpireDatePicker(onPickExpireDate: _onSavedExpireDate),
      ],
    )
    );
  }
}
