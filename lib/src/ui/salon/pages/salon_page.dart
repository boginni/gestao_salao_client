import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_service_entity.dart';
import '../../booking/booking_route.dart';
import '../components/salon_details/salon_details_failure_component.dart';
import '../components/salon_details/salon_details_loading_component.dart';
import '../components/salon_details/salon_details_success_component.dart';
import '../controllers/salon_controller.dart';
import '../controllers/salon_store.dart';

class SalonPage extends StatefulWidget {
  const SalonPage({
    super.key,
    required this.controller,
  });

  final SalonController controller;

  @override
  State<SalonPage> createState() => _SalonPageState();
}

class _SalonPageState extends State<SalonPage> {
  SalonController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        controller.init();
      },
    );
  }

  void openBooking(SalonServiceEntity service) {
    context.pushRoute(
      BookingRoute(salonId: service.salonId, serviceId: service.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: controller.store,
        builder: (context, state, child) {
          return switch (state) {
            SalonStoreInitialState() => const Offstage(),
            SalonStoreLoadingState() => const SalonDetailsLoadingComponent(),
            SalonStoreFailureState(:final failure) =>
              SalonDetailsFailureComponent(
                failure: failure,
                onRetry: controller.loadSalon,
              ),
            SalonStoreSuccessState(:final details) =>
              SalonDetailsSuccessComponent(
                details: details,
                onBookService: openBooking,
              ),
          };
        },
      ),
    );
  }
}
