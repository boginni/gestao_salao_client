import 'package:flutter_test/flutter_test.dart';
import 'package:gestao_salao_client/src/domain/architecture/salon_failures.dart';
import 'package:gestao_salao_client/src/domain/dto/enums/appointment_status_enum.dart';
import 'package:gestao_salao_client/src/domain/dto/params/book_appointment_params_entity.dart';
import 'package:gestao_salao_client/src/domain/dto/params/get_available_time_slots_params_entity.dart';
import 'package:gestao_salao_client/src/external/datasources/static_appointment_datasource.dart';
import 'package:gestao_salao_client/src/external/stores/appointment_history_store.dart';
import 'package:gestao_salao_client/src/external/stores/salon_catalog_store.dart';

void main() {
  final saturdayMorning = DateTime(2026, 12, 26, 10, 15);

  late AppointmentHistoryStore historyStore;
  late StaticAppointmentDatasource datasource;

  setUp(() {
    historyStore = AppointmentHistoryStore();
    datasource = StaticAppointmentDatasource(
      SalonCatalogStore(),
      historyStore,
      responseDelay: Duration.zero,
      currentTime: () => saturdayMorning,
    );
  });

  test(
    'given a booking window of 14 days '
    'when getAvailableDates is called '
    'then returns the days from today on, without Sundays',
    () async {
      final dates = await datasource.getAvailableDates(1);
      final hasSunday = dates.any((date) => date.weekday == DateTime.sunday);

      expect(dates.first, DateTime(2026, 12, 26));
      expect(dates, hasLength(12));
      expect(hasSunday, isFalse);
    },
  );

  test(
    'given today '
    'when getAvailableTimeSlots is called '
    'then returns only future slots within opening hours',
    () async {
      final slots = await datasource.getAvailableTimeSlots(
        GetAvailableTimeSlotsParamsEntity(
          salonId: 1,
          serviceId: 101,
          date: DateTime(2026, 12, 26),
        ),
      );
      final isEverySlotInFuture = slots.every(
        (slot) => slot.isAfter(saturdayMorning),
      );
      final isEverySlotBeforeClosing = slots.every((slot) => slot.hour < 19);

      expect(slots, isNotEmpty);
      expect(isEverySlotInFuture, isTrue);
      expect(isEverySlotBeforeClosing, isTrue);
    },
  );

  test(
    'given an available slot '
    'when bookAppointment is called '
    'then saves a scheduled appointment and the slot is no longer offered',
    () async {
      final date = DateTime(2026, 12, 28);
      final slotsParams = GetAvailableTimeSlotsParamsEntity(
        salonId: 2,
        serviceId: 201,
        date: date,
      );
      final slotsBefore = await datasource.getAvailableTimeSlots(slotsParams);
      final chosenSlot = slotsBefore.first;

      final appointment = await datasource.bookAppointment(
        BookAppointmentParamsEntity(
          salonId: 2,
          serviceId: 201,
          scheduledAt: chosenSlot,
        ),
      );
      final slotsAfter = await datasource.getAvailableTimeSlots(slotsParams);

      expect(appointment.status, AppointmentStatusEnum.scheduled);
      expect(appointment.serviceName, 'Corte masculino');
      expect(historyStore.appointments.first, appointment);
      expect(slotsAfter, isNot(contains(chosenSlot)));
    },
  );

  test(
    'given a slot that is already booked '
    'when bookAppointment is called again '
    'then throws TimeSlotUnavailableFailure',
    () async {
      final slots = await datasource.getAvailableTimeSlots(
        GetAvailableTimeSlotsParamsEntity(
          salonId: 2,
          serviceId: 201,
          date: DateTime(2026, 12, 28),
        ),
      );
      final params = BookAppointmentParamsEntity(
        salonId: 2,
        serviceId: 201,
        scheduledAt: slots.first,
      );

      await datasource.bookAppointment(params);

      await expectLater(
        datasource.bookAppointment(params),
        throwsA(isA<TimeSlotUnavailableFailure>()),
      );
    },
  );
}
