import 'package:flutter/material.dart';

class SalonSearchLoadingComponent extends StatelessWidget {
  const SalonSearchLoadingComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Align(
          alignment: Alignment.topCenter,
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
