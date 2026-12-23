import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import 'controllers/booking_controller.dart';
import 'controllers/booking_store.dart';
import 'controllers/time_slots_store.dart';
import 'pages/booking_page.dart';

class BookingRouteConfig extends AppRouteConfig {
  static const basePath = 'booking';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    final salonId = int.tryParse(params['salonId'] ?? '');
    final serviceId = int.tryParse(params['serviceId'] ?? '');

    return salonId != null && serviceId != null;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return BookingRoute(
      salonId: int.tryParse(params['salonId'] ?? ''),
      serviceId: int.tryParse(params['serviceId'] ?? ''),
    );
  }
}

class BookingRoute extends AppRoute {
  BookingRoute({required this.salonId, required this.serviceId});

  final int? salonId;
  final int? serviceId;

  late final store = BookingStore();
  late final timeSlotsStore = TimeSlotsStore();

  @override
  String toPath() => Uri(
    path: '/${BookingRouteConfig.basePath}',
    queryParameters: {
      'salonId': '${salonId ?? ''}',
      'serviceId': '${serviceId ?? ''}',
    },
  ).toString();

  @override
  Widget toScreen({Object? extra}) {
    return BookingPage(
      controller: BookingController(
        AppDependencies.get(),
        store: store,
        timeSlotsStore: timeSlotsStore,
        salonId: salonId,
        serviceId: serviceId,
      ),
    );
  }
}
