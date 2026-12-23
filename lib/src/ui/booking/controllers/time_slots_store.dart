import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

class TimeSlotsStore extends ChangeNotifier
    implements ValueListenable<TimeSlotsStoreState> {
  TimeSlotsStoreState _state = TimeSlotsStoreState.initial();

  TimeSlotsStoreState get state => _state;

  set state(TimeSlotsStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  TimeSlotsStoreState get value => _state;
}

sealed class TimeSlotsStoreState {
  const TimeSlotsStoreState();

  factory TimeSlotsStoreState.initial() = TimeSlotsStoreInitialState;

  factory TimeSlotsStoreState.loading() = TimeSlotsStoreLoadingState;

  factory TimeSlotsStoreState.failure(Failure failure) =
      TimeSlotsStoreFailureState;

  factory TimeSlotsStoreState.empty() = TimeSlotsStoreEmptyState;

  factory TimeSlotsStoreState.success(List<DateTime> timeSlots) =
      TimeSlotsStoreSuccessState;
}

class TimeSlotsStoreInitialState extends TimeSlotsStoreState {
  const TimeSlotsStoreInitialState();
}

class TimeSlotsStoreLoadingState extends TimeSlotsStoreState {
  const TimeSlotsStoreLoadingState();
}

class TimeSlotsStoreFailureState extends TimeSlotsStoreState {
  const TimeSlotsStoreFailureState(this.failure);

  final Failure failure;
}

class TimeSlotsStoreEmptyState extends TimeSlotsStoreState {
  const TimeSlotsStoreEmptyState();
}

class TimeSlotsStoreSuccessState extends TimeSlotsStoreState {
  const TimeSlotsStoreSuccessState(this.timeSlots);

  final List<DateTime> timeSlots;
}
