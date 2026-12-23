import '../../domain/architecture/salon_failures.dart';
import '../../domain/dto/entities/salon_entity.dart';
import '../../domain/dto/entities/salon_service_entity.dart';
import '../../domain/dto/params/search_salons_params_entity.dart';
import '../stores/salon_catalog_store.dart';
import 'salon_datasource.dart';

/// The [SalonCatalogStore] stand-in for [SalonDatasource] until the API exists.
///
/// QUIRK: waits [responseDelay] so the loading states can be seen.
class StaticSalonDatasource implements SalonDatasource {
  final SalonCatalogStore catalogStore;
  final Duration responseDelay;

  const StaticSalonDatasource(
    this.catalogStore, {
    this.responseDelay = const Duration(milliseconds: 400),
  });

  @override
  Future<List<SalonEntity>> getFeaturedSalons() async {
    await Future.delayed(responseDelay);

    final featuredSalons = catalogStore.salons.where(
      (salon) => salon.isFeatured,
    );

    return List.unmodifiable(featuredSalons);
  }

  @override
  Future<List<SalonEntity>> searchSalons(
    SearchSalonsParamsEntity params,
  ) async {
    await Future.delayed(responseDelay);

    final normalizedQuery = params.query.trim().toLowerCase();
    final category = params.category;

    final matchingSalons = catalogStore.salons.where((salon) {
      final isInCategory =
          category == null || salon.categories.contains(category);
      final isQueryMatched = _isSalonMatchingQuery(salon, normalizedQuery);

      return isInCategory && isQueryMatched;
    }).toList();

    matchingSalons.sort(
      (firstSalon, secondSalon) =>
          firstSalon.distanceInKm.compareTo(secondSalon.distanceInKm),
    );

    return List.unmodifiable(matchingSalons);
  }

  @override
  Future<SalonEntity> getSalon(int salonId) async {
    await Future.delayed(responseDelay);

    final salon = catalogStore.salons
        .where((salon) => salon.id == salonId)
        .firstOrNull;

    if (salon == null) {
      throw SalonNotFoundFailure(salonId, StackTrace.current);
    }

    return salon;
  }

  @override
  Future<List<SalonServiceEntity>> getSalonServices(int salonId) async {
    await Future.delayed(responseDelay);

    final salonServices = catalogStore.services.where(
      (service) => service.salonId == salonId,
    );

    return List.unmodifiable(salonServices);
  }

  bool _isSalonMatchingQuery(SalonEntity salon, String normalizedQuery) {
    if (normalizedQuery.isEmpty) {
      return true;
    }

    final isNameMatched = salon.name.toLowerCase().contains(normalizedQuery);
    final isNeighborhoodMatched = salon.neighborhood.toLowerCase().contains(
      normalizedQuery,
    );
    final isServiceMatched = catalogStore.services.any((service) {
      final isFromSalon = service.salonId == salon.id;
      final isServiceNameMatched = service.name.toLowerCase().contains(
        normalizedQuery,
      );

      return isFromSalon && isServiceNameMatched;
    });

    return isNameMatched || isNeighborhoodMatched || isServiceMatched;
  }
}
