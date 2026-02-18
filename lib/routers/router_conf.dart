import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../pages/errors_page.dart';
import '../pages/favorites_page.dart';
import '../pages/issue_detail_page.dart';
import '../pages/search_page.dart';
import '../pages/settings_page.dart';
import '../pages/stage_detail_page.dart';
import '../pages/stages_page.dart';
import '../splash.dart';

import 'nab_bar.dart';
import 'router_const.dart';

final List<ValueNotifier<int>> tabRefreshTriggers = List.generate(
  4,
  (_) => ValueNotifier<int>(0),
);

class RouterConf {
  static final GoRouter goRouter = GoRouter(
    routes: [
      GoRoute(
        name: RouterConst.splash,
        path: '/',
        builder: (context, state) => Splash(),
      ),
      
      GoRoute(
        name: RouterConst.issueDetail,
        path: '/issue/:id',
        builder: (context, state) {
          final String issueId = state.pathParameters['id']!;
          return IssueDetailPage(issueId: issueId);
        },
      ),
      
      GoRoute(
        name: RouterConst.stageDetail,
        path: '/stage/:stage',
        builder: (context, state) {
          final String stageName = state.pathParameters['stage']!;
          return StageDetailPage(stageName: stageName);
        },
      ),
      
      GoRoute(
        name: RouterConst.search,
        path: '/search',
        builder: (context, state) => const SearchPage(),
      ),

      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              return StackNavBar(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                name: RouterConst.errors,
                path: '/errors',
                builder: (context, state) => const ErrorsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                name: RouterConst.stages,
                path: '/stages',
                builder: (context, state) => const StagesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                name: RouterConst.favorites,
                path: '/favorites',
                builder: (context, state) => const FavoritesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                name: RouterConst.settings,
                path: '/settings',
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
