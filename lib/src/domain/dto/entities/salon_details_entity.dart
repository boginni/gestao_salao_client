import 'salon_entity.dart';
import 'salon_service_entity.dart';

class SalonDetailsEntity {
  final SalonEntity salon;
  final List<SalonServiceEntity> services;

  const SalonDetailsEntity({
    required this.salon,
    required this.services,
  });
}
