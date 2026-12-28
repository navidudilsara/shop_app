import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/widgets/category_label.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2B2F31),
        border: BoxBorder.all(
          width: 1,
          color: const Color.fromARGB(255, 46, 68, 75),
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          const BoxShadow(
            color: Colors.black12,
            offset: Offset(-3, 3),
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      margin: const EdgeInsets.all(15),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(15),
              child: Image.file(
                item.image,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: GoogleFonts.plusJakartaSans(
                      color: const Color(0xFFF2EEF4),
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  CategoryLabel(category: item.category),
                  const SizedBox(height: 5),
                  Text(
                    'Sold by ${item.priceModel.name.toString()[0].toUpperCase() + item.priceModel.name.toString().substring(1).toLowerCase()}',
                    style: GoogleFonts.plusJakartaSans(
                      color: const Color.fromARGB(255, 182, 182, 182),
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
