import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';

class FeaturedSalonsLoadingComponent extends StatelessWidget {
  const FeaturedSalonsLoadingComponent({
    super.key,
    this.placeholderCount = 3,
  });

  final int placeholderCount;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 236,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 44, 16, 8),
          itemCount: placeholderCount,
          separatorBuilder: (context, index) {
            return const SizedBox(width: 12);
          },
          itemBuilder: (context, index) {
            return Container(
              width: 260,
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
            );
          },
        ),
      ),
    );
  }
}
