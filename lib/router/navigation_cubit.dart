import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'page_names.dart';

/// Enum для визначення індексів навігації
enum NavigationTab {
  community,
  events,
  list,
  search,
  profile;
}

/// Cubit для управління навігацією між екранами з підтримкою збереження стану
class NavigationCubit extends HydratedCubit<int> {
  /// Початковий екран - List (індекс 2)
  static const int _defaultTabIndex = 2; // NavigationTab.list.index
  
  /// Зберігаємо попередній індекс для анімації
  int _previousIndex = _defaultTabIndex;

  NavigationCubit() : super(_defaultTabIndex);

  /// Мапа відповідності шляхів до індексів табів
  static const Map<String, int> _pathToIndex = {
    ScreenNames.community: 0, // NavigationTab.community.index
    ScreenNames.events: 1, // NavigationTab.events.index
    ScreenNames.list: 2, // NavigationTab.list.index
    ScreenNames.search: 3, // NavigationTab.search.index
    ScreenNames.profile: 4, // NavigationTab.profile.index
  };

  /// Оновлює поточний індекс навігації
  void updateIndex(int index) {
    if (index >= 0 && index < NavigationTab.values.length) {
      emit(index);
    }
  }

  /// Оновлює навігацію за назвою екрану
  void updateByScreenName(String screenName) {
    final index = _pathToIndex[screenName];
    if (index != null) {
      emit(index);
    }
  }

  /// Повертає поточний таб як enum
  NavigationTab get currentTab {
    return NavigationTab.values[state.clamp(
      0,
      NavigationTab.values.length - 1,
    )];
  }

  /// Перевіряє чи є заданий індекс валідним
  bool isValidIndex(int index) {
    return index >= 0 && index < NavigationTab.values.length;
  }

  /// Створює анімацію переходу "як у книжці"
  Widget buildBookPageTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
    String currentScreenName,
  ) {
    final newIndex = _pathToIndex[currentScreenName] ?? _defaultTabIndex;
    final currentIndex = _previousIndex;

    // Оновлюємо попередній індекс для наступного переходу
    _previousIndex = newIndex;
    
    // Також оновлюємо стан cubit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state != newIndex) {
        emit(newIndex);
      }
    });

    // Визначаємо напрямок анімації
    final slideOffset = newIndex > currentIndex
        ? const Offset(1.0, 0.0) // Рух вправо -> анімація з права
        : const Offset(-1.0, 0.0); // Рух вліво -> анімація з ліва

    return SlideTransition(
      position: animation.drive(
        Tween(
          begin: slideOffset,
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut)),
      ),
      child: child,
    );
  }

  @override
  int? fromJson(Map<String, dynamic> json) {
    final index = json['selectedIndex'] as int?;
    return (index != null && isValidIndex(index)) ? index : _defaultTabIndex;
  }

  @override
  Map<String, dynamic>? toJson(int state) {
    return {'selectedIndex': state};
  }
}
