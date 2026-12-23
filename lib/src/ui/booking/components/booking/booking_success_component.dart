import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';
import '../../../app/extensions/currency_extensions.dart';
import '../../controllers/booking_store.dart';
import '../booking_confirm_bar_component.dart';
import '../booking_summary_component.dart';
import '../date_selector_component.dart';

class BookingSuccessComponent extends StatelessWidget {
  const BookingSuccessComponent({
    super.key,
    required this.state,
    required this.timeSlotsSection,
    required this.onSelectDate,
    required this.onConfirm,
  });

  final BookingStoreSuccessState state;
  final Widget timeSlotsSection;
  final ValueSetter<DateTime> onSelectDate;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final options = state.options;
    final price = options.service.priceInCents.formatCentsAsCurrency(
      context.locale,
    );
    final sectionTitleStyle = context.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              BookingSummaryComponent(
                salon: options.salon,
                service: options.service,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Text(
                  context.l10n.choose_a_day,
                  style: sectionTitleStyle,
                ),
              ),
              DateSelectorComponent(
                availableDates: options.availableDates,
                selectedDate: state.selectedDate,
                onSelectDate: onSelectDate,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                child: Text(
                  context.l10n.choose_a_time,
                  style: sectionTitleStyle,
                ),
              ),
              timeSlotsSection,
            ],
          ),
        ),
        BookingConfirmBarComponent(
          price: price,
          canConfirm: state.selectedTimeSlot != null,
          isBooking: state.isBooking,
          onConfirm: onConfirm,
        ),
      ],
    );
  }
}
