import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DistanceExtension on double {
  String formatKilometers(Locale locale) {
    final distanceFormat = NumberFormat('0.0', locale.toLanguageTag());

    return distanceFormat.format(this);
  }
}
