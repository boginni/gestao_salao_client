import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/salon_entity.dart';

class SalonSearchStore extends ChangeNotifier
    implements ValueListenable<SalonSearchStoreState> {
  SalonSearchStoreState _state = SalonSearchStoreState.initial();

  SalonSearchStoreState get state => _state;

  set state(SalonSearchStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  SalonSearchStoreState get value => _state;
}

sealed class SalonSearchStoreState {
  const SalonSearchStoreState();

  factory SalonSearchStoreState.initial() = SalonSearchStoreInitialState;

  factory SalonSearchStoreState.loading() = SalonSearchStoreLoadingState;

  factory SalonSearchStoreState.failure(Failure failure) =
      SalonSearchStoreFailureState;

  factory SalonSearchStoreState.empty() = SalonSearchStoreEmptyState;

  factory SalonSearchStoreState.success(List<SalonEntity> salons) =
      SalonSearchStoreSuccessState;
}

class SalonSearchStoreInitialState extends SalonSearchStoreState {
  const SalonSearchStoreInitialState();
}

class SalonSearchStoreLoadingState extends SalonSearchStoreState {
  const SalonSearchStoreLoadingState();
}

class SalonSearchStoreFailureState extends SalonSearchStoreState {
  const SalonSearchStoreFailureState(this.failure);

  final Failure failure;
}

class SalonSearchStoreEmptyState extends SalonSearchStoreState {
  const SalonSearchStoreEmptyState();
}

class SalonSearchStoreSuccessState extends SalonSearchStoreState {
  const SalonSearchStoreSuccessState(this.salons);

  final List<SalonEntity> salons;
}
