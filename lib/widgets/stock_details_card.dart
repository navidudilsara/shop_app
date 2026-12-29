import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/stock.dart';

class StockDetailsCard extends StatefulWidget {
  const StockDetailsCard({
    super.key,
    required this.index,
    required this.listLength,
    required this.stock,
    required this.perPriceText,
    required this.isExpired,
    required this.daysToExpire,
  });

  final int index;
  final int listLength;
  final Stock stock;
  final String perPriceText;
  final bool isExpired;
  final int daysToExpire;

  @override
  State<StockDetailsCard> createState() => _StockDetailsCardState();
}

class _StockDetailsCardState extends State<StockDetailsCard> {
  bool _isOverlayVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                setState(() {
                  _isOverlayVisible = true;
                });
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF353C3F),
                  border: Border(
                    left: BorderSide(
                      color: widget.daysToExpire <= 0
                          ? const Color(0xFFFF6B6B)
                          : widget.daysToExpire < 7
                          ? const Color(0xFFFFA866)
                          : widget.index == 0
                          ? const Color(0xFFD3BFFF)
                          : const Color(0xFF7D8A90),
                      width: 3,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.black12,
                      offset: Offset(-3, 5),
                      spreadRadius: 3,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.listLength > 1)
                      Row(
                        children: [
                          Text(
                            widget.daysToExpire < 1
                                ? 'Expired, do not sell'
                                : widget.daysToExpire < 7
                                ? 'Expiring soon'
                                : widget.index == 0
                                ? 'Older, sell first'
                                : 'Newer',
                            style: GoogleFonts.plusJakartaSans(
                              color: widget.daysToExpire < 1
                                  ? const Color(0xFFFF6B6B)
                                  : widget.daysToExpire < 7
                                  ? const Color(0xFFFFA866)
                                  : widget.index == 0
                                  ? const Color(0xFFD3BFFF)
                                  : const Color(0xFF7D8A90),

                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${widget.stock.quantity} ${widget.perPriceText} left',
                            style: GoogleFonts.plusJakartaSans(
                              decoration: widget.daysToExpire <= 0
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationThickness: 2,
                              color: widget.index == 0
                                  ? const Color(0xFFD3BFFF)
                                  : const Color(0xFF7D8A90),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    Column(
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
                                  'Rs. ${widget.stock.retailPrice}',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: const Color(0xFFF2EEF4),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'per ${widget.perPriceText}',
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
                                      widget.daysToExpire > 0
                                          ? Icons.calendar_today_outlined
                                          : Icons.warning_amber_rounded,
                                      size: 18,
                                      color: widget.daysToExpire > 20
                                          ? const Color(0xFFB9B3BD)
                                          : widget.daysToExpire > 7
                                          ? const Color(0xFFFFE27A)
                                          : widget.daysToExpire > 0
                                          ? const Color(0xFFFFA866)
                                          : const Color(0xFFFF6B6B),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      widget.isExpired
                                          ? 'Expired'
                                          : 'Expires in',
                                      style: GoogleFonts.plusJakartaSans(
                                        color: widget.daysToExpire > 20
                                            ? const Color(0xFFB9B3BD)
                                            : widget.daysToExpire > 7
                                            ? const Color(0xFFFFE27A)
                                            : widget.daysToExpire > 0
                                            ? const Color(0xFFFFA866)
                                            : const Color(0xFFFF6B6B),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  widget.daysToExpire == 0
                                      ? 'Today'
                                      : widget.daysToExpire == -1
                                      ? 'Yesterday'
                                      : widget.daysToExpire == 1
                                      ? '${widget.daysToExpire} day'
                                      : widget.isExpired
                                      ? '${widget.daysToExpire.abs()} days ago'
                                      : '${widget.daysToExpire} days',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: widget.daysToExpire > 20
                                        ? const Color(0xFF9BE3B4)
                                        : widget.daysToExpire > 7
                                        ? const Color(0xFFFFE27A)
                                        : widget.daysToExpire > 0
                                        ? const Color(0xFFFFA866)
                                        : const Color(0xFFFF6B6B),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${widget.stock.expireDate.year}/${widget.stock.expireDate.month}/${widget.stock.expireDate.day}',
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
                        const Divider(
                          color: Color(0x26FFFFFF),
                          thickness: 1,
                          height: 24,
                        ),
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
                                  'Rs. ${widget.stock.wholesalePrice}',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: const Color.fromARGB(
                                      255,
                                      217,
                                      216,
                                      218,
                                    ),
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
                                  '${widget.stock.receivedDate.year}/${widget.stock.receivedDate.month}/${widget.stock.receivedDate.day}',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: const Color.fromARGB(
                                      255,
                                      217,
                                      216,
                                      218,
                                    ),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Positioned.fill(
              child: IgnorePointer(
                ignoring: !_isOverlayVisible,
                child: ClipRRect(
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(12),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: _isOverlayVisible ? 5 : 0,
                      sigmaY: _isOverlayVisible ? 5 : 0,
                      tileMode: TileMode.clamp,
                    ),
                    child: AnimatedOpacity(
                      opacity: _isOverlayVisible ? 1 : 0,
                      duration: const Duration(milliseconds: 125),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {
                            _isOverlayVisible = false;
                          });
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black26,
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton.icon(
                                  onPressed: () {},
                                  label: Text(
                                    'Edit',
                                    style: GoogleFonts.plusJakartaSans(
                                      color: const Color(0xFF272423),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    size: 20,
                                    color: Color(0xFF272423),
                                  ),
                                  style: TextButton.styleFrom(
                                    padding:
                                        const EdgeInsetsDirectional.symmetric(
                                          vertical: 12,
                                          horizontal: 20,
                                        ),
                                    backgroundColor: const Color(0xFFEEEBF0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(12),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                TextButton.icon(
                                  onPressed: () {},
                                  label: Text(
                                    'Delete',
                                    style: GoogleFonts.plusJakartaSans(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                  style: TextButton.styleFrom(
                                    padding:
                                        const EdgeInsetsDirectional.symmetric(
                                          vertical: 12,
                                          horizontal: 20,
                                        ),
                                    backgroundColor: const Color(0xFFB3413A),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (widget.index + 1 != widget.listLength) const SizedBox(height: 15),
      ],
    );
  }
}
