import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/salon_details_entity.dart';
import '../dto/entities/salon_entity.dart';
import '../dto/params/search_salons_params_entity.dart';

abstract interface class SalonRepository {
  Future<Result<List<SalonEntity>>> getFeaturedSalons();

  Future<Result<List<SalonEntity>>> searchSalons(
    SearchSalonsParamsEntity params,
  );

  Future<Result<SalonDetailsEntity>> getSalonDetails(int salonId);
}
