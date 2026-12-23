import '../../../domain/architecture/route_failures.dart';
import '../../../domain/dto/params/book_appointment_params_entity.dart';
import '../../../domain/dto/params/get_available_time_slots_params_entity.dart';
import '../../../domain/dto/params/get_booking_options_params_entity.dart';
import '../../../domain/repositories/appointment_repository.dart';
import 'booking_store.dart';
import 'time_slots_store.dart';

class BookingController {
  final AppointmentRepository repository;
  final BookingStore store;
  final TimeSlotsStore timeSlotsStore;
  final int? salonId;
  final int? serviceId;

  const BookingController(
    this.repository, {
    required this.store,
    required this.timeSlotsStore,
    required this.salonId,
    required this.serviceId,
  });

  Future<void> init() async {
    final isFirstLoad = store.state is BookingStoreInitialState;

    if (isFirstLoad) {
      await loadBookingOptions();
    }
  }

  Future<void> loadBookingOptions() async {
    final salonId = this.salonId;
    final serviceId = this.serviceId;

    if (salonId == null || serviceId == null) {
      final failure = InvalidRouteParamsFailure(StackTrace.current);

      store.state = BookingStoreState.failure(failure);
      failure.throwError();
    }

    store.state = BookingStoreState.loading();

    final result = await repository.getBookingOptions(
      GetBookingOptionsParamsEntity(salonId: salonId, serviceId: serviceId),
    );

    if (result.isFailure) {
      store.state = BookingStoreState.failure(result.failure);
      result.failure.throwError();
    }

    final options = result.success;
    final firstAvailableDate = options.availableDates.firstOrNull;

    if (firstAvailableDate == null) {
      store.state = BookingStoreState.empty();

      return;
    }

    store.state = BookingStoreState.success(
      options: options,
      selectedDate: firstAvailableDate,
    );
    await loadTimeSlots();
  }

  Future<void> selectDate(DateTime date) async {
    final state = store.state;

    if (state is BookingStoreSuccessState) {
      store.state = state.withSelectedDate(date);
      await loadTimeSlots();
    }
  }

  void selectTimeSlot(DateTime timeSlot) {
    final state = store.state;

    if (state is BookingStoreSuccessState) {
      store.state = state.withSelectedTimeSlot(timeSlot);
    }
  }

  Future<void> loadTimeSlots() async {
    final state = store.state;

    if (state is BookingStoreSuccessState) {
      timeSlotsStore.state = TimeSlotsStoreState.loading();

      final result = await repository.getAvailableTimeSlots(
        GetAvailableTimeSlotsParamsEntity(
          salonId: state.options.salon.id,
          serviceId: state.options.service.id,
          date: state.selectedDate,
        ),
      );

      if (result.isFailure) {
        timeSlotsStore.state = TimeSlotsStoreState.failure(result.failure);
        result.failure.throwError();
      }

      final currentState = store.state;
      final isDateStillSelected =
          currentState is BookingStoreSuccessState &&
          currentState.selectedDate == state.selectedDate;

      if (isDateStillSelected == false) {
        return;
      }

      final timeSlots = result.success;

      if (timeSlots.isEmpty) {
        timeSlotsStore.state = TimeSlotsStoreState.empty();

        return;
      }

      timeSlotsStore.state = TimeSlotsStoreState.success(timeSlots);
    }
  }

  Future<bool> confirmBooking() async {
    final state = store.state;

    if (state case BookingStoreSuccessState(
      selectedTimeSlot: final DateTime selectedTimeSlot,
    )) {
      store.state = state.withIsBooking(true);

      final result = await repository.bookAppointment(
        BookAppointmentParamsEntity(
          salonId: state.options.salon.id,
          serviceId: state.options.service.id,
          scheduledAt: selectedTimeSlot,
        ),
      );

      store.state = state.withIsBooking(false);

      if (result.isFailure) {
        result.failure.throwError();
      }

      return true;
    }

    return false;
  }
}
