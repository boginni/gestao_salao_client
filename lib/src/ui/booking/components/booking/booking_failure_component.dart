import 'package:app_l10n/app_l10n.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/material.dart';

import '../../../../domain/architecture/route_failures.dart';
import '../../../../domain/architecture/salon_failures.dart';
import '../../../app/extensions/context_extensions.dart';

class BookingFailureComponent extends StatelessWidget {
  const BookingFailureComponent({
    super.key,
    required this.failure,
    required this.onRetry,
  });

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final message = switch (failure) {
      SalonNotFoundFailure() => context.l10n.salon_not_found,
      InvalidRouteParamsFailure() ||
      SalonServiceNotFoundFailure() => context.l10n.service_not_found,
      _ => context.l10n.could_not_load_booking,
    };

    final isRetryUseful = switch (failure) {
      SalonNotFoundFailure() ||
      InvalidRouteParamsFailure() ||
      SalonServiceNotFoundFailure() => false,
      _ => true,
    };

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
              color: context.colorScheme.error,
            ),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            if (isRetryUseful)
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
