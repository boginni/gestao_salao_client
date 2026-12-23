import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../../domain/dto/entities/salon_entity.dart';
import '../../../app/extensions/context_extensions.dart';
import '../featured_salon_card.dart';

class FeaturedSalonsSuccessComponent extends StatelessWidget {
  const FeaturedSalonsSuccessComponent({
    super.key,
    required this.salons,
    required this.onTapSalon,
  });

  final List<SalonEntity> salons;
  final ValueSetter<SalonEntity> onTapSalon;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              context.l10n.featured,
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(
            height: 192,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: salons.length,
              separatorBuilder: (context, index) {
                return const SizedBox(width: 12);
              },
              itemBuilder: (context, index) {
                final salon = salons[index];

                return FeaturedSalonCard(
                  salon: salon,
                  onTap: () => onTapSalon(salon),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
