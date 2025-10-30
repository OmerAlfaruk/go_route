import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tt/app_route_name.dart';
import 'package:go_router_tt/app_route_observer.dart';
import 'package:go_router_tt/error/route_error_screen.dart';
import 'package:go_router_tt/features/presentation/detail_screen.dart';
import 'package:go_router_tt/features/presentation/base_screen.dart';
import 'package:go_router_tt/features/presentation/home_screen.dart';
import 'package:go_router_tt/features/presentation/on_boarding_screen.dart';
import 'package:go_router_tt/features/presentation/product_screen.dart';
import 'package:go_router_tt/features/presentation/setting_screen.dart';
import 'package:go_router_tt/features/presentation/shopping_screen.dart';
import 'package:go_router_tt/features/presentation/tracking_screen.dart';
import 'package:go_router_tt/go_router_notifier.dart';

import 'features/presentation/login_screeen.dart';
import 'features/presentation/main_screen.dart';

GoRouterNotifier goRouterNotifier = GoRouterNotifier();

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);
GoRouter appRouter = GoRouter(
  observers: [appRouteObserver],
  navigatorKey: rootNavigatorKey,
  initialLocation: '/login',
  refreshListenable: goRouterNotifier,
  redirect: (context, state) {
    debugPrint('Current location: ${state.name}');
    debugPrint('Current path: ${state.path}');
    debugPrint('full path: ${state.fullPath}');
    debugPrint('Current location: ${state.matchedLocation.toString()}');
    debugPrint('path parameters: ${state.pathParameters.toString()}');
    debugPrint('page key: ${state.pageKey.toString()}');

    final isLoggedIn = goRouterNotifier.isLoggedIn;
    if (!isLoggedIn) {
      return '/login';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/onboarding',
      name: onBoardingRoute,
      builder: (context, state) {
        return const OnBoardingScreen();
      },
    ),
    GoRoute(
      path: '/login',
      name: loginRoute,
      builder: (context, state) {
        return const LoginScreen();
      },
    ),
    GoRoute(
      path: '/main',
      name: mainRoute,
      builder: (context, state) {
        return MainScreen();
      },
    ),

    GoRoute(
      path: '/tracking/:name',
      name: trackingRoute,
      builder: (context, state) {
        final name = state.pathParameters['name'] ?? 'no name';
        return TrackingScreen(name: name);
      },
    ),

    StatefulShellRoute.indexedStack(
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state, navigationShell) {
        return BaseScreen(navigationShell: navigationShell);
      },
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <GoRoute>[
            GoRoute(
              path: '/home',
              name: homeRoute,
              builder: (context, state) {
                return HomeScreen();
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <GoRoute>[
            GoRoute(
              path: '/shop',
              name: shopRoute,
              builder: (context, state) {
                return ShoppingScreen();
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <GoRoute>[
            GoRoute(
              path: '/product',
              name: productRoute,
              builder: (context, state) {
                return ProductScreen();
              },
              routes: <RouteBase>[
                GoRoute(
                  parentNavigatorKey: rootNavigatorKey,
                  path: 'product-details',
                  name: productDetailsRoute,
                  builder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>?;
                    final name = extra?['name'] as String? ?? 'No Name';
                    final age = extra?['age'] as int? ?? 0;
                    final updateName =
                        extra?['updateName'] as Function(String)? ??
                        (String _) {};
                    return DetailScreen(
                      name: name,
                      age: age,
                      updateName: updateName,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <GoRoute>[
            GoRoute(
              path: '/settings',
              name: settingsRoute,
              builder: (context, state) {
                return SettingScreen();
              },
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => RouteErrorScreen(),
);
