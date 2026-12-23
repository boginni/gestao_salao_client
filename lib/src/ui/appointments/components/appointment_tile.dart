import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/appointment_entity.dart';
import '../../../domain/dto/enums/appointment_status_enum.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/currency_extensions.dart';

class AppointmentTile extends StatelessWidget {
  const AppointmentTile({
    super.key,
    required this.appointment,
  });

  final AppointmentEntity appointment;

  @override
  Widget build(BuildContext context) {
    final localeName = context.locale.toLanguageTag();
    final scheduledAt = appointment.scheduledAt;
    final isScheduled = appointment.status == AppointmentStatusEnum.scheduled;
    final accentColor = isScheduled
        ? context.colorScheme.primary
        : context.colorScheme.onSurfaceVariant;
    final price = appointment.priceInCents.formatCentsAsCurrency(
      context.locale,
    );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          spacing: 14,
          children: [
            Container(
              width: 60,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    DateFormat.d(localeName).format(scheduledAt),
                    style: context.textTheme.titleLarge?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    DateFormat.MMM(localeName).format(scheduledAt),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: accentColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    appointment.serviceName,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    appointment.salonName,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    '${DateFormat.EEEE(localeName).add_Hm().format(scheduledAt)} • $price',
                    style: context.textTheme.labelMedium,
                  ),
                ],
              ),
            ),
            Text(
              isScheduled ? context.l10n.scheduled : context.l10n.completed,
              style: context.textTheme.labelSmall?.copyWith(
                color: accentColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
