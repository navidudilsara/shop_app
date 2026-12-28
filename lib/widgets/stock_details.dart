import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/stock.dart';

class StockDetails extends StatelessWidget {
  const StockDetails({
    super.key,
    required this.stock,
    required this.perPriceText,
    required this.isExpired,
    required this.daysToExpire,
  });

  final Stock stock;
  final String perPriceText;
  final bool isExpired;
  final int daysToExpire;

  @override
  Widget build(BuildContext context) {
    return Column(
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
                  'Rs. ${stock.retailPrice}',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFFF2EEF4),
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'per $perPriceText',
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
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Icon(
                      daysToExpire > 0
                          ? Icons.calendar_today_outlined
                          : Icons.warning_amber_rounded,
                      size: 18,
                      color: daysToExpire > 20
                          ? const Color(0xFFB9B3BD)
                          : daysToExpire > 7
                          ? const Color(0xFFFFE27A)
                          : daysToExpire > 0
                          ? const Color(0xFFFFA866)
                          : const Color(0xFFFF6B6B),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      isExpired ? 'Expired' : 'Expires in',
                      style: GoogleFonts.plusJakartaSans(
                        color: daysToExpire > 20
                            ? const Color(0xFFB9B3BD)
                            : daysToExpire > 7
                            ? const Color(0xFFFFE27A)
                            : daysToExpire > 0
                            ? const Color(0xFFFFA866)
                            : const Color(0xFFFF6B6B),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Text(
                  daysToExpire == 0
                      ? 'Today'
                      : daysToExpire == -1
                      ? 'Yesterday'
                      : isExpired
                      ? '${daysToExpire.abs()} days ago'
                      : '$daysToExpire days',
                  style: GoogleFonts.plusJakartaSans(
                    color: daysToExpire > 20
                        ? const Color(0xFF9BE3B4)
                        : daysToExpire > 7
                        ? const Color(0xFFFFE27A)
                        : daysToExpire > 0
                        ? const Color(0xFFFFA866)
                        : const Color(0xFFFF6B6B),
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${stock.expireDate.year}/${stock.expireDate.month}/${stock.expireDate.day}',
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
                  'Rs. ${stock.wholesalePrice}',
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
              crossAxisAlignment: CrossAxisAlignment.end,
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
                  '${stock.receivedDate.year}/${stock.receivedDate.month}/${stock.receivedDate.day}',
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
  }
}
