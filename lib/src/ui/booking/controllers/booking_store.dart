import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/booking_options_entity.dart';

class BookingStore extends ChangeNotifier
    implements ValueListenable<BookingStoreState> {
  BookingStoreState _state = BookingStoreState.initial();

  BookingStoreState get state => _state;

  set state(BookingStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  BookingStoreState get value => _state;
}

sealed class BookingStoreState {
  const BookingStoreState();

  factory BookingStoreState.initial() = BookingStoreInitialState;

  factory BookingStoreState.loading() = BookingStoreLoadingState;

  factory BookingStoreState.failure(Failure failure) = BookingStoreFailureState;

  factory BookingStoreState.empty() = BookingStoreEmptyState;

  factory BookingStoreState.success({
    required BookingOptionsEntity options,
    required DateTime selectedDate,
  }) = BookingStoreSuccessState;
}

class BookingStoreInitialState extends BookingStoreState {
  const BookingStoreInitialState();
}

class BookingStoreLoadingState extends BookingStoreState {
  const BookingStoreLoadingState();
}

class BookingStoreFailureState extends BookingStoreState {
  const BookingStoreFailureState(this.failure);

  final Failure failure;
}

class BookingStoreEmptyState extends BookingStoreState {
  const BookingStoreEmptyState();
}

class BookingStoreSuccessState extends BookingStoreState {
  const BookingStoreSuccessState({
    required this.options,
    required this.selectedDate,
    this.selectedTimeSlot,
    this.isBooking = false,
  });

  final BookingOptionsEntity options;
  final DateTime selectedDate;
  final DateTime? selectedTimeSlot;
  final bool isBooking;

  BookingStoreSuccessState withSelectedDate(DateTime date) {
    return BookingStoreSuccessState(options: options, selectedDate: date);
  }

  BookingStoreSuccessState withSelectedTimeSlot(DateTime timeSlot) {
    return BookingStoreSuccessState(
      options: options,
      selectedDate: selectedDate,
      selectedTimeSlot: timeSlot,
    );
  }

  BookingStoreSuccessState withIsBooking(bool isBooking) {
    return BookingStoreSuccessState(
      options: options,
      selectedDate: selectedDate,
      selectedTimeSlot: selectedTimeSlot,
      isBooking: isBooking,
    );
  }
}
