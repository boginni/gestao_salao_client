import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../app/extensions/context_extensions.dart';

class TimeSlotsSuccessComponent extends StatelessWidget {
  const TimeSlotsSuccessComponent({
    super.key,
    required this.timeSlots,
    required this.selectedTimeSlot,
    required this.onSelectTimeSlot,
  });

  final List<DateTime> timeSlots;
  final DateTime? selectedTimeSlot;
  final ValueSetter<DateTime> onSelectTimeSlot;

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat.Hm(context.locale.toLanguageTag());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final timeSlot in timeSlots)
            ChoiceChip(
              label: Text(timeFormat.format(timeSlot)),
              selected: timeSlot == selectedTimeSlot,
              onSelected: (isSelected) => onSelectTimeSlot(timeSlot),
            ),
        ],
      ),
    );
  }
}
