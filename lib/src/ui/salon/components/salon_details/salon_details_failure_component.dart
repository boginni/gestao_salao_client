import 'package:app_l10n/app_l10n.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/material.dart';

import '../../../../domain/architecture/route_failures.dart';
import '../../../../domain/architecture/salon_failures.dart';
import '../../../app/extensions/context_extensions.dart';

class SalonDetailsFailureComponent extends StatelessWidget {
  const SalonDetailsFailureComponent({
    super.key,
    required this.failure,
    required this.onRetry,
  });

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final isSalonMissing = switch (failure) {
      InvalidRouteParamsFailure() || SalonNotFoundFailure() => true,
      _ => false,
    };

    return CustomScrollView(
      slivers: [
        const SliverAppBar(),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 12,
              children: [
                Icon(
                  isSalonMissing
                      ? Icons.storefront_outlined
                      : Icons.cloud_off_rounded,
                  size: 56,
                  color: context.colorScheme.error,
                ),
                Text(
                  isSalonMissing
                      ? context.l10n.salon_not_found
                      : context.l10n.could_not_load_salon,
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleMedium,
                ),
                if (isSalonMissing == false)
                  FilledButton.tonal(
                    onPressed: onRetry,
                    child: Text(context.l10n.try_again),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
