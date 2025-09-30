import 'package:flutter/material.dart';
import '../ui/widgets/horizontal_items_list.dart';

/// Модель конфігурації для CategoryCard
class CategoryConfig {
  final String categoryName;
  final List<ListItem> items;
  final VoidCallback? onViewAll;
  final void Function(ListItem item)? onItemTap;
  final double itemHeight;
  final double itemWidth;
  final Widget? customContent;

  const CategoryConfig({
    required this.categoryName,
    required this.items,
    this.onViewAll,
    this.onItemTap,
    this.itemHeight = 120,
    this.itemWidth = 100,
    this.customContent,
  });

  /// Створити копію з оновленими значеннями
  CategoryConfig copyWith({
    String? categoryName,
    List<ListItem>? items,
    VoidCallback? onViewAll,
    void Function(ListItem item)? onItemTap,
    double? itemHeight,
    double? itemWidth,
    Widget? customContent,
  }) {
    return CategoryConfig(
      categoryName: categoryName ?? this.categoryName,
      items: items ?? this.items,
      onViewAll: onViewAll ?? this.onViewAll,
      onItemTap: onItemTap ?? this.onItemTap,
      itemHeight: itemHeight ?? this.itemHeight,
      itemWidth: itemWidth ?? this.itemWidth,
      customContent: customContent ?? this.customContent,
    );
  }
}

/// Стани для CategoryCubit
abstract class CategoryState {
  const CategoryState();
}

/// Початковий стан
class CategoryInitial extends CategoryState {}

/// Стан завантаження
class CategoryLoading extends CategoryState {}

/// Стан з даними категорій
class CategoryLoaded extends CategoryState {
  final List<CategoryConfig> categories;

  const CategoryLoaded(this.categories);
}

/// Стан помилки
class CategoryError extends CategoryState {
  final String message;

  const CategoryError(this.message);
}
