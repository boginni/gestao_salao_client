import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/extensions/context_extensions.dart';
import '../../shell/shell_route.dart';
import '../../shell/shell_tab_enum.dart';
import '../components/booking/booking_empty_component.dart';
import '../components/booking/booking_failure_component.dart';
import '../components/booking/booking_success_component.dart';
import '../components/booking_confirmed_dialog.dart';
import '../components/time_slots/time_slots_empty_component.dart';
import '../components/time_slots/time_slots_failure_component.dart';
import '../components/time_slots/time_slots_loading_component.dart';
import '../components/time_slots/time_slots_success_component.dart';
import '../controllers/booking_controller.dart';
import '../controllers/booking_store.dart';
import '../controllers/time_slots_store.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({
    super.key,
    required this.controller,
  });

  final BookingController controller;

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  BookingController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        controller.init();
      },
    );
  }

  Future<void> confirmBooking() async {
    final isBooked = await controller.confirmBooking();
    final state = controller.store.state;

    if (!mounted) {
      return;
    }

    if (state case BookingStoreSuccessState(
      selectedTimeSlot: final DateTime scheduledAt,
    ) when isBooked) {
      final scheduleFormat = DateFormat.MMMMEEEEd(
        context.locale.toLanguageTag(),
      ).add_Hm();

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return BookingConfirmedDialog(
            serviceName: state.options.service.name,
            salonName: state.options.salon.name,
            formattedSchedule: scheduleFormat.format(scheduledAt),
            onSeeAppointments: () => Navigator.of(dialogContext).pop(),
          );
        },
      );

      if (mounted) {
        context.goToRoute(
          ShellRoute(initialTab: ShellTabEnum.appointments),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.book_appointment),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([
          controller.store,
          controller.timeSlotsStore,
        ]),
        builder: (context, child) {
          final selectedTimeSlot = switch (controller.store.state) {
            BookingStoreSuccessState(:final selectedTimeSlot) =>
              selectedTimeSlot,
            _ => null,
          };

          final timeSlotsSection = switch (controller.timeSlotsStore.state) {
            TimeSlotsStoreInitialState() => const SizedBox.shrink(),
            TimeSlotsStoreLoadingState() => const TimeSlotsLoadingComponent(),
            TimeSlotsStoreEmptyState() => const TimeSlotsEmptyComponent(),
            TimeSlotsStoreFailureState() => TimeSlotsFailureComponent(
              onRetry: controller.loadTimeSlots,
            ),
            TimeSlotsStoreSuccessState(:final timeSlots) =>
              TimeSlotsSuccessComponent(
                timeSlots: timeSlots,
                selectedTimeSlot: selectedTimeSlot,
                onSelectTimeSlot: controller.selectTimeSlot,
              ),
          };

          return switch (controller.store.state) {
            BookingStoreInitialState() => const Offstage(),
            BookingStoreLoadingState() => const Center(
              child: CircularProgressIndicator(),
            ),
            BookingStoreFailureState(:final failure) => BookingFailureComponent(
              failure: failure,
              onRetry: controller.loadBookingOptions,
            ),
            BookingStoreEmptyState() => const BookingEmptyComponent(),
            BookingStoreSuccessState() && final successState =>
              BookingSuccessComponent(
                state: successState,
                timeSlotsSection: timeSlotsSection,
                onSelectDate: controller.selectDate,
                onConfirm: confirmBooking,
              ),
          };
        },
      ),
    );
  }
}
