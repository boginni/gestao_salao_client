import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_entity.dart';
import '../../app/extensions/context_extensions.dart';
import '../../salon/salon_route.dart';
import '../../settings/settings_route.dart';
import '../components/explore_header_component.dart';
import '../components/featured_salons/featured_salons_loading_component.dart';
import '../components/featured_salons/featured_salons_success_component.dart';
import '../components/salon_search/salon_search_empty_component.dart';
import '../components/salon_search/salon_search_failure_component.dart';
import '../components/salon_search/salon_search_loading_component.dart';
import '../components/salon_search/salon_search_success_component.dart';
import '../components/service_category_filter_component.dart';
import '../controllers/explore_controller.dart';
import '../controllers/featured_salons_store.dart';
import '../controllers/salon_search_store.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({
    super.key,
    required this.controller,
  });

  final ExploreController controller;

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  ExploreController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        controller.init();
      },
    );
  }

  void openSalon(SalonEntity salon) {
    context.pushRoute(SalonRoute(salonId: salon.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([
            controller.store,
            controller.featuredSalonsStore,
            controller.salonSearchStore,
          ]),
          builder: (context, child) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: ExploreHeaderComponent(
                    searchController: controller.store.searchController,
                    onSearch: controller.searchSalons,
                    onClearSearch: controller.clearSearch,
                    onOpenSettings: () => context.pushRoute(SettingsRoute()),
                  ),
                ),
                SliverToBoxAdapter(
                  child: ServiceCategoryFilterComponent(
                    selectedCategory: controller.store.selectedCategory,
                    onCategorySelected: controller.selectCategory,
                  ),
                ),
                switch (controller.featuredSalonsStore.state) {
                  FeaturedSalonsStoreInitialState() ||
                  FeaturedSalonsStoreEmptyState() ||
                  FeaturedSalonsStoreFailureState() =>
                    const SliverToBoxAdapter(),
                  FeaturedSalonsStoreLoadingState() =>
                    const FeaturedSalonsLoadingComponent(),
                  FeaturedSalonsStoreSuccessState(:final salons) =>
                    FeaturedSalonsSuccessComponent(
                      salons: salons,
                      onTapSalon: openSalon,
                    ),
                },
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
                    child: Text(
                      context.l10n.salons_near_you,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                switch (controller.salonSearchStore.state) {
                  SalonSearchStoreInitialState() => const SliverToBoxAdapter(),
                  SalonSearchStoreLoadingState() =>
                    const SalonSearchLoadingComponent(),
                  SalonSearchStoreFailureState() => SalonSearchFailureComponent(
                    onRetry: controller.searchSalons,
                  ),
                  SalonSearchStoreEmptyState() =>
                    const SalonSearchEmptyComponent(),
                  SalonSearchStoreSuccessState(:final salons) =>
                    SalonSearchSuccessComponent(
                      salons: salons,
                      onTapSalon: openSalon,
                    ),
                },
              ],
            );
          },
        ),
      ),
    );
  }
}
