import 'package:flutter/material.dart';

class TimeSlotsLoadingComponent extends StatelessWidget {
  const TimeSlotsLoadingComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
