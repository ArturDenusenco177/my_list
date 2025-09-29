import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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

  /// Константи для анімацій переходів
  static const Offset _slideFromRight = Offset(1.0, 0.0);
  static const Offset _slideFromLeft = Offset(-1.0, 0.0);
  static const Curve _animationCurve = Curves.easeInOut;

  /// Оновлює поточний індекс навігації з синхронізацією
  void updateIndex(int index) {
    if (isValidIndex(index) && state != index) {
      _previousIndex = state; // Зберігаємо попередній стан
      emit(index);
    }
  }

  /// Оновлює навігацію за назвою екрану
  void updateByScreenName(String screenName) {
    final index = _pathToIndex[screenName];
    if (index != null) updateIndex(index);
  }

  /// Перевіряє чи є заданий індекс валідним для навігації
  bool isValidIndex(int index) => index >= 0 && index < NavigationTab.values.length;

  /// Створює анімацію переходу "як у книжці"
  Widget buildBookPageTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
    String currentScreenName,
  ) {
    final newIndex = _getIndexByScreenName(currentScreenName);
    final currentIndex = _previousIndex;

    // Оновлюємо _previousIndex ПЕРЕД створенням анімації
    _previousIndex = newIndex;

    // Також оновлюємо стан cubit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state != newIndex) {
        emit(newIndex);
      }
    });

    return SlideTransition(
      position: animation.drive(
        Tween(
          begin: _getSlideDirection(currentIndex, newIndex),
          end: Offset.zero,
        ).chain(CurveTween(curve: _animationCurve)),
      ),
      child: child,
    );
  }

  /// Повертає індекс за назвою екрану з валідацією
  int _getIndexByScreenName(String screenName) => _pathToIndex[screenName] ?? _defaultTabIndex;

  /// Визначає напрямок анімації на основі порівняння індексів
  Offset _getSlideDirection(int fromIndex, int toIndex) {
    return toIndex > fromIndex ? _slideFromRight : _slideFromLeft;
  }

  @override
  int? fromJson(Map<String, dynamic> json) {
    final index = json['selectedIndex'] as int?;
    final validIndex = (index != null && isValidIndex(index)) ? index : _defaultTabIndex;
    _previousIndex = validIndex;
    return validIndex;
  }

  @override
  Map<String, dynamic>? toJson(int state) => {'selectedIndex': state};
}

/// Створює стандартну сторінку з анімацією переходу
/// Функція-помічник для створення роутів з уніфікованою анімацією
CustomTransitionPage buildPageWithTransition({
  required LocalKey key,
  required Widget child,
  required String screenName,
}) {
  return CustomTransitionPage(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, childWidget) {
      final navigationCubit = context.read<NavigationCubit>();
      return navigationCubit.buildBookPageTransition(
        context,
        animation,
        secondaryAnimation,
        childWidget,
        screenName,
      );
    },
  );
}
