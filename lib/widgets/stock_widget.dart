import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/widgets/category_label.dart';

class StockWidget extends StatelessWidget {
  const StockWidget({super.key, required this.item});

  final Item item;
  final bool isMultipleStocks = true;

  @override
  Widget build(BuildContext context) {
    Widget quantityAndStock = Text(
      '20 L left',
      style: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w600,
        color: const Color.fromARGB(255, 229, 228, 230),
        fontSize: 15,
      ),
    );

    if (isMultipleStocks) {
      quantityAndStock = Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 3,
        children: [
          Text(
            '20 L left',
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w600,
              color: const Color.fromARGB(255, 229, 228, 230),
              fontSize: 15,
            ),
          ),
          Text(
            '2 stocks',
            style: GoogleFonts.plusJakartaSans(
              color: const Color(0xFFD3BFFF),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    }

    Widget itemDetails = Row(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              const BoxShadow(
                color: Colors.black26,
                offset: Offset(-3, 5),
                blurRadius: 10,
              ),
            ],
          ),
          child: Image.file(item.image, width: 75, height: 75),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: GoogleFonts.plusJakartaSans(
                  color: const Color(0xFFF2EEF4),
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              CategoryLabel(category: item.category),
            ],
          ),
        ),
        const SizedBox(width: 18),
        quantityAndStock,
      ],
    );

    Widget stockDetails = Column(
      children: [
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.sell_outlined,
                      size: 18,
                      color: Color(0xFFB9B3BD),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Retail Price',
                      style: GoogleFonts.plusJakartaSans(
                        color: const Color(0xFFB9B3BD),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Rs. 150',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFFF2EEF4),
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'per 1L',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFFB9B3BD),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: Color(0xFFB9B3BD),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Expires in',
                      style: GoogleFonts.plusJakartaSans(
                        color: const Color(0xFFB9B3BD),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Text(
                  '124 days',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFFF2EEF4),
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '2027/06/13',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFFB9B3BD),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        const Divider(color: Color(0x26FFFFFF), thickness: 1, height: 24),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.inventory_2_outlined,
                      size: 18,
                      color: Color(0xFFB9B3BD),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Wholesale price',
                      style: GoogleFonts.plusJakartaSans(
                        color: const Color(0xFFB9B3BD),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Rs. 125',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color.fromARGB(255, 217, 216, 218),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.download_outlined,
                      size: 18,
                      color: Color(0xFFB9B3BD),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Received date',
                      style: GoogleFonts.plusJakartaSans(
                        color: const Color(0xFFB9B3BD),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Text(
                  '2026/11/18',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color.fromARGB(255, 217, 216, 218),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );

    Widget multipleStockDetails = Container(
      padding: const EdgeInsets.only(left: 12),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: Color(0xFFD3BFFF), width: 3)),
      ),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Older, sell first',
                style: GoogleFonts.plusJakartaSans(
                  color: const Color(0xFFD3BFFF),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                '14.5 L left',
                style: GoogleFonts.plusJakartaSans(
                  color: const Color(0xFFD3BFFF),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          stockDetails,
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2B2F31),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          itemDetails,
          const SizedBox(height: 16),
          isMultipleStocks ? multipleStockDetails : stockDetails,
        ],
      ),
    );
  }
}
