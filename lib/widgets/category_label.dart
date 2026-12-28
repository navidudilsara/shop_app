import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/categories.dart';
import 'package:shop_app/models/item.dart';

class CategoryLabel extends StatelessWidget {
  const CategoryLabel({super.key, required this.category});

  final ItemCategory category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(99, 74, 77, 78),
        border: Border.all(color: const Color.fromARGB(78, 154, 155, 156)),
      ),
      child: Row(
        spacing: 4,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Categories.categoryIconList[category],
            color: const Color.fromARGB(230, 208, 216, 223),
            size: 16,
          ),
          Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            category.name.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: const Color.fromARGB(230, 208, 216, 223),
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
