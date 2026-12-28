import 'dart:io';

import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart%20';
import 'package:shop_app/models/item.dart';
import 'package:path/path.dart' as path;

class ImageInput extends StatefulWidget {
  const ImageInput({super.key, required this.onPickImage, this.image});

  final void Function(File) onPickImage;
  final File? image;

  @override
  State<ImageInput> createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  File? _image;
  bool hasPickedImage = false;

  @override
  void initState() {
    super.initState();
    if (widget.image == null) {
      return;
    }
    _image = widget.image;
    hasPickedImage = true;
  }

  void _pickImage() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 1080,
      maxWidth: 1080,
      imageQuality: 75,
    );

    if (pickedImage == null || !context.mounted) {
      return;
    }

    final croppedImage = await ImageCropper().cropImage(
      sourcePath: pickedImage.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(toolbarTitle: 'Crop Image', lockAspectRatio: true),
      ],
    );

    final appDir = await getApplicationDocumentsDirectory();
    final imageDir = Directory(path.join(appDir.path, 'images'));
    if (!(await imageDir.exists())) {
      await imageDir.create(recursive: true);
    }

    if (croppedImage == null) {
      return;
    }

    final croppedImageFile = File(croppedImage.path);

    if (!await croppedImageFile.exists() ||
        await croppedImageFile.length() == 0) {
      return;
    }

    final ext = path.extension(croppedImageFile.path).isNotEmpty
        ? path.extension(croppedImageFile.path)
        : '.jpg';

    final imagePath = path.join(
      imageDir.path,
      '${DateTime.now().millisecondsSinceEpoch}$ext',
    );

    final savedImage = await croppedImageFile.copy(imagePath);

    setState(() {
      hasPickedImage = true;
      _image = savedImage;
      widget.onPickImage(_image!);
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
      child: TextButton.icon(
        onPressed: _pickImage,
        label: const Text(
          'Upload Image',
          style: TextStyle(
            color: Color.fromARGB(255, 226, 226, 226),
            fontSize: 15,
          ),
        ),
        icon: const Icon(
          Icons.add_photo_alternate_outlined,
          size: 20,
          color: Color.fromARGB(255, 226, 226, 226),
        ),
        style: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            Color.fromARGB(199, 56, 87, 173),
          ),
        ),
      ),
    );

    if (_image != null) {
      content = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _pickImage,
        child: Image.file(_image!),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 10),
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color.fromARGB(131, 65, 55, 55),
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            border: Border.all(
              color: const Color.fromARGB(126, 107, 105, 105),
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(9),
            child: content,
          ),
        ),
      ),
    );
  }
}

class NameInputField extends StatelessWidget {
  const NameInputField({super.key, required this.onNameSaved, this.name});

  final Function(String?) onNameSaved;
  final String? name;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Item Name',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TextFormField(
            initialValue: name,
            textCapitalization: TextCapitalization.words,
            maxLength: 30,
            onSaved: onNameSaved,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  value.trim().length <= 1 ||
                  value.trim().length > 50) {
                return 'Must be between 1 and 30 characters.';
              }
              return null;
            },
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: const InputDecoration(
              hintText: 'e.g:- Brown Sugar',
              hintStyle: TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PriceModelDropdown extends StatefulWidget {
  const PriceModelDropdown({
    super.key,
    required this.onPriceModelSaved,
    this.priceModel,
  });

  final Function(PriceModel?) onPriceModelSaved;
  final PriceModel? priceModel;

  @override
  State<PriceModelDropdown> createState() => _PriceModelDropdownState();
}

class _PriceModelDropdownState extends State<PriceModelDropdown> {
  PriceModel _selectedPriceModel = PriceModel.unit;

  @override
  Widget build(BuildContext context) {
    if (widget.priceModel != null) {
      _selectedPriceModel = widget.priceModel!;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Price Model',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: DropdownButtonFormField(
            onSaved: widget.onPriceModelSaved,
            dropdownColor: const Color(0xFF3D3D3D),
            borderRadius: BorderRadius.circular(10),
            items: [
              const DropdownMenuItem(
                value: PriceModel.unit,
                child: Text('Per Unit'),
              ),
              const DropdownMenuItem(
                value: PriceModel.weight,
                child: Text('Per Weight'),
              ),
              const DropdownMenuItem(
                value: PriceModel.volume,
                child: Text('Per Volume'),
              ),
              const DropdownMenuItem(
                value: PriceModel.fraction,
                child: Text('Per Fraction'),
              ),
            ],
            onChanged: (value) {
              _selectedPriceModel = value!;
            },
            initialValue: _selectedPriceModel,
          ),
        ),
      ],
    );
  }
}

