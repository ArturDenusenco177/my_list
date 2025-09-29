import 'package:flutter/material.dart';

/// Модель для елементу списку
class ListItem {
  final String title;
  final String? imageUrl;
  final Color? color;
  final IconData? icon;

  const ListItem({required this.title, this.imageUrl, this.color, this.icon});
}

/// Карточка з налаштовуваною назвою та горизонтальним списком тайтлів
class CategoryCard extends StatelessWidget {
  /// Назва категорії
  final String categoryName;

  /// Список елементів для відображення
  final List<ListItem> items;

  /// Колбек при натисканні "View All"
  final VoidCallback? onViewAll;

  /// Колбек при натисканні на конкретний елемент
  final void Function(ListItem item)? onItemTap;

  /// Висота карточок елементів
  final double itemHeight;

  /// Ширина карточок елементів
  final double itemWidth;

  const CategoryCard({
    super.key,
    required this.categoryName,
    required this.items,
    this.onViewAll,
    this.onItemTap,
    this.itemHeight = 120,
    this.itemWidth = 100,
  });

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
            _buildHeaderWithViewAll(context),
            const SizedBox(height: 16),
            _buildItemsList(),
          ],
        ),
      ),
    );
  }

  /// Заголовок з назвою, підрахунком ліворуч та View All справа по центру
  Widget _buildHeaderWithViewAll(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Ліва частина: назва та підрахунок один під одним
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                categoryName,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                '${items.length} items',
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
        // Права частина: View All кнопка по центру
        if (onViewAll != null)
          InkWell(
            onTap: onViewAll,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View All',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: Theme.of(context).primaryColor,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  /// Горизонтальний список елементів
  Widget _buildItemsList() {
    if (items.isEmpty) {
      return Container(
        height: itemHeight,
        child: const Center(
          child: Text('Немає елементів', style: TextStyle(color: Colors.grey)),
        ),
      );
    }

    return SizedBox(
      height: itemHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return _buildItemCard(item);
        },
      ),
    );
  }

  /// Карточка окремого елемента
  Widget _buildItemCard(ListItem item) {
    return Container(
      width: itemWidth,
      margin: const EdgeInsets.only(right: 12),
      child: InkWell(
        onTap: () => onItemTap?.call(item),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          decoration: BoxDecoration(
            color: item.color ?? Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (item.imageUrl != null)
                Expanded(
                  flex: 2,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                    child: Image.network(
                      item.imageUrl!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildPlaceholder(item);
                      },
                    ),
                  ),
                )
              else
                Expanded(flex: 2, child: _buildPlaceholder(item)),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Заглушка для відображення коли немає картинки
  Widget _buildPlaceholder(ListItem item) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: item.color ?? Colors.grey[200],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
      ),
      child: Icon(item.icon ?? Icons.image, size: 40, color: Colors.grey[400]),
    );
  }
}
