/// Стан для FilterCubit
abstract class FilterState {
  const FilterState();
}

/// Початковий стан
class FilterInitial extends FilterState {}

/// Стан завантаження
class FilterLoading extends FilterState {}

/// Стан з даними фільтрів
class FilterLoaded extends FilterState {
  final String selectedFilter;
  final List<String> filterOptions;

  const FilterLoaded({
    required this.selectedFilter,
    required this.filterOptions,
  });

  /// Створити копію з оновленими значеннями
  FilterLoaded copyWith({String? selectedFilter, List<String>? filterOptions}) {
    return FilterLoaded(
      selectedFilter: selectedFilter ?? this.selectedFilter,
      filterOptions: filterOptions ?? this.filterOptions,
    );
  }
}

/// Стан помилки
class FilterError extends FilterState {
  final String message;

  const FilterError(this.message);
}
