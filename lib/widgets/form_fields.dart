import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/item.dart';

class NameInputField extends StatelessWidget {
  const NameInputField({super.key});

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
            style: GoogleFonts.plusJakartaSans(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'e.g:- Brown Sugar',
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
              filled: true,
              fillColor: const Color(0xFF3D3D3D),
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PriceModelDropdown extends StatefulWidget {
  const PriceModelDropdown({super.key});

  @override
  State<PriceModelDropdown> createState() => _PriceModelDropdownState();
}

class _PriceModelDropdownState extends State<PriceModelDropdown> {
  PriceModel _selectedPriceModel = PriceModel.unit;

  @override
  Widget build(BuildContext context) {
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
            dropdownColor: const Color(0xFF3D3D3D),
            borderRadius: BorderRadius.circular(10),
            decoration: InputDecoration(
              hintText: 'e.g:- Brown Sugar',
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
              filled: true,
              fillColor: const Color(0xFF3D3D3D),
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
            ),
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

class WholesaleInputField extends StatelessWidget {
  const WholesaleInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Wholesale Price',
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
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              prefixIcon: const Padding(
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
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
              filled: true,
              fillColor: const Color(0xFF3D3D3D),
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class RetailInputField extends StatelessWidget {
  const RetailInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            'Retail Price',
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
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              prefixIcon: const Padding(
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
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
              filled: true,
              fillColor: const Color(0xFF3D3D3D),
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ExpireDatePicker extends StatelessWidget {
  const ExpireDatePicker({super.key});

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
            style: GoogleFonts.inter(
              color: const Color.fromARGB(255, 211, 211, 211),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              suffixIcon: const Icon(Icons.calendar_month_rounded),
              hintText: '12 Dec, 2026',
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(110, 255, 255, 255),
              ),
              filled: true,
              fillColor: const Color(0xFF3D3D3D),
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                borderSide: BorderSide(
                  color: const Color(0xFF888888).withValues(alpha: 0.65),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
