import 'package:flutter/material.dart';
import 'package:shop_app/models/categories.dart';
import 'package:shop_app/models/item.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onSelectCategory,
  });

  final ItemCategory? selectedCategory;
  final void Function(ItemCategory? category) onSelectCategory;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        scrollDirection: Axis.horizontal,
        itemCount: ItemCategory.values.length + 1,
        itemBuilder: (ctx, index) {
          bool isAll = (index == 0);
          final category = isAll ? null : ItemCategory.values[index - 1];
          final isSelected = (selectedCategory == category);
          final label = isAll
              ? 'All'
              : '${category!.name[0].toUpperCase()}${category.name.substring(1)}';
          final icon = isAll ? null : Categories.categoryIconList[category];

          return Padding(
            padding: const EdgeInsets.only(right: 5),
            child: ChoiceChip(
              label: Text(label),
              avatar: isAll ? null : Icon(icon),
              selected: isSelected,
              showCheckmark: false,
              selectedColor: const Color.fromARGB(153, 17, 100, 243),
              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.white
                    : const Color.fromARGB(255, 122, 175, 255),
              ),
              onSelected: (selected) {
                if (selected) {
                  onSelectCategory(category);
                }
              },
            ),
          );
        },
      ),
    );
  }
}
