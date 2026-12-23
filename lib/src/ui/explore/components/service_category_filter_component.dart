import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/enums/service_category_enum.dart';
import '../../app/extensions/service_category_enum_extensions.dart';
import 'category_shortcut_widget.dart';

class ServiceCategoryFilterComponent extends StatelessWidget {
  const ServiceCategoryFilterComponent({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final ServiceCategoryEnum? selectedCategory;
  final ValueSetter<ServiceCategoryEnum?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        children: [
          CategoryShortcutWidget(
            icon: Icons.apps_rounded,
            label: context.l10n.all,
            isSelected: selectedCategory == null,
            onTap: () => onCategorySelected(null),
          ),

          for (final category in ServiceCategoryEnum.values)
            CategoryShortcutWidget(
              icon: category.icon,
              label: category.labelFrom(context.l10n),
              isSelected: category == selectedCategory,
              onTap: () => onCategorySelected(category),
            ),
        ],
      ),
    );
  }
}
