import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../../domain/dto/entities/salon_details_entity.dart';
import '../../../../domain/dto/entities/salon_service_entity.dart';
import '../../../app/extensions/context_extensions.dart';
import '../../../app/extensions/salon_entity_extensions.dart';
import '../salon_info_component.dart';
import '../salon_service_category_section_component.dart';

class SalonDetailsSuccessComponent extends StatelessWidget {
  const SalonDetailsSuccessComponent({
    super.key,
    required this.details,
    required this.onBookService,
  });

  final SalonDetailsEntity details;
  final ValueSetter<SalonServiceEntity> onBookService;

  @override
  Widget build(BuildContext context) {
    final salon = details.salon;
    final serviceCategories = details.services
        .map((service) => service.category)
        .toSet()
        .toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 220,
          foregroundColor: Colors.white,
          backgroundColor: salon.coverColors.last,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              salon.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            background: GradientCoverWidget(
              colors: salon.coverColors,
              icon: salon.coverIcon,
              iconSize: 72,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SalonInfoComponent(salon: salon),
        ),
        const SliverToBoxAdapter(
          child: Divider(indent: 16, endIndent: 16),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              context.l10n.services,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(bottom: 32),
          sliver: SliverList.builder(
            itemCount: serviceCategories.length,
            itemBuilder: (context, index) {
              return SalonServiceCategorySectionComponent(
                category: serviceCategories[index],
                services: details.services,
                onBookService: onBookService,
              );
            },
          ),
        ),
      ],
    );
  }
}
