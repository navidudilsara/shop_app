import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/widgets/form_fields.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 10),
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(131, 65, 55, 55),
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    border: Border.all(
                      color: const Color.fromARGB(126, 107, 105, 105),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: TextButton.icon(
                      onPressed: () {},
                      label: const Text(
                        'Upload Image',
                        style: TextStyle(
                          color: Color.fromARGB(255, 201, 201, 201),
                          fontSize: 15,
                        ),
                      ),
                      icon: const Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 20,
                        color: Color.fromARGB(255, 201, 201, 201),
                      ),
                      style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          Color.fromARGB(200, 48, 63, 105),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Form(
              child: Column(
                spacing: 15,
                children: [
                  const NameInputField(),
                  const PriceModelDropdown(),
                  const Row(
                    children: [
                      Expanded(child: WholesaleInputField()),
                      SizedBox(width: 12),
                      Expanded(child: RetailInputField()),
                    ],
                  ),
                  const ExpireDatePicker(),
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
          ],
        ),
      ),
    );
  }
}
