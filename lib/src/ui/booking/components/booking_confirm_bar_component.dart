import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class BookingConfirmBarComponent extends StatelessWidget {
  const BookingConfirmBarComponent({
    super.key,
    required this.price,
    required this.canConfirm,
    required this.isBooking,
    required this.onConfirm,
  });

  final String price;
  final bool canConfirm;
  final bool isBooking;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final isButtonEnabled = canConfirm && isBooking == false;

    return Material(
      elevation: 8,
      color: context.colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            spacing: 16,
            children: [
              Text(
                price,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Expanded(
                child: FilledButton(
                  onPressed: isButtonEnabled ? onConfirm : null,
                  child: isBooking
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(context.l10n.confirm_booking),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
