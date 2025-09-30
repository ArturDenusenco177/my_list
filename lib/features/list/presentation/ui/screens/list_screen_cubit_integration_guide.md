/*
ІНСТРУКЦІЯ: Як оновити list_screen.dart для використання CategoryCubit

1. Додати імпорти:
import '../../cubit/category_cubit.dart';
import '../../cubit/category_state.dart';

2. Оновити BlocProvider на MultiBlocProvider:
return MultiBlocProvider(
  providers: [
    BlocProvider(create: (context) => FilterCubit()..initializeFilters()),
    BlocProvider(create: (context) => CategoryCubit()..initializeCategories(context)),
  ],
  child: Scaffold(...)
);

3. Замінити всі CategoryCard на BlocBuilder:
// Замість:
CategoryCard(
  categoryName: 'Want to watched',
  items: _getFavoriteItems(),
  onViewAll: () => ...,
  onItemTap: (item) => ...,
),

// Використовувати:
BlocBuilder<CategoryCubit, CategoryState>(
  builder: (context, state) {
    if (state is CategoryLoaded) {
      return Column(
        children: state.categories.map((config) => 
          CategoryCard(config: config)
        ).toList(),
      );
    }
    return const CircularProgressIndicator();
  },
),

4. Видалити всі методи _getXXXItems() - вони тепер в CategoryCubit

ПЕРЕВАГИ:
✅ Централізоване управління станом категорій
✅ Легко додавати/видаляти категорії програмно
✅ Відокремлення бізнес-логіки від UI
✅ Легше тестування
✅ Автоматичне оновлення UI при зміні даних
*/