import '../../../domain/architecture/route_failures.dart';
import '../../../domain/repositories/salon_repository.dart';
import 'salon_store.dart';

class SalonController {
  final SalonRepository repository;
  final SalonStore store;
  final int? salonId;

  const SalonController(
    this.repository, {
    required this.store,
    required this.salonId,
  });

  Future<void> init() async {
    final isFirstLoad = store.state is SalonStoreInitialState;

    if (isFirstLoad) {
      await loadSalon();
    }
  }

  Future<void> loadSalon() async {
    final salonId = this.salonId;

    if (salonId == null) {
      final failure = InvalidRouteParamsFailure(StackTrace.current);

      store.state = SalonStoreState.failure(failure);
      failure.throwError();
    }

    store.state = SalonStoreState.loading();

    final result = await repository.getSalonDetails(salonId);

    if (result.isFailure) {
      store.state = SalonStoreState.failure(result.failure);
      result.failure.throwError();
    }

    store.state = SalonStoreState.success(result.success);
  }
}
