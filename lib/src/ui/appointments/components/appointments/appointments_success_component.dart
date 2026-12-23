import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../../domain/dto/entities/appointment_entity.dart';
import '../appointment_tile.dart';
import '../appointments_section_title_widget.dart';

class AppointmentsSuccessComponent extends StatelessWidget {
  const AppointmentsSuccessComponent({
    super.key,
    required this.upcomingAppointments,
    required this.pastAppointments,
  });

  final List<AppointmentEntity> upcomingAppointments;
  final List<AppointmentEntity> pastAppointments;

  @override
  Widget build(BuildContext context) {
    final hasUpcomingAppointments = upcomingAppointments.isNotEmpty;
    final hasPastAppointments = pastAppointments.isNotEmpty;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        if (hasUpcomingAppointments)
          AppointmentsSectionTitleWidget(title: context.l10n.upcoming),

        for (final appointment in upcomingAppointments)
          AppointmentTile(appointment: appointment),

        if (hasPastAppointments)
          AppointmentsSectionTitleWidget(title: context.l10n.past),

        for (final appointment in pastAppointments)
          AppointmentTile(appointment: appointment),
      ],
    );
  }
}
