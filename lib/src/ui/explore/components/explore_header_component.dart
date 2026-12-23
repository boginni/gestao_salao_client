import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class ExploreHeaderComponent extends StatelessWidget {
  const ExploreHeaderComponent({
    super.key,
    required this.searchController,
    required this.onSearch,
    required this.onClearSearch,
    required this.onOpenSettings,
  });

  final TextEditingController searchController;
  final VoidCallback onSearch;
  final VoidCallback onClearSearch;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 4,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          size: 16,
                          color: context.colorScheme.primary,
                        ),
                        Text(
                          context.l10n.your_location,
                          style: context.textTheme.labelMedium?.copyWith(
                            color: context.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      context.l10n.find_your_next_salon,
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: context.l10n.settings,
                icon: const Icon(Icons.settings_outlined),
                onPressed: onOpenSettings,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ValueListenableBuilder(
              valueListenable: searchController,
              builder: (context, typedSearch, child) {
                final hasTypedSearch = typedSearch.text.isNotEmpty;

                return TextField(
                  controller: searchController,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (typedText) => onSearch(),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    prefixIcon: const Icon(Icons.search_rounded),
                    hintText: context.l10n.search_salons_or_services,
                    suffixIcon: hasTypedSearch
                        ? IconButton(
                            onPressed: onClearSearch,
                            icon: const Icon(Icons.close_rounded),
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
