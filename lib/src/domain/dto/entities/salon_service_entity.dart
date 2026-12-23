import '../enums/service_category_enum.dart';

class SalonServiceEntity {
  final int id;
  final int salonId;
  final String name;
  final String description;
  final ServiceCategoryEnum category;
  final int priceInCents;
  final int durationInMinutes;

  const SalonServiceEntity({
    required this.id,
    required this.salonId,
    required this.name,
    required this.description,
    required this.category,
    required this.priceInCents,
    required this.durationInMinutes,
  });
}
