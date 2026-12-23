import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/extensions/context_extensions.dart';

class DateChipWidget extends StatelessWidget {
  const DateChipWidget({
    super.key,
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localeName = context.locale.toLanguageTag();
    final colorScheme = context.colorScheme;
    final foregroundColor = isSelected
        ? colorScheme.onPrimary
        : colorScheme.onSurface;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 64,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : null,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
          ),
        ),
        child: Column(
          spacing: 2,
          children: [
            Text(
              DateFormat.E(localeName).format(date).toUpperCase(),
              style: context.textTheme.labelSmall?.copyWith(
                color: foregroundColor,
              ),
            ),
            Text(
              DateFormat.d(localeName).format(date),
              style: context.textTheme.titleLarge?.copyWith(
                color: foregroundColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              DateFormat.MMM(localeName).format(date),
              style: context.textTheme.labelSmall?.copyWith(
                color: foregroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
