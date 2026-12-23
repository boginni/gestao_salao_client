import '../enums/service_category_enum.dart';

class SalonEntity {
  final int id;
  final String name;
  final String neighborhood;
  final String address;
  final String openingHours;
  final double rating;
  final int reviewCount;
  final double distanceInKm;
  final int startingPriceInCents;
  final bool isOpen;
  final bool isFeatured;
  final List<ServiceCategoryEnum> categories;

  const SalonEntity({
    required this.id,
    required this.name,
    required this.neighborhood,
    required this.address,
    required this.openingHours,
    required this.rating,
    required this.reviewCount,
    required this.distanceInKm,
    required this.startingPriceInCents,
    required this.isOpen,
    required this.isFeatured,
    required this.categories,
  });
}
