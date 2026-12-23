import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class SalonInfoRowWidget extends StatelessWidget {
  const SalonInfoRowWidget({
    super.key,
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Icon(icon, size: 18, color: context.colorScheme.onSurfaceVariant),
        Expanded(
          child: Text(
            text,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
