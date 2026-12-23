import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_service_entity.dart';
import '../../../domain/dto/enums/service_category_enum.dart';
import '../../app/extensions/context_extensions.dart';
import '../../app/extensions/service_category_enum_extensions.dart';
import 'salon_service_tile.dart';

class SalonServiceCategorySectionComponent extends StatelessWidget {
  const SalonServiceCategorySectionComponent({
    super.key,
    required this.category,
    required this.services,
    required this.onBookService,
  });

  final ServiceCategoryEnum category;
  final List<SalonServiceEntity> services;
  final ValueSetter<SalonServiceEntity> onBookService;

  @override
  Widget build(BuildContext context) {
    final servicesInCategory = services.where(
      (service) => service.category == category,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Row(
            spacing: 8,
            children: [
              Icon(category.icon, size: 18, color: context.colorScheme.primary),
              Text(
                category.labelFrom(context.l10n),
                style: context.textTheme.titleSmall?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),

        for (final service in servicesInCategory)
          SalonServiceTile(
            service: service,
            onBook: () => onBookService(service),
          ),
      ],
    );
  }
}
