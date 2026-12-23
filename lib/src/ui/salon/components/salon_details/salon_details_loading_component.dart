import 'package:flutter/material.dart';

class SalonDetailsLoadingComponent extends StatelessWidget {
  const SalonDetailsLoadingComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        SliverAppBar(),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ],
    );
  }
}
