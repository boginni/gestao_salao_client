import 'salon_entity.dart';
import 'salon_service_entity.dart';

class BookingOptionsEntity {
  final SalonEntity salon;
  final SalonServiceEntity service;
  final List<DateTime> availableDates;

  const BookingOptionsEntity({
    required this.salon,
    required this.service,
    required this.availableDates,
  });
}
