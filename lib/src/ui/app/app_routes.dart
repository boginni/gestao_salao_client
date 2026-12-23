import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../booking/booking_route.dart';
import '../salon/salon_route.dart';
import '../settings/settings_route.dart';
import '../shell/shell_route.dart';
import '../splash/splash_route.dart';

class AppRoutes {
  AppRoutes();

  GoRouter? _router;

  final navigatorKey = GlobalKey<NavigatorState>();

  GoRouter get routes {
    return _router ??= GoRouter(
      initialLocation: SplashRoute().toPath(),
      navigatorKey: navigatorKey,
      routes: [
        CustomGoRoute(
          config: SplashRouteConfig(),
        ),
        CustomGoRoute(
          config: ShellRouteConfig(),
        ),
        CustomGoRoute(
          config: SalonRouteConfig(),
        ),
        CustomGoRoute(
          config: BookingRouteConfig(),
        ),
        CustomGoRoute(
          config: SettingsRouteConfig(),
        ),
      ],
    );
  }
}
