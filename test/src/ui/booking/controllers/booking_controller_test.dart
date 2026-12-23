import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestao_salao_client/src/domain/architecture/route_failures.dart';
import 'package:gestao_salao_client/src/domain/dto/params/book_appointment_params_entity.dart';
import 'package:gestao_salao_client/src/domain/repositories/appointment_repository.dart';
import 'package:gestao_salao_client/src/external/datasources/static_appointment_datasource.dart';
import 'package:gestao_salao_client/src/external/datasources/static_salon_datasource.dart';
import 'package:gestao_salao_client/src/external/repositories/appointment_repository_impl.dart';
import 'package:gestao_salao_client/src/external/stores/appointment_history_store.dart';
import 'package:gestao_salao_client/src/external/stores/salon_catalog_store.dart';
import 'package:gestao_salao_client/src/ui/booking/controllers/booking_controller.dart';
import 'package:gestao_salao_client/src/ui/booking/controllers/booking_store.dart';
import 'package:gestao_salao_client/src/ui/booking/controllers/time_slots_store.dart';
import 'package:mocktail/mocktail.dart';

class MockAppointmentRepository extends Mock implements AppointmentRepository {}

AppointmentRepository buildStaticRepository() {
  final catalogStore = SalonCatalogStore();

  return AppointmentRepositoryImpl(
    StaticSalonDatasource(catalogStore, responseDelay: Duration.zero),
    StaticAppointmentDatasource(
      catalogStore,
      AppointmentHistoryStore(),
      responseDelay: Duration.zero,
      currentTime: () => DateTime(2026, 12, 23, 8),
    ),
  );
}

void main() {
  late BookingStore store;
  late TimeSlotsStore timeSlotsStore;

  setUpAll(() {
    registerFallbackValue(
      BookAppointmentParamsEntity(
        salonId: 0,
        serviceId: 0,
        scheduledAt: DateTime(2026),
      ),
    );
  });

  setUp(() {
    store = BookingStore();
    timeSlotsStore = TimeSlotsStore();
  });

  test(
    'given a route without a service id '
    'when init is called '
    'then sets the failure state with InvalidRouteParamsFailure',
    () async {
      final controller = BookingController(
        MockAppointmentRepository(),
        store: store,
        timeSlotsStore: timeSlotsStore,
        salonId: 1,
        serviceId: null,
      );

      await expectLater(
        controller.init(),
        throwsA(isA<InvalidRouteParamsFailure>()),
      );

      final state = store.state as BookingStoreFailureState;

      expect(state.failure, isA<InvalidRouteParamsFailure>());
    },
  );

  test(
    'given a valid salon and service '
    'when the user picks a slot and confirms '
    'then the booking succeeds',
    () async {
      final controller = BookingController(
        buildStaticRepository(),
        store: store,
        timeSlotsStore: timeSlotsStore,
        salonId: 1,
        serviceId: 101,
      );

      await controller.init();

      final timeSlots =
          (timeSlotsStore.state as TimeSlotsStoreSuccessState).timeSlots;

      controller.selectTimeSlot(timeSlots.first);

      final isBooked = await controller.confirmBooking();
      final state = store.state as BookingStoreSuccessState;

      expect(isBooked, isTrue);
      expect(state.isBooking, isFalse);
      expect(state.selectedDate, DateTime(2026, 12, 23));
      expect(state.selectedTimeSlot, timeSlots.first);
    },
  );

  test(
    'given no slot was picked '
    'when confirmBooking is called '
    'then nothing is booked',
    () async {
      final repository = MockAppointmentRepository();
      final controller = BookingController(
        repository,
        store: store,
        timeSlotsStore: timeSlotsStore,
        salonId: 1,
        serviceId: 101,
      );

      final isBooked = await controller.confirmBooking();

      expect(isBooked, isFalse);
      verifyNever(() => repository.bookAppointment(any()));
    },
  );

  test(
    'given an unknown service '
    'when init is called '
    'then sets the failure state',
    () async {
      final controller = BookingController(
        buildStaticRepository(),
        store: store,
        timeSlotsStore: timeSlotsStore,
        salonId: 1,
        serviceId: 999,
      );

      await expectLater(controller.init(), throwsA(isA<Failure>()));

      expect(store.state, isA<BookingStoreFailureState>());
    },
  );
}
