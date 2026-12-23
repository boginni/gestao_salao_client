import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/appointment_entity.dart';

class AppointmentsStore extends ChangeNotifier
    implements ValueListenable<AppointmentsStoreState> {
  AppointmentsStoreState _state = AppointmentsStoreState.initial();

  AppointmentsStoreState get state => _state;

  set state(AppointmentsStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  AppointmentsStoreState get value => _state;
}

sealed class AppointmentsStoreState {
  const AppointmentsStoreState();

  factory AppointmentsStoreState.initial() = AppointmentsStoreInitialState;

  factory AppointmentsStoreState.loading() = AppointmentsStoreLoadingState;

  factory AppointmentsStoreState.failure(Failure failure) =
      AppointmentsStoreFailureState;

  factory AppointmentsStoreState.empty() = AppointmentsStoreEmptyState;

  factory AppointmentsStoreState.success({
    required List<AppointmentEntity> upcomingAppointments,
    required List<AppointmentEntity> pastAppointments,
  }) = AppointmentsStoreSuccessState;
}

class AppointmentsStoreInitialState extends AppointmentsStoreState {
  const AppointmentsStoreInitialState();
}

class AppointmentsStoreLoadingState extends AppointmentsStoreState {
  const AppointmentsStoreLoadingState();
}

class AppointmentsStoreFailureState extends AppointmentsStoreState {
  const AppointmentsStoreFailureState(this.failure);

  final Failure failure;
}

class AppointmentsStoreEmptyState extends AppointmentsStoreState {
  const AppointmentsStoreEmptyState();
}

class AppointmentsStoreSuccessState extends AppointmentsStoreState {
  const AppointmentsStoreSuccessState({
    required this.upcomingAppointments,
    required this.pastAppointments,
  });

  final List<AppointmentEntity> upcomingAppointments;
  final List<AppointmentEntity> pastAppointments;
}
