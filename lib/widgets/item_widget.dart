import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/models/categories.dart';
import 'package:shop_app/models/item.dart';
import 'package:shop_app/screens/add_stock_screen.dart';
import 'package:shop_app/screens/item_edit_screen.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    super.key,
    required this.item,
    required this.updateItemsScreen,
  });

  final Item item;
  final void Function() updateItemsScreen;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GestureDetector(
        onLongPress: () {
          HapticFeedback.lightImpact();
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => AddStockScreen(item: item)),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: const Color.fromARGB(255, 45, 48, 48),
            border: BoxBorder.all(color: const Color.fromARGB(255, 46, 68, 75)),
            boxShadow: [
              const BoxShadow(
                color: Colors.black38,
                offset: Offset(-3, 5),
                spreadRadius: 1,
                blurRadius: 6,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(22),
                      child: Image.file(item.image, fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(22),
                          topRight: Radius.circular(22),
                        ),
                        gradient: LinearGradient(
                          begin: AlignmentGeometry.topCenter,
                          end: AlignmentGeometry.bottomCenter,
                          colors: [Colors.black45, Colors.transparent],
                        ),
                      ),
                      child: const SizedBox(height: 15),
                    ),
                  ),
                  Positioned(
                    top: 15,
                    left: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color.fromARGB(183, 38, 41, 43),
                        border: Border.all(
                          color: const Color.fromARGB(78, 213, 215, 216),
                        ),
                      ),
                      child: Text(
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        item.priceModel.name.toUpperCase(),
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromARGB(255, 208, 216, 223),
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 15,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: const Color.fromARGB(183, 38, 41, 43),
                        border: Border.all(
                          color: const Color.fromARGB(78, 213, 215, 216),
                        ),
                        boxShadow: [
                          const BoxShadow(
                            color: Colors.black38,
                            offset: Offset(-3, 3),
                            spreadRadius: 0,
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: InkWell(
                        onTap: () async {
                          final isDeleted = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (ctx) {
                                return ItemEditScreen(item: item);
                              },
                            ),
                          );

                          if (isDeleted == true) {
                            updateItemsScreen();
                          }
                        },
                        child: const Icon(
                          Icons.edit_outlined,
                          color: Color.fromARGB(255, 208, 216, 223),
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 0, 20, 20),
                child: Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFEAE7F2),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromARGB(183, 74, 77, 78),
                        border: Border.all(
                          color: const Color.fromARGB(78, 154, 155, 156),
                        ),
                      ),
                      child: Row(
                        spacing: 4,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Categories.categoryIconList[item.category],
                            color: const Color.fromARGB(200, 208, 216, 223),
                            size: 16,
                          ),
                          Text(
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            item.category.name.toUpperCase(),
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: const Color.fromARGB(200, 208, 216, 223),
                              height: 1,
                            ),
                          ),
                        ],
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