class ItemCategoryDropdown extends StatefulWidget {
  const ItemCategoryDropdown({
    super.key,
    required this.onItemCategorySaved,
    this.category,
  });

  final Function(ItemCategory?) onItemCategorySaved;
  final ItemCategory? category;

  @override
  State<ItemCategoryDropdown> createState() => _ItemCategoryDropdownState();
}

class _ItemCategoryDropdownState extends State<ItemCategoryDropdown> {
  ItemCategory _selectedItemCategory = ItemCategory.vegetables;

  @override
  Widget build(BuildContext context) {
    if (widget.category != null) {
      _selectedItemCategory = widget.category!;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Category',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: DropdownButtonFormField(
            onSaved: widget.onItemCategorySaved,
            dropdownColor: const Color(0xFF3D3D3D),
            borderRadius: BorderRadius.circular(10),
            // decoration: const InputDecoration(
            //   hintText: 'e.g:- Brown Sugar',
            //   hintStyle: TextStyle(
            //     fontSize: 14,
            //     color: Color.fromARGB(110, 255, 255, 255),
            //   ),
            // ),
            items: [
              for (final itemCategory in ItemCategory.values)
                DropdownMenuItem(
                  value: itemCategory,
                  child: Text(
                    '${itemCategory.name[0].toUpperCase()}${itemCategory.name.substring(1)}',
                  ),
                ),
            ],
            onChanged: (value) {
              _selectedItemCategory = value!;
            },
            initialValue: _selectedItemCategory,
          ),
        ),
      ],
    );
  }
}

class QuantityInputField extends StatefulWidget {
  const QuantityInputField({super.key, required this.onQuantitySaved});

  final void Function(String?) onQuantitySaved;

  @override
  State<QuantityInputField> createState() => _QuantityInputFieldState();
}

class _QuantityInputFieldState extends State<QuantityInputField> {
  final _quantityController = TextEditingController(text: '0');

