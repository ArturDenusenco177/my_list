import 'package:go_router/go_router.dart';
import 'package:my_list/features/community/presentation/ui/screens/community_screen.dart';
import 'package:my_list/features/events/presentation/ui/screens/events_screen.dart';
import 'package:my_list/features/list/presentation/ui/screens/list_screen.dart';
import 'package:my_list/features/main/presentation/ui/screens/main_scaffold.dart';
import 'package:my_list/features/profile/presentation/ui/screens/profile_screen.dart';
import 'package:my_list/features/search/presentation/ui/screens/search_screen.dart';
import 'navigation_cubit.dart';
import 'page_names.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: ScreenNames.list, // Початковий екран - List
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainScaffold(child: child);
      },
      routes: [
        GoRoute(
          path: ScreenNames.community,
          pageBuilder: (context, state) => buildPageWithTransition(
            key: state.pageKey,
            child: const CommunityScreen(),
            screenName: ScreenNames.community,
          ),
        ),
        GoRoute(
          path: ScreenNames.events,
          pageBuilder: (context, state) => buildPageWithTransition(
            key: state.pageKey,
            child: const EventsScreen(),
            screenName: ScreenNames.events,
          ),
        ),
        GoRoute(
          path: ScreenNames.list,
          pageBuilder: (context, state) => buildPageWithTransition(
            key: state.pageKey,
            child: const ListScreen(),
            screenName: ScreenNames.list,
          ),
        ),
        GoRoute(
          path: ScreenNames.search,
          pageBuilder: (context, state) => buildPageWithTransition(
            key: state.pageKey,
            child: const SearchScreen(),
            screenName: ScreenNames.search,
          ),
        ),
        GoRoute(
          path: ScreenNames.profile,
          pageBuilder: (context, state) => buildPageWithTransition(
            key: state.pageKey,
            child: const ProfileScreen(),
            screenName: ScreenNames.profile,
          ),
        ),
      ],
    ),
  ],
);
