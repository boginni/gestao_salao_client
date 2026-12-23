import 'package:flutter/material.dart';

import '../../../../domain/dto/entities/salon_entity.dart';
import '../salon_list_tile.dart';

class SalonSearchSuccessComponent extends StatelessWidget {
  const SalonSearchSuccessComponent({
    super.key,
    required this.salons,
    required this.onTapSalon,
  });

  final List<SalonEntity> salons;
  final ValueSetter<SalonEntity> onTapSalon;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 24),
      sliver: SliverList.builder(
        itemCount: salons.length,
        itemBuilder: (context, index) {
          final salon = salons[index];

          return SalonListTile(
            salon: salon,
            onTap: () => onTapSalon(salon),
          );
        },
      ),
    );
  }
}
