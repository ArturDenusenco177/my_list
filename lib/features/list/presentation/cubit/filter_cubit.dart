import 'package:flutter_bloc/flutter_bloc.dart';
import 'filter_state.dart';

/// Cubit для управління станом фільтрів
class FilterCubit extends Cubit<FilterState> {
  FilterCubit() : super(FilterInitial());

  /// Початкові фільтри
  static const List<String> _defaultFilters = [
    'All',
    'Films',
    'Series',
    'Anime',
    'Dorames',
  ];

  /// Ініціалізація фільтрів
  void initializeFilters() {
    emit(
      FilterLoaded(
        selectedFilter: _defaultFilters.first,
        filterOptions: List.from(_defaultFilters),
      ),
    );
  }

  /// Вибір фільтру
  void selectFilter(String filter) {
    final currentState = state;
    if (currentState is FilterLoaded) {
      emit(currentState.copyWith(selectedFilter: filter));
    }
  }

  /// Додавання нового фільтру
  void addFilter(String newFilter) {
    final currentState = state;
    if (currentState is FilterLoaded) {
      // Перевірка чи фільтр вже існує
      if (currentState.filterOptions.contains(newFilter)) {
        emit(FilterError('Фільтр "$newFilter" вже існує'));
        return;
      }

      // Додавання нового фільтру
      final updatedOptions = List<String>.from(currentState.filterOptions)
        ..add(newFilter);

      emit(
        currentState.copyWith(
          filterOptions: updatedOptions,
          selectedFilter: newFilter,
        ),
      );
    }
  }

  /// Видалення фільтру
  void removeFilter(String filter) {
    final currentState = state;
    if (currentState is FilterLoaded) {
      // Не дозволяємо видаляти базові фільтри
      if (_defaultFilters.contains(filter)) {
        emit(FilterError('Неможливо видалити базовий фільтр "$filter"'));
        return;
      }

      final updatedOptions = List<String>.from(currentState.filterOptions)
        ..remove(filter);

      // Якщо видаляємо активний фільтр, переключаємося на "All"
      final newSelectedFilter = currentState.selectedFilter == filter
          ? _defaultFilters.first
          : currentState.selectedFilter;

      emit(
        currentState.copyWith(
          filterOptions: updatedOptions,
          selectedFilter: newSelectedFilter,
        ),
      );
    }
  }

  /// Скидання до початкових фільтрів
  void resetFilters() {
    emit(
      FilterLoaded(
        selectedFilter: _defaultFilters.first,
        filterOptions: List.from(_defaultFilters),
      ),
    );
  }

  /// Отримання поточного вибраного фільтру
  String get currentFilter {
    final currentState = state;
    if (currentState is FilterLoaded) {
      return currentState.selectedFilter;
    }
    return _defaultFilters.first;
  }

  /// Отримання списку фільтрів
  List<String> get filterOptions {
    final currentState = state;
    if (currentState is FilterLoaded) {
      return currentState.filterOptions;
    }
    return List.from(_defaultFilters);
  }

  /// Перевірка чи фільтр є кастомним (не базовим)
  bool isCustomFilter(String filter) {
    return !_defaultFilters.contains(filter);
  }
}
