import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_entity.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/distance_extensions.dart';
import '../../app/extensions/salon_entity_extensions.dart';

class FeaturedSalonCard extends StatelessWidget {
  const FeaturedSalonCard({
    super.key,
    required this.salon,
    required this.onTap,
  });

  final SalonEntity salon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final distance = salon.distanceInKm.formatKilometers(context.locale);

    return SizedBox(
      width: 260,
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 110,
                child: GradientCoverWidget(
                  colors: salon.coverColors,
                  icon: salon.coverIcon,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      salon.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        RatingWidget(rating: salon.rating),
                        Expanded(
                          child: Text(
                            '${salon.neighborhood} • ${context.l10n.x_km(distance)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
