import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class BookingConfirmedDialog extends StatelessWidget {
  const BookingConfirmedDialog({
    super.key,
    required this.serviceName,
    required this.salonName,
    required this.formattedSchedule,
    required this.onSeeAppointments,
  });

  final String serviceName;
  final String salonName;
  final String formattedSchedule;
  final VoidCallback onSeeAppointments;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Icon(
        Icons.check_circle_rounded,
        size: 56,
        color: Colors.green.shade600,
      ),
      title: Text(context.l10n.booking_confirmed),
      content: Text(
        context.l10n.your_x_at_y_is_booked_for_z(
          serviceName,
          salonName,
          formattedSchedule,
        ),
        textAlign: TextAlign.center,
        style: context.textTheme.bodyLarge,
      ),
      actions: [
        FilledButton(
          onPressed: onSeeAppointments,
          child: Text(context.l10n.see_my_appointments),
        ),
      ],
      actionsAlignment: MainAxisAlignment.center,
    );
  }
}
