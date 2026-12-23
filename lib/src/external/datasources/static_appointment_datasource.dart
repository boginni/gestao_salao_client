import '../../domain/architecture/salon_failures.dart';
import '../../domain/dto/entities/appointment_entity.dart';
import '../../domain/dto/enums/appointment_status_enum.dart';
import '../../domain/dto/params/book_appointment_params_entity.dart';
import '../../domain/dto/params/get_available_time_slots_params_entity.dart';
import '../stores/appointment_history_store.dart';
import '../stores/salon_catalog_store.dart';
import 'appointment_datasource.dart';

/// The in-memory stand-in for [AppointmentDatasource] until the API exists.
///
/// QUIRK: some slots show as taken by others, see [_isSlotTakenByOthers].
class StaticAppointmentDatasource implements AppointmentDatasource {
  final SalonCatalogStore catalogStore;
  final AppointmentHistoryStore historyStore;
  final Duration responseDelay;
  final DateTime Function() currentTime;
  final int bookingWindowInDays;
  final int openingHour;
  final int closingHour;
  final int slotLengthInMinutes;

  const StaticAppointmentDatasource(
    this.catalogStore,
    this.historyStore, {
    this.responseDelay = const Duration(milliseconds: 400),
    this.currentTime = DateTime.now,
    this.bookingWindowInDays = 14,
    this.openingHour = 9,
    this.closingHour = 19,
    this.slotLengthInMinutes = 30,
  });

  @override
  Future<List<DateTime>> getAvailableDates(int salonId) async {
    await Future.delayed(responseDelay);

    final now = currentTime();
    final today = DateTime(now.year, now.month, now.day);
    final availableDates = <DateTime>[];

    for (var dayOffset = 0; dayOffset < bookingWindowInDays; dayOffset++) {
      final date = DateTime(today.year, today.month, today.day + dayOffset);
      final isSunday = date.weekday == DateTime.sunday;

      if (isSunday) {
        continue;
      }

      availableDates.add(date);
    }

    return List.unmodifiable(availableDates);
  }

  @override
  Future<List<DateTime>> getAvailableTimeSlots(
    GetAvailableTimeSlotsParamsEntity params,
  ) async {
    await Future.delayed(responseDelay);

    final now = currentTime();
    final date = params.date;
    final availableSlots = <DateTime>[];
    final openingMinute = openingHour * 60;
    final closingMinute = closingHour * 60;

    for (
      var minuteOfDay = openingMinute;
      minuteOfDay < closingMinute;
      minuteOfDay += slotLengthInMinutes
    ) {
      final slot = DateTime(date.year, date.month, date.day, 0, minuteOfDay);
      final isInThePast = slot.isBefore(now);
      final isTaken = _isSlotTaken(params.salonId, params.serviceId, slot);

      if (isInThePast || isTaken) {
        continue;
      }

      availableSlots.add(slot);
    }

    return List.unmodifiable(availableSlots);
  }

  @override
  Future<AppointmentEntity> bookAppointment(
    BookAppointmentParamsEntity params,
  ) async {
    await Future.delayed(responseDelay);

    final salon = catalogStore.salons
        .where((salon) => salon.id == params.salonId)
        .firstOrNull;
    final service = catalogStore.services
        .where((service) => service.id == params.serviceId)
        .firstOrNull;

    if (salon == null) {
      throw SalonNotFoundFailure(params.salonId, StackTrace.current);
    }

    if (service == null) {
      throw SalonServiceNotFoundFailure(params.serviceId, StackTrace.current);
    }

    final isTaken = _isSlotTaken(salon.id, service.id, params.scheduledAt);

    if (isTaken) {
      throw TimeSlotUnavailableFailure(params.scheduledAt, StackTrace.current);
    }

    final appointment = AppointmentEntity(
      id: historyStore.appointments.length + 1,
      salonId: salon.id,
      salonName: salon.name,
      serviceName: service.name,
      scheduledAt: params.scheduledAt,
      priceInCents: service.priceInCents,
      durationInMinutes: service.durationInMinutes,
      status: AppointmentStatusEnum.scheduled,
    );

    historyStore.appointments.insert(0, appointment);

    return appointment;
  }

  @override
  Future<List<AppointmentEntity>> getAppointments() async {
    await Future.delayed(responseDelay);

    final appointments = historyStore.appointments.toList();

    appointments.sort(
      (firstAppointment, secondAppointment) =>
          secondAppointment.scheduledAt.compareTo(firstAppointment.scheduledAt),
    );

    return List.unmodifiable(appointments);
  }

  bool _isSlotTaken(int salonId, int serviceId, DateTime slot) {
    final isBookedByUser = historyStore.appointments.any((appointment) {
      final isSameSalon = appointment.salonId == salonId;
      final isSameTime = appointment.scheduledAt == slot;

      return isSameSalon && isSameTime;
    });

    return isBookedByUser || _isSlotTakenByOthers(salonId, serviceId, slot);
  }

  bool _isSlotTakenByOthers(int salonId, int serviceId, DateTime slot) {
    final slotIndex = (slot.hour * 60 + slot.minute) ~/ slotLengthInMinutes;
    final pseudoRandomSeed = slot.day * 7 + slotIndex * 5 + salonId + serviceId;

    return pseudoRandomSeed % 3 == 0;
  }
}
