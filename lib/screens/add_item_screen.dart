import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/widgets/form_fields.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as syspaths;
import 'package:shop_app/databases/shop_database.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  File? _image;
  String? _name;
  PriceModel? _priceModel;
  ItemCategory? _itemCategory;
  Item? _item;

  void _onPickImage(File? image) {
    _image = image;
  }

  void _onNameSaved(String? name) {
    _name = name;
  }

  void _onPriceModelSaved(PriceModel? model) {
    _priceModel = model;
  }

  void _onCategorySaved(ItemCategory? category) {
    _itemCategory = category;
  }

  void _saveItem() async {
    if (_formKey.currentState!.validate()) {
      if (_image == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please upload an image',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            dismissDirection: DismissDirection.horizontal,
            duration: const Duration(seconds: 2),
            backgroundColor: const Color.fromARGB(255, 185, 24, 24),
          ),
        );
      } else {
        _formKey.currentState!.save();
        _item = Item(
          name: _name!,
          image: _image!,
          priceModel: _priceModel!,
          category: _itemCategory!,
          // wholesalePrice: _wholesalePrice!,
          // retailPrice: _retailPrice!,
          // expireDate: _expireDate!,
        );

        final appDir = await syspaths.getApplicationDocumentsDirectory();
        final fileName = path.basename(_item!.image.path);
        final copiedImage = await _item!.image.copy('${appDir.path}/$fileName');

        final shopDb = ShopDatabase();
        final db = await shopDb.database;
        await db.insert('items', {
          'id': _item!.id,
          'imagePath': copiedImage.path,
          'name': _item!.name,
          'priceModel': _item!.priceModel.name,
          'category': _item!.category.name,
          // 'wholesalePrice': _item!.wholesalePrice,
          // 'retailPrice': _item!.retailPrice,
          // 'expireDate': _item!.expireDate.toIso8601String(),
        });

        if (!mounted) {
          return;
        }
        Navigator.of(context).pop(true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              ImageInput(onPickImage: _onPickImage),
              const SizedBox(height: 15),
              Form(
                key: _formKey,
                child: Column(
                  spacing: 15,
                  children: [
                    NameInputField(onTitleSaved: _onNameSaved),
                    PriceModelDropdown(onPriceModelSaved: _onPriceModelSaved),
                    ItemCategoryDropdown(onItemCategorySaved: _onCategorySaved),
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 15,
                      ),
                      child: ElevatedButton(
                        onPressed: _saveItem,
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
            ],
          ),
        ),
      ),
    );
  }
}
