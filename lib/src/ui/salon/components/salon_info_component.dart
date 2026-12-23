import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_entity.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/distance_extensions.dart';
import 'salon_info_row_widget.dart';

class SalonInfoComponent extends StatelessWidget {
  const SalonInfoComponent({
    super.key,
    required this.salon,
  });

  final SalonEntity salon;

  @override
  Widget build(BuildContext context) {
    final distance = salon.distanceInKm.formatKilometers(context.locale);
    final statusColor = salon.isOpen
        ? Colors.green.shade600
        : context.colorScheme.error;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Row(
            spacing: 12,
            children: [
              RatingWidget(
                rating: salon.rating,
                reviewCount: salon.reviewCount,
              ),
              Chip(
                visualDensity: VisualDensity.compact,
                side: BorderSide(color: statusColor),
                label: Text(
                  salon.isOpen ? context.l10n.open_now : context.l10n.closed,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SalonInfoRowWidget(
            icon: Icons.place_outlined,
            text: '${salon.address} • ${salon.neighborhood}',
          ),
          SalonInfoRowWidget(
            icon: Icons.directions_walk_rounded,
            text: context.l10n.x_km(distance),
          ),
          SalonInfoRowWidget(
            icon: Icons.schedule_rounded,
            text: salon.openingHours,
          ),
        ],
      ),
    );
  }
}
