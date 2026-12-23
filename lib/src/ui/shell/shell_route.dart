import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../appointments/controllers/appointments_controller.dart';
import '../appointments/controllers/appointments_store.dart';
import '../explore/controllers/explore_controller.dart';
import '../explore/controllers/explore_store.dart';
import '../explore/controllers/featured_salons_store.dart';
import '../explore/controllers/salon_search_store.dart';
import 'controller/shell_controller.dart';
import 'controller/shell_store.dart';
import 'shell_page.dart';
import 'shell_tab_enum.dart';

class ShellRouteConfig extends AppRouteConfig {
  static const basePath = 'shell';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    final tab = ShellTabEnum.values.asNameMap()[params['tab'] ?? ''];

    return ShellRoute(initialTab: tab ?? ShellTabEnum.explore);
  }
}

class ShellRoute extends AppRoute {
  ShellRoute({this.initialTab = ShellTabEnum.explore});

  final ShellTabEnum initialTab;

  late final store = ShellStore(initialTab: initialTab);
  late final exploreStore = ExploreStore();
  late final featuredSalonsStore = FeaturedSalonsStore();
  late final salonSearchStore = SalonSearchStore();
  late final appointmentsStore = AppointmentsStore();

  late final shellController = ShellController(
    appController: AppDependencies.get(),
    store: store,
    exploreController: ExploreController(
      AppDependencies.get(),
      store: exploreStore,
      featuredSalonsStore: featuredSalonsStore,
      salonSearchStore: salonSearchStore,
    ),
    appointmentsController: AppointmentsController(
      AppDependencies.get(),
      store: appointmentsStore,
    ),
  );

  @override
  String toPath() => Uri(
    path: '/${ShellRouteConfig.basePath}',
    queryParameters: {'tab': initialTab.name},
  ).toString();

  @override
  Widget toScreen({Object? extra}) {
    return ShellPage(
      controller: shellController,
    );
  }
}
