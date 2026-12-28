import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/models/stock.dart';
import 'package:shop_app/widgets/category_label.dart';
import 'package:shop_app/widgets/stock_details.dart';

class StockWidget extends StatelessWidget {
  const StockWidget({super.key, required this.item, required this.stockList});

  final Item item;
  final List<Stock> stockList;

  int daysToExpire(DateTime expireDate) {
    DateTime today = DateTime.now();
    DateTime todayDate = DateTime(today.year, today.month, today.day);

    return expireDate.difference(todayDate).inDays;
  }

  bool isExpired(DateTime expireDate) {
    if (daysToExpire(expireDate).isNegative || daysToExpire(expireDate) == 0) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    List<Stock> availableStockList = stockList.where((stock) {
      return item.id == stock.item.id;
    }).toList();

    bool isMultipleStocks = false;

    if (availableStockList.length > 1) {
      isMultipleStocks = true;
    }

    availableStockList.sort((a, b) {
      return a.expireDate.compareTo(b.expireDate);
    });

    int totalQuantity = 0;

    for (final stock in availableStockList) {
      if (daysToExpire(stock.expireDate) > 0) {
        totalQuantity += stock.quantity;
      }
    }

    String? perPriceText;
    if (item.priceModel == PriceModel.unit) {
      perPriceText = 'item(s)';
    }
    if (item.priceModel == PriceModel.weight) {
      perPriceText = 'kg';
    }
    if (item.priceModel == PriceModel.volume) {
      perPriceText = 'L';
    }
    if (item.priceModel == PriceModel.fraction) {
      perPriceText = '1/1';
    }

    Widget quantityAndStock = Text(
      '$totalQuantity $perPriceText left',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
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
            '$totalQuantity $perPriceText left',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w600,
              color: const Color.fromARGB(255, 229, 228, 230),
              fontSize: 15,
            ),
          ),
          Text(
            '${availableStockList.length} stocks',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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

    Widget stockDetails = Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(
        color: const Color(0xFF353C3F),
        border: const Border(
          left: BorderSide(color: Color(0xFFD3BFFF), width: 3),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: StockDetails(
        stock: availableStockList[0],
        perPriceText: perPriceText!,
        isExpired: isExpired(availableStockList[0].expireDate),
        daysToExpire: daysToExpire(availableStockList[0].expireDate),
      ),
    );

    List<Widget>
    multipleStockDetails = List.generate(availableStockList.length, (index) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: BoxDecoration(
              color: const Color(0xFF353C3F),
              border: Border(
                left: BorderSide(
                  color: daysToExpire(availableStockList[index].expireDate) <= 0
                      ? const Color(0xFFFF6B6B)
                      : daysToExpire(availableStockList[index].expireDate) < 7
                      ? const Color(0xFFFFA866)
                      : index == 0
                      ? const Color(0xFFD3BFFF)
                      : const Color(0xFF7D8A90),
                  width: 3,
                ),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      daysToExpire(availableStockList[index].expireDate) < 1
                          ? 'Expired, do not sell'
                          : daysToExpire(availableStockList[index].expireDate) <
                                7
                          ? 'Expiring soon'
                          : index == 0
                          ? 'Older, sell first'
                          : 'Newer',
                      style: GoogleFonts.plusJakartaSans(
                        color:
                            daysToExpire(availableStockList[index].expireDate) <
                                1
                            ? const Color(0xFFFF6B6B)
                            : daysToExpire(
                                    availableStockList[index].expireDate,
                                  ) <
                                  7
                            ? const Color(0xFFFFA866)
                            : index == 0
                            ? const Color(0xFFD3BFFF)
                            : const Color(0xFF7D8A90),

                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${availableStockList[index].quantity} $perPriceText left',
                      style: GoogleFonts.plusJakartaSans(
                        decoration:
                            daysToExpire(
                                  availableStockList[index].expireDate,
                                ) <=
                                0
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationThickness: 2,
                        color: index == 0
                            ? const Color(0xFFD3BFFF)
                            : const Color(0xFF7D8A90),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                StockDetails(
                  stock: availableStockList[index],
                  perPriceText: perPriceText!,
                  isExpired: isExpired(availableStockList[index].expireDate),
                  daysToExpire: daysToExpire(
                    availableStockList[index].expireDate,
                  ),
                ),
              ],
            ),
          ),
          if (index + 1 != availableStockList.length)
            const SizedBox(height: 15),
        ],
      );
    });

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2B2F31),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          itemDetails,
          const SizedBox(height: 16),
          if (isMultipleStocks) ...multipleStockDetails else stockDetails,
        ],
      ),
    );
  }
}
