import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'category_state.dart';
import '../ui/widgets/horizontal_items_list.dart';

/// Cubit для управління станом категорій
class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());

  /// Ініціалізація категорій з даними
  void initializeCategories(BuildContext context) {
    emit(CategoryLoading());

    try {
      final categories = [
        CategoryConfig(
          categoryName: 'Want to watched',
          items: _getFavoriteItems(),
          onViewAll: () => _showSnackBar(context, 'Viewing all Favorite items'),
          onItemTap: (item) =>
              _showSnackBar(context, 'Tapped on: ${item.title}'),
        ),
        CategoryConfig(
          categoryName: 'Favorites',
          items: _getInProgressItems(),
          onViewAll: () =>
              _showSnackBar(context, 'Viewing all In Progress items'),
          onItemTap: (item) =>
              _showSnackBar(context, 'Tapped on: ${item.title}'),
        ),
        CategoryConfig(
          categoryName: 'Watched',
          items: _getPlannedItems(),
          onViewAll: () => _showSnackBar(context, 'Viewing all Planned items'),
          onItemTap: (item) =>
              _showSnackBar(context, 'Tapped on: ${item.title}'),
        ),
        CategoryConfig(
          categoryName: 'Dropped',
          items: _getPostponedItems(),
          onViewAll: () =>
              _showSnackBar(context, 'Viewing all Postponed items'),
          onItemTap: (item) =>
              _showSnackBar(context, 'Tapped on: ${item.title}'),
        ),
      ];

      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError('Помилка завантаження категорій: $e'));
    }
  }

  /// Оновлення конкретної категорії
  void updateCategory(int index, CategoryConfig newConfig) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      final updatedCategories = List<CategoryConfig>.from(
        currentState.categories,
      );
      if (index >= 0 && index < updatedCategories.length) {
        updatedCategories[index] = newConfig;
        emit(CategoryLoaded(updatedCategories));
      }
    }
  }

  /// Додавання нової категорії
  void addCategory(CategoryConfig categoryConfig) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      final updatedCategories = List<CategoryConfig>.from(
        currentState.categories,
      )..add(categoryConfig);
      emit(CategoryLoaded(updatedCategories));
    }
  }

  /// Видалення категорії
  void removeCategory(int index) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      final updatedCategories = List<CategoryConfig>.from(
        currentState.categories,
      );
      if (index >= 0 && index < updatedCategories.length) {
        updatedCategories.removeAt(index);
        emit(CategoryLoaded(updatedCategories));
      }
    }
  }

  /// Додавання елементу до категорії
  void addItemToCategory(int categoryIndex, ListItem item) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      final categories = List<CategoryConfig>.from(currentState.categories);
      if (categoryIndex >= 0 && categoryIndex < categories.length) {
        final category = categories[categoryIndex];
        final updatedItems = List<ListItem>.from(category.items)..add(item);
        categories[categoryIndex] = category.copyWith(items: updatedItems);
        emit(CategoryLoaded(categories));
      }
    }
  }

  /// Видалення елементу з категорії
  void removeItemFromCategory(int categoryIndex, int itemIndex) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      final categories = List<CategoryConfig>.from(currentState.categories);
      if (categoryIndex >= 0 && categoryIndex < categories.length) {
        final category = categories[categoryIndex];
        final updatedItems = List<ListItem>.from(category.items);
        if (itemIndex >= 0 && itemIndex < updatedItems.length) {
          updatedItems.removeAt(itemIndex);
          categories[categoryIndex] = category.copyWith(items: updatedItems);
          emit(CategoryLoaded(categories));
        }
      }
    }
  }

  /// Допоміжний метод для показу SnackBar
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // Методи для отримання тестових даних (можна винести в окремий сервіс)
  List<ListItem> _getInProgressItems() {
    return [
      const ListItem(
        title: 'Learning Flutter',
        color: Colors.blue,
        icon: Icons.school,
      ),
      const ListItem(
        title: 'Mobile App Project',
        color: Colors.indigo,
        icon: Icons.phone_android,
      ),
      const ListItem(
        title: 'Reading Clean Code',
        color: Colors.cyan,
        icon: Icons.book,
      ),
      const ListItem(
        title: 'Fitness Training',
        color: Colors.green,
        icon: Icons.fitness_center,
      ),
    ];
  }

  List<ListItem> _getPlannedItems() {
    return [
      const ListItem(
        title: 'Learn React Native',
        color: Colors.purple,
        icon: Icons.code,
      ),
      const ListItem(
        title: 'Visit Tokyo',
        color: Colors.pink,
        icon: Icons.flight,
      ),
      const ListItem(
        title: 'Start Yoga Classes',
        color: Colors.lightGreen,
        icon: Icons.self_improvement,
      ),
      const ListItem(
        title: 'Buy New Laptop',
        color: Colors.amber,
        icon: Icons.laptop,
      ),
      const ListItem(
        title: 'Learn Guitar',
        color: Colors.deepOrange,
        icon: Icons.music_note,
      ),
    ];
  }

  List<ListItem> _getPostponedItems() {
    return [
      const ListItem(
        title: 'Home Renovation',
        color: Colors.grey,
        icon: Icons.home_repair_service,
      ),
      const ListItem(
        title: 'Learn Spanish',
        color: Colors.blueGrey,
        icon: Icons.language,
      ),
      const ListItem(
        title: 'Photography Course',
        color: Colors.brown,
        icon: Icons.camera_alt,
      ),
    ];
  }

  List<ListItem> _getFavoriteItems() {
    return [
      const ListItem(
        title: 'Flutter Development',
        color: Colors.red,
        icon: Icons.favorite,
      ),
      const ListItem(
        title: 'Travel Photography',
        color: Colors.pinkAccent,
        icon: Icons.camera,
      ),
      const ListItem(
        title: 'Coffee Brewing',
        color: Colors.brown,
        icon: Icons.local_cafe,
      ),
      const ListItem(
        title: 'Mountain Hiking',
        color: Colors.deepPurple,
        icon: Icons.terrain,
      ),
      const ListItem(
        title: 'Music Production',
        color: Colors.orange,
        icon: Icons.audiotrack,
      ),
    ];
  }
}
