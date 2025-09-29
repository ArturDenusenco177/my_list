import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_list/router/page_names.dart';

class ListSettingsScreen extends StatelessWidget {
  const ListSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Налаштування списку'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(ScreenNames.list),
          tooltip: 'Назад до списку',
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Налаштування екрану List',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: Icon(Icons.sort),
                title: Text('Сортування'),
                subtitle: Text('За замовчуванням'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.filter_list),
                title: Text('Фільтри'),
                subtitle: Text('Показати всі'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.view_list),
                title: Text('Вигляд списку'),
                subtitle: Text('Компактний'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.notifications),
                title: Text('Сповіщення'),
                subtitle: Text('Увімкнено'),
                trailing: Switch(
                  value: true,
                  onChanged: null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}