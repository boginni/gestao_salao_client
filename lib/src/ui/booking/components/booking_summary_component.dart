import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_entity.dart';
import '../../../domain/dto/entities/salon_service_entity.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/currency_extensions.dart';
import '../../app/extensions/salon_entity_extensions.dart';

class BookingSummaryComponent extends StatelessWidget {
  const BookingSummaryComponent({
    super.key,
    required this.salon,
    required this.service,
  });

  final SalonEntity salon;
  final SalonServiceEntity service;

  @override
  Widget build(BuildContext context) {
    final price = service.priceInCents.formatCentsAsCurrency(context.locale);

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          spacing: 12,
          children: [
            SizedBox.square(
              dimension: 56,
              child: GradientCoverWidget(
                colors: salon.coverColors,
                icon: salon.coverIcon,
                iconSize: 26,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    service.name,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    salon.name,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    '$price • ${context.l10n.x_min(service.durationInMinutes)}',
                    style: context.textTheme.labelLarge?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
