import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../app/extensions/context_extensions.dart';

class TimeSlotsEmptyComponent extends StatelessWidget {
  const TimeSlotsEmptyComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        context.l10n.no_times_available_on_this_day,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
