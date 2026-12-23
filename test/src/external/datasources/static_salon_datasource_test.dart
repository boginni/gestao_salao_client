import 'package:flutter_test/flutter_test.dart';
import 'package:gestao_salao_client/src/domain/architecture/salon_failures.dart';
import 'package:gestao_salao_client/src/domain/dto/enums/service_category_enum.dart';
import 'package:gestao_salao_client/src/domain/dto/params/search_salons_params_entity.dart';
import 'package:gestao_salao_client/src/external/datasources/static_salon_datasource.dart';
import 'package:gestao_salao_client/src/external/stores/salon_catalog_store.dart';

void main() {
  late StaticSalonDatasource datasource;

  setUp(() {
    datasource = StaticSalonDatasource(
      SalonCatalogStore(),
      responseDelay: Duration.zero,
    );
  });

  group('searchSalons', () {
    test(
      'given no filters '
      'when searchSalons is called '
      'then returns every salon sorted by distance',
      () async {
        final salons = await datasource.searchSalons(
          const SearchSalonsParamsEntity(),
        );
        final distances = salons.map((salon) => salon.distanceInKm).toList();
        final sortedDistances = [...distances]..sort();

        expect(salons, hasLength(SalonCatalogStore().salons.length));
        expect(distances, sortedDistances);
      },
    );

    test(
      'given a category '
      'when searchSalons is called '
      'then returns only salons offering that category',
      () async {
        final salons = await datasource.searchSalons(
          const SearchSalonsParamsEntity(category: ServiceCategoryEnum.barber),
        );

        expect(salons.map((salon) => salon.id), unorderedEquals([2, 7]));
      },
    );

    test(
      'given a query matching a service name in another case '
      'when searchSalons is called '
      'then returns the salons offering that service',
      () async {
        final salons = await datasource.searchSalons(
          const SearchSalonsParamsEntity(query: '  PEDRAS quentes '),
        );

        expect(salons.map((salon) => salon.id), [4]);
      },
    );

    test(
      'given a query and a category that do not match together '
      'when searchSalons is called '
      'then returns no salons',
      () async {
        final salons = await datasource.searchSalons(
          const SearchSalonsParamsEntity(
            query: 'Navalha',
            category: ServiceCategoryEnum.nails,
          ),
        );

        expect(salons, isEmpty);
      },
    );
  });

  group('getSalon', () {
    test(
      'given an unknown id '
      'when getSalon is called '
      'then throws SalonNotFoundFailure',
      () async {
        await expectLater(
          datasource.getSalon(999),
          throwsA(isA<SalonNotFoundFailure>()),
        );
      },
    );
  });

  group('getFeaturedSalons', () {
    test(
      'given the seed catalog '
      'when getFeaturedSalons is called '
      'then returns only featured salons',
      () async {
        final salons = await datasource.getFeaturedSalons();

        expect(salons, isNotEmpty);
        expect(salons.every((salon) => salon.isFeatured), isTrue);
      },
    );
  });
}
