import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/databases/shop_database.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/widgets/form_fields.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as syspaths;

class ItemEditScreen extends StatefulWidget {
  const ItemEditScreen({super.key, required this.item});

  final Item item;

  @override
  State<ItemEditScreen> createState() => _ItemEditScreenState();
}

class _ItemEditScreenState extends State<ItemEditScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _id;

  File? _image;

  String? _name;

  PriceModel? _priceModel;

  ItemCategory? _itemCategory;

  @override
  void initState() {
    super.initState();
    _id = widget.item.id;
    _image = widget.item.image;
    _name = widget.item.name;
    _priceModel = widget.item.priceModel;
    _itemCategory = widget.item.category;
  }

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

        final appDir = await syspaths.getApplicationDocumentsDirectory();
        final fileName = path.basename(_image!.path);
        final copiedImage = await _image!.copy('${appDir.path}/$fileName');

        final shopDb = ShopDatabase();
        final db = await shopDb.database;
        db.update(
          'items',
          {
            'imagePath': copiedImage.path,
            'name': _name,
            'priceModel': _priceModel!.name,
            'category': _itemCategory!.name,
          },
          where: 'id = ?',
          whereArgs: [_id],
        );

        if (!mounted) {
          return;
        }
        Navigator.of(context).pop(true);
      }
    }
  }

  void deleteItem(BuildContext context) async {
    final shouldDelete = await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          contentTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          content: Text('Delete \'${widget.item.name}\'?'),
          contentPadding: const EdgeInsets.all(20),
          backgroundColor: const Color.fromARGB(255, 34, 35, 36),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              style: TextButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 230, 229, 229),
              ),
              child: const Text('Cancel'),
            ),
            InkWell(
              onTap: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(232, 207, 46, 34),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.delete_outline),
                    Text(
                      'Delete',
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true || !context.mounted) {
      return;
    }

    final shopDb = ShopDatabase();
    final db = await shopDb.database;

    if (!context.mounted) {
      return;
    }

    final isDeleted = await db.delete(
      'items',
      where: 'id = ?',
      whereArgs: [widget.item.id],
    );

    if (!context.mounted) {
      return;
    }

    if (isDeleted == 1) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit \'${widget.item.name}\'',
          style: const TextStyle(fontSize: 25),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                color: Colors.red,
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                style: IconButton.styleFrom(
                  minimumSize: const Size(38, 38),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  deleteItem(context);
                },
                icon: const Icon(Icons.delete_outline),
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              ImageInput(onPickImage: _onPickImage, image: _image),
              const SizedBox(height: 15),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    NameInputField(onNameSaved: _onNameSaved, name: _name),
                    PriceModelDropdown(
                      onPriceModelSaved: _onPriceModelSaved,
                      priceModel: _priceModel,
                    ),
                    const SizedBox(height: 15),
                    ItemCategoryDropdown(
                      onItemCategorySaved: _onCategorySaved,
                      category: _itemCategory,
                    ),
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
