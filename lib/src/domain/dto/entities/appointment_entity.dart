import '../enums/appointment_status_enum.dart';

class AppointmentEntity {
  final int id;
  final int salonId;
  final String salonName;
  final String serviceName;
  final DateTime scheduledAt;
  final int priceInCents;
  final int durationInMinutes;
  final AppointmentStatusEnum status;

  const AppointmentEntity({
    required this.id,
    required this.salonId,
    required this.salonName,
    required this.serviceName,
    required this.scheduledAt,
    required this.priceInCents,
    required this.durationInMinutes,
    required this.status,
  });
}
