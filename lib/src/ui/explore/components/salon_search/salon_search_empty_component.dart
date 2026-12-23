import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';

class SalonSearchEmptyComponent extends StatelessWidget {
  const SalonSearchEmptyComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          spacing: 8,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: context.colorScheme.onSurfaceVariant,
            ),
            Text(
              context.l10n.no_salons_found,
              style: context.textTheme.titleMedium,
            ),
            Text(
              context.l10n.try_another_search_or_category,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
