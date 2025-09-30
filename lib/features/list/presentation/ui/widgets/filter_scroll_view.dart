import 'package:flutter/material.dart';

/// Віджет горизонтального скролу з фільтрами
class FilterScrollView extends StatefulWidget {
  /// Поточний вибраний фільтр
  final String selectedFilter;

  /// Список доступних фільтрів
  final List<String> filterOptions;

  /// Колбек при зміні фільтру
  final void Function(String filter) onFilterChanged;

  /// Колбек при додаванні нового фільтру
  final void Function(String newFilter) onFilterAdded;

  const FilterScrollView({
    super.key,
    required this.selectedFilter,
    required this.filterOptions,
    required this.onFilterChanged,
    required this.onFilterAdded,
  });

  @override
  State<FilterScrollView> createState() => _FilterScrollViewState();
}

class _FilterScrollViewState extends State<FilterScrollView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          // Горизонтальний скрол з фільтрами
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.filterOptions.length,
              itemBuilder: (context, index) {
                final filter = widget.filterOptions[index];
                final isSelected = widget.selectedFilter == filter;

                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: _FilterChip(
                    filter: filter,
                    isSelected: isSelected,
                    onTap: () => _onFilterTap(filter),
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 8),

          // Кнопка створення власного фільтру
          _CreateFilterButton(onTap: () => _showCreateFilterDialog()),
        ],
      ),
    );
  }

  /// Обробка натискання на фільтр
  void _onFilterTap(String filter) {
    widget.onFilterChanged(filter);

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Фільтр: $filter'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  /// Діалог для створення власного фільтру
  void _showCreateFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String newFilter = '';

        return AlertDialog(
          title: const Text('Створити фільтр'),
          content: TextField(
            onChanged: (value) {
              newFilter = value;
            },
            decoration: const InputDecoration(
              hintText: 'Введіть назву фільтру...',
              border: OutlineInputBorder(),
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Скасувати'),
            ),
            TextButton(
              onPressed: () {
                if (newFilter.trim().isNotEmpty) {
                  widget.onFilterAdded(newFilter.trim());
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Додано фільтр: ${newFilter.trim()}'),
                    ),
                  );
                }
              },
              child: const Text('Додати'),
            ),
          ],
        );
      },
    );
  }
}

/// Чип для окремого фільтру
class _FilterChip extends StatelessWidget {
  final String filter;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.filter,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Текст фільтру
            Text(
              filter,
              style: TextStyle(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),

            // Рисочка фіксованої ширини
            Container(
              width: 24, // Фіксована ширина приблизно як "All"
              height: 2,
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Квадратна кнопка для створення власного фільтру
class _CreateFilterButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CreateFilterButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 25,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Center(
          child: Icon(Icons.add, color: Colors.grey[600], size: 20),
        ),
      ),
    );
  }
}
