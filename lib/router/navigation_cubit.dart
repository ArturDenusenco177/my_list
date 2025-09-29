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

/// Extension для NavigationTab для отримання screenName
extension NavigationTabExtension on NavigationTab {
  String get screenName {
    switch (this) {
      case NavigationTab.community: return ScreenNames.community;
      case NavigationTab.events: return ScreenNames.events;
      case NavigationTab.list: return ScreenNames.list;
      case NavigationTab.search: return ScreenNames.search;
      case NavigationTab.profile: return ScreenNames.profile;
    }
  }
}

/// Cubit для управління навігацією з анімаціями та збереженням стану
class NavigationCubit extends HydratedCubit<int> {
  static const int _defaultTabIndex = 2; // NavigationTab.list.index
  int _previousIndex = _defaultTabIndex;

  NavigationCubit() : super(_defaultTabIndex);

  /// Генерує мапу шляхів до табів автоматично
  static final Map<String, NavigationTab> _pathToTab = {
    for (final tab in NavigationTab.values) tab.screenName: tab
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
    final tab = _pathToTab[screenName];
    if (tab != null) updateIndex(tab.index);
  }

  /// Перевіряє чи є заданий індекс валідним для навігації
  bool isValidIndex(int index) => index >= 0 && index < NavigationTab.values.length;

  /// Повертає поточний таб
  NavigationTab get currentTab => NavigationTab.values[state];

  /// Створює анімацію переходу "як у книжці"
  Widget buildBookPageTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
    String currentScreenName,
  ) {
    final newIndex = _getIndexByScreenName(currentScreenName);
    final slideDirection = _getSlideDirection(_previousIndex, newIndex);
    
    _updateIndices(newIndex);
    
    return SlideTransition(
      position: animation.drive(
        Tween(begin: slideDirection, end: Offset.zero)
            .chain(CurveTween(curve: _animationCurve)),
      ),
      child: child,
    );
  }
  
  /// Оновлює індекси для анімації
  void _updateIndices(int newIndex) {
    _previousIndex = newIndex;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state != newIndex) emit(newIndex);
    });
  }

  /// Повертає індекс за назвою екрану з валідацією
  int _getIndexByScreenName(String screenName) => _pathToTab[screenName]?.index ?? _defaultTabIndex;

  /// Визначає напрямок анімації на основі порівняння індексів
  Offset _getSlideDirection(int fromIndex, int toIndex) {
    return toIndex > fromIndex ? _slideFromRight : _slideFromLeft;
  }

  @override
  int? fromJson(Map<String, dynamic> json) {
    final index = json['selectedIndex'] as int?;
    return _previousIndex = (index != null && isValidIndex(index)) ? index : _defaultTabIndex;
  }

  @override
  Map<String, dynamic>? toJson(int state) => {'selectedIndex': state};
}

/// Створює стандартну сторінку з анімацією переходу
CustomTransitionPage buildPageWithTransition({
  required LocalKey key,
  required Widget child,
  required String screenName,
}) =>
    CustomTransitionPage(
      key: key,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, childWidget) =>
          context.read<NavigationCubit>().buildBookPageTransition(
            context,
            animation,
            secondaryAnimation,
            childWidget,
            screenName,
          ),
    );
