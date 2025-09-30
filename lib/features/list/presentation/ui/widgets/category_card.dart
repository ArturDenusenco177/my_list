import 'package:flutter/material.dart';
import 'category_header.dart';
import 'horizontal_items_list.dart';
import '../../cubit/category_state.dart';

/// Карточка з налаштовуваною назвою та горизонтальним списком тайтлів
class CategoryCard extends StatelessWidget {
  /// Конфігурація категорії
  final CategoryConfig config;

  const CategoryCard({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoryHeader(
              categoryName: config.categoryName,
              itemCount: config.items.length,
              onViewAll: config.onViewAll,
            ),
            const SizedBox(height: 16),
            // Використовувати кастомний контент або стандартний горизонтальний список
            config.customContent ??
                HorizontalItemsList(
                  items: config.items,
                  onItemTap: config.onItemTap,
                  itemHeight: config.itemHeight,
                  itemWidth: config.itemWidth,
                ),
          ],
        ),
      ),
    );
  }
}
