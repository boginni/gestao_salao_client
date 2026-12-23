import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dto/entities/salon_details_entity.dart';
import '../../domain/dto/entities/salon_entity.dart';
import '../../domain/dto/params/search_salons_params_entity.dart';
import '../../domain/repositories/salon_repository.dart';
import '../datasources/salon_datasource.dart';

class SalonRepositoryImpl implements SalonRepository {
  final SalonDatasource datasource;

  const SalonRepositoryImpl(this.datasource);

  @override
  Future<Result<List<SalonEntity>>> getFeaturedSalons() async {
    try {
      return Result.success(await datasource.getFeaturedSalons());
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<List<SalonEntity>>> searchSalons(
    SearchSalonsParamsEntity params,
  ) async {
    try {
      return Result.success(await datasource.searchSalons(params));
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<SalonDetailsEntity>> getSalonDetails(int salonId) async {
    try {
      final salon = await datasource.getSalon(salonId);
      final services = await datasource.getSalonServices(salonId);

      return Result.success(
        SalonDetailsEntity(salon: salon, services: services),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
