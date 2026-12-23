class GetAvailableTimeSlotsParamsEntity {
  final int salonId;
  final int serviceId;
  final DateTime date;

  const GetAvailableTimeSlotsParamsEntity({
    required this.salonId,
    required this.serviceId,
    required this.date,
  });
}
