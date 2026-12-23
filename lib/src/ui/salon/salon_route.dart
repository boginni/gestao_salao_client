import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import 'controllers/salon_controller.dart';
import 'controllers/salon_store.dart';
import 'pages/salon_page.dart';

class SalonRouteConfig extends AppRouteConfig {
  static const basePath = 'salon';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return int.tryParse(params['id'] ?? '') != null;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return SalonRoute(salonId: int.tryParse(params['id'] ?? ''));
  }
}

class SalonRoute extends AppRoute {
  SalonRoute({required this.salonId});

  final int? salonId;

  late final store = SalonStore();

  @override
  String toPath() => Uri(
    path: '/${SalonRouteConfig.basePath}',
    queryParameters: {'id': '${salonId ?? ''}'},
  ).toString();

  @override
  Widget toScreen({Object? extra}) {
    return SalonPage(
      controller: SalonController(
        AppDependencies.get(),
        store: store,
        salonId: salonId,
      ),
    );
  }
}
