import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../components/appointments/appointments_empty_component.dart';
import '../components/appointments/appointments_failure_component.dart';
import '../components/appointments/appointments_success_component.dart';
import '../controllers/appointments_controller.dart';
import '../controllers/appointments_store.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({
    super.key,
    required this.controller,
  });

  final AppointmentsController controller;

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  AppointmentsController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        controller.init();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appointments),
      ),
      body: ValueListenableBuilder(
        valueListenable: controller.store,
        builder: (context, state, child) {
          return switch (state) {
            AppointmentsStoreInitialState() => const Offstage(),
            AppointmentsStoreLoadingState() => const Center(
              child: CircularProgressIndicator(),
            ),
            AppointmentsStoreFailureState() => AppointmentsFailureComponent(
              onRetry: controller.loadAppointments,
            ),
            AppointmentsStoreEmptyState() => const AppointmentsEmptyComponent(),
            AppointmentsStoreSuccessState(
              :final upcomingAppointments,
              :final pastAppointments,
            ) =>
              AppointmentsSuccessComponent(
                upcomingAppointments: upcomingAppointments,
                pastAppointments: pastAppointments,
              ),
          };
        },
      ),
    );
  }
}
