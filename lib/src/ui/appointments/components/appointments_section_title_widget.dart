import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class AppointmentsSectionTitleWidget extends StatelessWidget {
  const AppointmentsSectionTitleWidget({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
