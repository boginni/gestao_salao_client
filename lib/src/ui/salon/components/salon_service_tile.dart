import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_service_entity.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/currency_extensions.dart';

class SalonServiceTile extends StatelessWidget {
  const SalonServiceTile({
    super.key,
    required this.service,
    required this.onBook,
  });

  final SalonServiceEntity service;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    final price = service.priceInCents.formatCentsAsCurrency(context.locale);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  service.name,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  service.description,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                Row(
                  spacing: 12,
                  children: [
                    Text(
                      price,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      context.l10n.x_min(service.durationInMinutes),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          FilledButton.tonal(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            onPressed: onBook,
            child: Text(context.l10n.book),
          ),
        ],
      ),
    );
  }
}