  @override
  void dispose() {
    super.dispose();
    _quantityController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Quantity',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: IconButton(
                    onPressed: () {
                      double? value = double.tryParse(_quantityController.text);
                      if (value == 0) {
                        return;
                      }
                      if (value == null || value.isNegative) {
                        _quantityController.text = '0';
                        return;
                      }
                      if (value % 1 != 0) {
                        _quantityController.text = value.truncate().toString();
                        return;
                      }
                      _quantityController.text = ((value - 1).round())
                          .toString();
                    },
                    icon: const Icon(Icons.remove, color: Color(0xFFE0F2FE)),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF243447),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        side: const BorderSide(
                          width: 1.5,
                          color: Color(0xFF4B6B88),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    maxLines: 1,
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    onSaved: widget.onQuantitySaved,
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          int.tryParse(value) == null ||
                          int.tryParse(value)! <= 0) {
                        return '';
                      }
                      return null;
                    },
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: const Color.fromARGB(255, 211, 211, 211),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: const InputDecoration(
                      errorStyle: TextStyle(height: 0, fontSize: 0),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                AspectRatio(
                  aspectRatio: 1,
                  child: IconButton(
                    onPressed: () {
                      double? value = double.tryParse(_quantityController.text);
                      if (value == null || value.isNegative) {
                        _quantityController.text = '0';
                        return;
                      }
                      if (value % 1 != 0) {
                        _quantityController.text = value.ceil().toString();
                        return;
                      }
                      _quantityController.text = ((value + 1).round())
                          .toString();
                    },
                    icon: const Icon(Icons.add, color: Color(0xFFE0F2FE)),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF243447),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        side: const BorderSide(
                          width: 1.5,
                          color: Color(0xFF4B6B88),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class WholesaleInputField extends StatelessWidget {
  const WholesaleInputField({
    super.key,
    required this.perPriceText,
    required this.onWholeSaleSaved,
  });

  final String perPriceText;
  final void Function(String?) onWholeSaleSaved;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Wholesale Price ($perPriceText)',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TextFormField(
            keyboardType: TextInputType.number,
            onSaved: onWholeSaleSaved,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  int.tryParse(value) == null ||
                  int.tryParse(value)! <= 0) {
                return 'Enter a valid price.';
              }
              return null;
            },
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: const InputDecoration(
              prefixIcon: Padding(
                padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(
                    'Rs.',
                    style: TextStyle(
                      color: Color.fromARGB(255, 211, 211, 211),
                      fontWeight: FontWeight.w600,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
              hintText: '100',
              hintStyle: TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class RetailInputField extends StatelessWidget {
  const RetailInputField({
    super.key,
    required this.onRetailPriceSaved,
    required this.perPriceText,
  });

  final String perPriceText;
  final void Function(String?) onRetailPriceSaved;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Retail Price ($perPriceText)',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TextFormField(
            keyboardType: TextInputType.number,
            onSaved: onRetailPriceSaved,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  int.tryParse(value) == null ||
                  int.tryParse(value)! <= 0) {
                return 'Enter a valid price.';
              }
              return null;
            },
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: const InputDecoration(
              prefixIcon: Padding(
                padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(
                    'Rs.',
                    style: TextStyle(
                      color: Color.fromARGB(255, 211, 211, 211),
                      fontWeight: FontWeight.w600,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
              hintText: '120',
              hintStyle: TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ExpireDatePicker extends StatefulWidget {
  const ExpireDatePicker({super.key, required this.onPickExpireDate});

  final void Function(DateTime?) onPickExpireDate;

  @override
  State<ExpireDatePicker> createState() => _ExpireDatePickerState();
}

class _ExpireDatePickerState extends State<ExpireDatePicker> {
  final now = DateTime.now();
  DateTime _expireDate = DateTime.now();
  bool _hasPickedExpireDate = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Expire Date',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TextFormField(
            onSaved: (value) {
              widget.onPickExpireDate(_expireDate);
            },
            validator: (value) {
              if (!_hasPickedExpireDate || value == null) {
                return 'Please pick a expire date.';
              }
              return null;
            },
            readOnly: true,
            onTap: () async {
              final today = DateTime(now.year, now.month, now.day);
              final date = await showDatePicker(
                context: context,
                firstDate: today,
                lastDate: DateTime(now.year + 10, now.month, now.day),
                initialDate: _expireDate,
              );
              if (date != null) {
                setState(() {
                  _expireDate = date;
                  _hasPickedExpireDate = true;
                });
              }
            },
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              suffixIcon: const Icon(Icons.calendar_month_rounded),
              hintText:
                  '${_expireDate.year}/${_expireDate.month}/${_expireDate.day}',
              hintStyle: TextStyle(
                fontSize: 14,
                color: _hasPickedExpireDate
                    ? const Color.fromARGB(255, 211, 211, 211)
                    : const Color.fromARGB(110, 255, 255, 255),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ReceivedDatePicker extends StatefulWidget {
  const ReceivedDatePicker({super.key, required this.onPickReceivedDate});

  final void Function(DateTime?) onPickReceivedDate;

  @override
  State<ReceivedDatePicker> createState() => _ReceivedDatePickerState();
}

class _ReceivedDatePickerState extends State<ReceivedDatePicker> {
  final now = DateTime.now();
  DateTime _receivedDate = DateTime.now();
  bool _hasPickedReceivedDate = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Received Date',
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TextFormField(
            onSaved: (value) {
              widget.onPickReceivedDate(_receivedDate);
            },
            validator: (value) {
              if (!_hasPickedReceivedDate || value == null) {
                return 'Please pick a received date.';
              }
              return null;
            },
            readOnly: true,
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                firstDate: DateTime(now.year - 1, now.month, now.day),
                lastDate: DateTime(now.year + 10, now.month, now.day),
                initialDate: _receivedDate,
              );
              if (date != null) {
                setState(() {
                  _receivedDate = date;
                  _hasPickedReceivedDate = true;
                });
              }
            },
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              suffixIcon: const Icon(Icons.calendar_month_rounded),
              hintText:
                  '${_receivedDate.year}/${_receivedDate.month}/${_receivedDate.day}',
              hintStyle: TextStyle(
                fontSize: 14,
                color: _hasPickedReceivedDate
                    ? const Color.fromARGB(255, 211, 211, 211)
                    : const Color.fromARGB(110, 255, 255, 255),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
