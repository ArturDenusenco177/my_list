import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_list/router/page_names.dart';
import '../widgets/category_card.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.pushNamed(ScreenNames.listSettings),
            tooltip: 'Налаштування списку',
          ),
        ],
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),

          // В процесі
          CategoryCard(
            categoryName: 'In Progress',
            items: _getInProgressItems(),
            onViewAll: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Viewing all In Progress items')),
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
            categoryName: 'Planned',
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
            categoryName: 'Postponed',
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

          // Завершено
          CategoryCard(
            categoryName: 'Completed',
            items: _getCompletedItems(),
            onViewAll: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Viewing all Completed items')),
              );
            },
            onItemTap: (item) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped on: ${item.title}')),
              );
            },
          ),

          // Улюблені
          CategoryCard(
            categoryName: 'Favorites',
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

          const SizedBox(height: 16),
        ],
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

  List<ListItem> _getCompletedItems() {
    return [
      const ListItem(
        title: 'Graduate University',
        color: Colors.green,
        icon: Icons.school,
      ),
      const ListItem(
        title: 'Get Driver License',
        color: Colors.teal,
        icon: Icons.directions_car,
      ),
      const ListItem(title: 'First Job', color: Colors.lime, icon: Icons.work),
      const ListItem(
        title: 'Learn Dart Basics',
        color: Colors.lightGreen,
        icon: Icons.check_circle,
      ),
      const ListItem(
        title: 'Complete Marathon',
        color: Colors.greenAccent,
        icon: Icons.sports,
      ),
      const ListItem(
        title: 'Build Portfolio',
        color: Colors.green,
        icon: Icons.web,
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
