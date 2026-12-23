import 'package:flutter/material.dart';

import 'date_chip_widget.dart';

class DateSelectorComponent extends StatelessWidget {
  const DateSelectorComponent({
    super.key,
    required this.availableDates,
    required this.selectedDate,
    required this.onSelectDate,
  });

  final List<DateTime> availableDates;
  final DateTime selectedDate;
  final ValueSetter<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: availableDates.length,
        separatorBuilder: (context, index) {
          return const SizedBox(width: 8);
        },
        itemBuilder: (context, index) {
          final date = availableDates[index];

          return DateChipWidget(
            date: date,
            isSelected: date == selectedDate,
            onTap: () => onSelectDate(date),
          );
        },
      ),
    );
  }
}
