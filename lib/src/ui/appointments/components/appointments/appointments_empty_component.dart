import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';

class AppointmentsEmptyComponent extends StatelessWidget {
  const AppointmentsEmptyComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Icon(
              Icons.event_available_rounded,
              size: 56,
              color: context.colorScheme.onSurfaceVariant,
            ),
            Text(
              context.l10n.no_appointments_yet,
              style: context.textTheme.titleMedium,
            ),
            Text(
              context.l10n.find_a_salon_and_book_your_first_service,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
