import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/salon_entity.dart';

class FeaturedSalonsStore extends ChangeNotifier
    implements ValueListenable<FeaturedSalonsStoreState> {
  FeaturedSalonsStoreState _state = FeaturedSalonsStoreState.initial();

  FeaturedSalonsStoreState get state => _state;

  set state(FeaturedSalonsStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  FeaturedSalonsStoreState get value => _state;
}

sealed class FeaturedSalonsStoreState {
  const FeaturedSalonsStoreState();

  factory FeaturedSalonsStoreState.initial() = FeaturedSalonsStoreInitialState;

  factory FeaturedSalonsStoreState.loading() = FeaturedSalonsStoreLoadingState;

  factory FeaturedSalonsStoreState.failure(Failure failure) =
      FeaturedSalonsStoreFailureState;

  factory FeaturedSalonsStoreState.empty() = FeaturedSalonsStoreEmptyState;

  factory FeaturedSalonsStoreState.success(List<SalonEntity> salons) =
      FeaturedSalonsStoreSuccessState;
}

class FeaturedSalonsStoreInitialState extends FeaturedSalonsStoreState {
  const FeaturedSalonsStoreInitialState();
}

class FeaturedSalonsStoreLoadingState extends FeaturedSalonsStoreState {
  const FeaturedSalonsStoreLoadingState();
}

class FeaturedSalonsStoreFailureState extends FeaturedSalonsStoreState {
  const FeaturedSalonsStoreFailureState(this.failure);

  final Failure failure;
}

class FeaturedSalonsStoreEmptyState extends FeaturedSalonsStoreState {
  const FeaturedSalonsStoreEmptyState();
}

class FeaturedSalonsStoreSuccessState extends FeaturedSalonsStoreState {
  const FeaturedSalonsStoreSuccessState(this.salons);

  final List<SalonEntity> salons;
}
