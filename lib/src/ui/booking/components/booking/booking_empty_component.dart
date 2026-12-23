import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';

class BookingEmptyComponent extends StatelessWidget {
  const BookingEmptyComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(
              Icons.event_busy_rounded,
              size: 56,
              color: context.colorScheme.onSurfaceVariant,
            ),
            Text(
              context.l10n.no_days_available_for_booking,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
