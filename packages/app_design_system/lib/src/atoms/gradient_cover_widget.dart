import 'package:flutter/material.dart';

class GradientCoverWidget extends StatelessWidget {
  const GradientCoverWidget({
    super.key,
    required this.colors,
    required this.icon,
    this.iconSize = 48,
    this.borderRadius = BorderRadius.zero,
  });

  final List<Color> colors;
  final IconData icon;
  final double iconSize;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: Center(
          child: Icon(
            icon,
            size: iconSize,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
      ),
    );
  }
}
