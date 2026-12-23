import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension CurrencyExtension on int {
  String formatCentsAsCurrency(Locale locale) {
    final currencyFormat = NumberFormat.simpleCurrency(
      locale: locale.toLanguageTag(),
      name: 'BRL',
    );

    return currencyFormat.format(this / 100);
  }
}
