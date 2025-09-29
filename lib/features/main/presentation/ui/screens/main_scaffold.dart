import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_list/router/navigation_cubit.dart';
import 'package:my_list/router/page_names.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BlocBuilder<NavigationCubit, int>(
        builder: (context, selectedIndex) {
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: selectedIndex,
            onTap: (index) {
              context.read<NavigationCubit>().updateIndex(index);

              // Навігація до відповідного екрану
              switch (index) {
                case 0:
                  context.goNamed(ScreenNames.community);
                  break;
                case 1:
                  context.goNamed(ScreenNames.events);
                  break;
                case 2:
                  context.goNamed(ScreenNames.list);
                  break;
                case 3:
                  context.goNamed(ScreenNames.search);
                  break;
                case 4:
                  context.goNamed(ScreenNames.profile);
                  break;
              }
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.people),
                label: 'Community',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
              BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List'),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          );
        },
      ),
    );
  }
}
