import 'package:flutter/material.dart';
import 'category_header.dart';
import 'progress_item_widget.dart';

/// Карточка з прогресом перегляду тайтлів
class ProgressCard extends StatefulWidget {
  /// Назва секції прогресу
  final String categoryName;

  /// Список елементів з прогресом
  final List<ProgressItem> progressItems;

  /// Колбек при натисканні "View All"
  final VoidCallback? onViewAll;

  /// Колбек при натисканні на елемент
  final void Function(ProgressItem item)? onItemTap;

  /// Колбек при зміні прогресу елементу
  final void Function(ProgressItem item, int newEpisode)? onProgressChanged;

  const ProgressCard({
    super.key,
    required this.categoryName,
    required this.progressItems,
    this.onViewAll,
    this.onItemTap,
    this.onProgressChanged,
  });

  @override
  State<ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends State<ProgressCard> {
  late List<ProgressItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(widget.progressItems);
  }

  @override
  void didUpdateWidget(ProgressCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progressItems != widget.progressItems) {
      _items = List.from(widget.progressItems);
    }
  }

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
            // Заголовок такий самий як у CategoryCard
            CategoryHeader(
              categoryName: widget.categoryName,
              itemCount: _items.length,
              onViewAll: widget.onViewAll,
            ),
            const SizedBox(height: 16),
            
            // Вертикальний список елементів з прогресом
            _buildProgressList(),
          ],
        ),
      ),
    );
  }

  /// Список елементів з прогресом у вертикальному порядку
  Widget _buildProgressList() {
    if (_items.isEmpty) {
      return Container(
        height: 100,
        child: const Center(
          child: Text(
            'Немає елементів для відстеження',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    return Column(
      children: _items
          .take(2) // Показуємо тільки перші 2 елементи
          .map((item) => ProgressItemWidget(
                item: item,
                onTap: () => widget.onItemTap?.call(item),
                onIncrement: () => _updateProgress(item, item.currentEpisode + 1),
                onDecrement: () => _updateProgress(item, item.currentEpisode - 1),
              ))
          .toList(),
    );
  }

  /// Оновлення прогресу елементу
  void _updateProgress(ProgressItem item, int newEpisode) {
    if (newEpisode < 0 || newEpisode > item.totalEpisodes) return;

    setState(() {
      final index = _items.indexWhere((i) => i.title == item.title);
      if (index != -1) {
        _items[index] = item.copyWith(currentEpisode: newEpisode);
      }
    });

    // Повідомляємо про зміну прогресу
    widget.onProgressChanged?.call(item, newEpisode);

    // Показуємо SnackBar з оновленням
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    scaffoldMessenger.hideCurrentSnackBar();
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text(
          newEpisode > item.currentEpisode
              ? '${item.title}: Епізод ${newEpisode}'
              : '${item.title}: Повернуто до епізоду ${newEpisode}',
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}