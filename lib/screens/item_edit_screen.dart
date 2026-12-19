import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/databases/shop_database.dart';
import 'package:shop_app/models/item.dart';

class ItemEditScreen extends StatelessWidget {
  const ItemEditScreen({super.key, required this.item});

  final Item item;

  void deleteItem(BuildContext context) async {
    final shouldDelete = await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          contentTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          content: Text('Delete \'${item.name}\'?'),
          contentPadding: const EdgeInsets.all(20),
          backgroundColor: const Color.fromARGB(255, 34, 35, 36),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              style: TextButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 230, 229, 229),
              ),
              child: const Text('Cancel'),
            ),
            InkWell(
              onTap: () {
                deleteItem(context);
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(232, 207, 46, 34),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.delete_outline),
                    Text(
                      'Delete',
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true || !context.mounted) {
      return;
    }

    final shopDb = ShopDatabase();
    final db = await shopDb.database;

    if (!context.mounted) {
      return;
    }

    print(item.id);

    final isDeleted = await db.delete(
      'items',
      where: 'id = ?',
      whereArgs: [item.id],
    );

    if (!context.mounted) {
      return;
    }

    if (isDeleted == 1) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit \'${item.name}\'',
          style: const TextStyle(fontSize: 25),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                color: Colors.red,
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                style: IconButton.styleFrom(
                  minimumSize: const Size(38, 38),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  deleteItem(context);
                },
                icon: const Icon(Icons.delete_outline),
              ),
            ),
          ),
        ],
      ),
      body: const Center(child: Text('Edit')),
    );
  }
}
