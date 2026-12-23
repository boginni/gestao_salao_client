import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';

class AppointmentsFailureComponent extends StatelessWidget {
  const AppointmentsFailureComponent({
    super.key,
    required this.onRetry,
  });

  final VoidCallback onRetry;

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
              Icons.cloud_off_rounded,
              size: 56,
              color: context.colorScheme.error,
            ),
            Text(
              context.l10n.could_not_load_appointments,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            FilledButton.tonal(
              onPressed: onRetry,
              child: Text(context.l10n.try_again),
            ),
          ],
        ),
      ),
    );
  }
}
