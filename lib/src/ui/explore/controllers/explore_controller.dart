import '../../../domain/dto/enums/service_category_enum.dart';
import '../../../domain/dto/params/search_salons_params_entity.dart';
import '../../../domain/repositories/salon_repository.dart';
import 'explore_store.dart';
import 'featured_salons_store.dart';
import 'salon_search_store.dart';

class ExploreController {
  final SalonRepository repository;
  final ExploreStore store;
  final FeaturedSalonsStore featuredSalonsStore;
  final SalonSearchStore salonSearchStore;

  const ExploreController(
    this.repository, {
    required this.store,
    required this.featuredSalonsStore,
    required this.salonSearchStore,
  });

  Future<void> init() async {
    final isFirstLoad = salonSearchStore.state is SalonSearchStoreInitialState;

    if (isFirstLoad) {
      await Future.wait([loadFeaturedSalons(), searchSalons()]);
    }
  }

  Future<void> loadFeaturedSalons() async {
    featuredSalonsStore.state = FeaturedSalonsStoreState.loading();

    final result = await repository.getFeaturedSalons();

    if (result.isFailure) {
      featuredSalonsStore.state = FeaturedSalonsStoreState.failure(
        result.failure,
      );
      result.failure.throwError();
    }

    final salons = result.success;

    if (salons.isEmpty) {
      featuredSalonsStore.state = FeaturedSalonsStoreState.empty();

      return;
    }

    featuredSalonsStore.state = FeaturedSalonsStoreState.success(salons);
  }

  Future<void> searchSalons() async {
    salonSearchStore.state = SalonSearchStoreState.loading();

    final result = await repository.searchSalons(
      SearchSalonsParamsEntity(
        query: store.searchController.text,
        category: store.selectedCategory,
      ),
    );

    if (result.isFailure) {
      salonSearchStore.state = SalonSearchStoreState.failure(result.failure);
      result.failure.throwError();
    }

    final salons = result.success;

    if (salons.isEmpty) {
      salonSearchStore.state = SalonSearchStoreState.empty();

      return;
    }

    salonSearchStore.state = SalonSearchStoreState.success(salons);
  }

  Future<void> selectCategory(ServiceCategoryEnum? category) async {
    store.selectedCategory = category;
    await searchSalons();
  }

  Future<void> clearSearch() async {
    store.searchController.clear();
    await searchSalons();
  }
}
