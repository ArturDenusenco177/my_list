import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_list/router/page_names.dart';
import '../widgets/category_card.dart';
import '../widgets/horizontal_items_list.dart';
import '../widgets/progress_card.dart';
import '../widgets/progress_item_widget.dart';
import '../widgets/filter_scroll_view.dart';
import '../../cubit/filter_cubit.dart';
import '../../cubit/filter_state.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FilterCubit()..initializeFilters(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My List'),
          backgroundColor: Colors.lime,
          actions: [
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () => context.pushNamed(ScreenNames.listSettings),
              tooltip: 'Налаштування списку',
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: Colors.grey[300]),
          ),
        ),
        body: ListView(
          children: [
            //const SizedBox(height: 16),

            // Горизонтальний скрол з фільтрами
            BlocConsumer<FilterCubit, FilterState>(
              listener: (context, state) {
                if (state is FilterError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is FilterLoaded) {
                  return FilterScrollView(
                    selectedFilter: state.selectedFilter,
                    filterOptions: state.filterOptions,
                    onFilterChanged: (filter) {
                      context.read<FilterCubit>().selectFilter(filter);
                    },
                    onFilterAdded: (newFilter) {
                      context.read<FilterCubit>().addFilter(newFilter);
                    },
                  );
                }
                return const SizedBox(height: 50);
              },
            ),

            // Сіра лінія після фільтрів
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              color: Colors.grey[300],
            ),

            const SizedBox(height: 8),

            // Прогрес перегляду
            ProgressCard(
              categoryName: 'In Progress',
              progressItems: _getProgressItems(),
              onViewAll: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Viewing all Progress items')),
                );
              },
              onItemTap: (item) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on: ${item.title}')),
                );
              },
              onProgressChanged: (item, newEpisode) {
                // Тут можна додати логіку збереження прогресу
                print('${item.title}: episode updated to $newEpisode');
              },
            ),

            // Улюблені
            CategoryCard(
              categoryName: 'Want to watched',
              items: _getFavoriteItems(),
              onViewAll: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Viewing all Favorite items')),
                );
              },
              onItemTap: (item) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on: ${item.title}')),
                );
              },
            ),

            // В процесі
            CategoryCard(
              categoryName: 'Favorites',
              items: _getInProgressItems(),
              onViewAll: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Viewing all In Progress items'),
                  ),
                );
              },
              onItemTap: (item) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on: ${item.title}')),
                );
              },
            ),

            // В планах
            CategoryCard(
              categoryName: 'Watched',
              items: _getPlannedItems(),
              onViewAll: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Viewing all Planned items')),
                );
              },
              onItemTap: (item) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on: ${item.title}')),
                );
              },
            ),

            // Відкладено
            CategoryCard(
              categoryName: 'Dropped',
              items: _getPostponedItems(),
              onViewAll: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Viewing all Postponed items')),
                );
              },
              onItemTap: (item) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on: ${item.title}')),
                );
              },
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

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

  List<ProgressItem> _getProgressItems() {
    return [
      const ProgressItem(
        title: 'Атака на Титанів',
        currentEpisode: 15,
        totalEpisodes: 25,
        color: Colors.deepOrange,
        icon: Icons.movie,
      ),
      const ProgressItem(
        title: 'Наруто: Шіппуден',
        currentEpisode: 342,
        totalEpisodes: 500,
        color: Colors.orange,
        icon: Icons.movie,
      ),
    ];
  }
}
