class BookAppointmentParamsEntity {
  final int salonId;
  final int serviceId;
  final DateTime scheduledAt;

  const BookAppointmentParamsEntity({
    required this.salonId,
    required this.serviceId,
    required this.scheduledAt,
  });
}
