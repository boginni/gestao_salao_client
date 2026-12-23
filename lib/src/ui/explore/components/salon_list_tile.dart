import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_entity.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/currency_extensions.dart';
import '../../app/extensions/distance_extensions.dart';
import '../../app/extensions/salon_entity_extensions.dart';
import '../../app/extensions/service_category_enum_extensions.dart';

class SalonListTile extends StatelessWidget {
  const SalonListTile({
    super.key,
    required this.salon,
    required this.onTap,
  });

  final SalonEntity salon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final distance = salon.distanceInKm.formatKilometers(context.locale);
    final startingPrice = salon.startingPriceInCents.formatCentsAsCurrency(
      context.locale,
    );
    final categoryNames = salon.categories
        .map((category) => category.labelFrom(context.l10n))
        .join(', ');
    final secondaryTextStyle = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Opacity(
        opacity: salon.isOpen ? 1 : 0.55,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            spacing: 14,
            children: [
              SizedBox.square(
                dimension: 72,
                child: GradientCoverWidget(
                  colors: salon.coverColors,
                  icon: salon.coverIcon,
                  iconSize: 30,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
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
                      spacing: 6,
                      children: [
                        RatingWidget(
                          rating: salon.rating,
                          reviewCount: salon.reviewCount,
                        ),
                        Text('•', style: secondaryTextStyle),
                        Text(
                          context.l10n.x_km(distance),
                          style: secondaryTextStyle,
                        ),
                      ],
                    ),
                    Text(
                      categoryNames,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: secondaryTextStyle,
                    ),
                    Text(
                      salon.isOpen
                          ? context.l10n.from_x(startingPrice)
                          : context.l10n.closed,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: salon.isOpen
                            ? context.colorScheme.primary
                            : context.colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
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
