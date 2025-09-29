import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_list/router/page_names.dart';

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
            onPressed: () => context.push('${ScreenNames.list}/${ScreenNames.listSettings}'),
            tooltip: 'Налаштування списку',
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'This is the List Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}