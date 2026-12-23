import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/salon_details_entity.dart';

class SalonStore extends ChangeNotifier
    implements ValueListenable<SalonStoreState> {
  SalonStoreState _state = SalonStoreState.initial();

  SalonStoreState get state => _state;

  set state(SalonStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  SalonStoreState get value => _state;
}

sealed class SalonStoreState {
  const SalonStoreState();

  factory SalonStoreState.initial() = SalonStoreInitialState;

  factory SalonStoreState.loading() = SalonStoreLoadingState;

  factory SalonStoreState.failure(Failure failure) = SalonStoreFailureState;

  factory SalonStoreState.success(SalonDetailsEntity details) =
      SalonStoreSuccessState;
}

class SalonStoreInitialState extends SalonStoreState {
  const SalonStoreInitialState();
}

class SalonStoreLoadingState extends SalonStoreState {
  const SalonStoreLoadingState();
}

class SalonStoreFailureState extends SalonStoreState {
  const SalonStoreFailureState(this.failure);

  final Failure failure;
}

class SalonStoreSuccessState extends SalonStoreState {
  const SalonStoreSuccessState(this.details);

  final SalonDetailsEntity details;
}
