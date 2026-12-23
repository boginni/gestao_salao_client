import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart' hide TestFailure;
import 'package:gestao_salao_client/src/domain/dto/entities/salon_entity.dart';
import 'package:gestao_salao_client/src/domain/dto/enums/service_category_enum.dart';
import 'package:gestao_salao_client/src/domain/dto/params/search_salons_params_entity.dart';
import 'package:gestao_salao_client/src/domain/repositories/salon_repository.dart';
import 'package:gestao_salao_client/src/ui/explore/controllers/explore_controller.dart';
import 'package:gestao_salao_client/src/ui/explore/controllers/explore_store.dart';
import 'package:gestao_salao_client/src/ui/explore/controllers/featured_salons_store.dart';
import 'package:gestao_salao_client/src/ui/explore/controllers/salon_search_store.dart';
import 'package:mocktail/mocktail.dart';

class MockSalonRepository extends Mock implements SalonRepository {}

const salon = SalonEntity(
  id: 1,
  name: 'Studio',
  neighborhood: 'Centro',
  address: 'Rua 1',
  openingHours: '09:00 – 18:00',
  rating: 4.5,
  reviewCount: 10,
  distanceInKm: 1,
  startingPriceInCents: 1000,
  isOpen: true,
  isFeatured: true,
  categories: [ServiceCategoryEnum.hair],
);

void main() {
  late MockSalonRepository repository;
  late ExploreStore store;
  late FeaturedSalonsStore featuredSalonsStore;
  late SalonSearchStore salonSearchStore;
  late ExploreController controller;

  setUpAll(() {
    registerFallbackValue(const SearchSalonsParamsEntity());
  });

  setUp(() {
    repository = MockSalonRepository();
    store = ExploreStore();
    featuredSalonsStore = FeaturedSalonsStore();
    salonSearchStore = SalonSearchStore();
    controller = ExploreController(
      repository,
      store: store,
      featuredSalonsStore: featuredSalonsStore,
      salonSearchStore: salonSearchStore,
    );
  });

  test(
    'given the repository returns salons '
    'when init is called '
    'then both stores reach the success state',
    () async {
      when(
        () => repository.getFeaturedSalons(),
      ).thenAnswer((_) async => const Result.success([salon]));
      when(
        () => repository.searchSalons(any()),
      ).thenAnswer((_) async => const Result.success([salon]));

      await controller.init();

      expect(featuredSalonsStore.state, isA<FeaturedSalonsStoreSuccessState>());
      expect(salonSearchStore.state, isA<SalonSearchStoreSuccessState>());
    },
  );

  test(
    'given a selected category and a typed query '
    'when selectCategory is called '
    'then searches with both and shows the empty state when nothing matches',
    () async {
      when(
        () => repository.searchSalons(any()),
      ).thenAnswer((_) async => const Result.success(<SalonEntity>[]));
      store.searchController.text = 'corte';

      await controller.selectCategory(ServiceCategoryEnum.nails);

      final params =
          verify(() => repository.searchSalons(captureAny())).captured.single
              as SearchSalonsParamsEntity;

      expect(params.query, 'corte');
      expect(params.category, ServiceCategoryEnum.nails);
      expect(store.selectedCategory, ServiceCategoryEnum.nails);
      expect(salonSearchStore.state, isA<SalonSearchStoreEmptyState>());
    },
  );

  test(
    'given the repository fails '
    'when searchSalons is called '
    'then sets the failure state and throws the failure',
    () async {
      when(
        () => repository.searchSalons(any()),
      ).thenAnswer((_) async => const Result.failure(TestFailure()));

      await expectLater(controller.searchSalons(), throwsA(isA<TestFailure>()));

      expect(salonSearchStore.state, isA<SalonSearchStoreFailureState>());
    },
  );
}
