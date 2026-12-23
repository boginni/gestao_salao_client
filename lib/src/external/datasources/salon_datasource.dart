import '../../domain/dto/entities/salon_entity.dart';
import '../../domain/dto/entities/salon_service_entity.dart';
import '../../domain/dto/params/search_salons_params_entity.dart';

abstract interface class SalonDatasource {
  Future<List<SalonEntity>> getFeaturedSalons();

  Future<List<SalonEntity>> searchSalons(SearchSalonsParamsEntity params);

  Future<SalonEntity> getSalon(int salonId);

  Future<List<SalonServiceEntity>> getSalonServices(int salonId);
}
