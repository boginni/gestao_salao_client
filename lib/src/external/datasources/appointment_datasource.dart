import '../../domain/dto/entities/appointment_entity.dart';
import '../../domain/dto/params/book_appointment_params_entity.dart';
import '../../domain/dto/params/get_available_time_slots_params_entity.dart';

abstract interface class AppointmentDatasource {
  Future<List<DateTime>> getAvailableDates(int salonId);

  Future<List<DateTime>> getAvailableTimeSlots(
    GetAvailableTimeSlotsParamsEntity params,
  );

  Future<AppointmentEntity> bookAppointment(BookAppointmentParamsEntity params);

  Future<List<AppointmentEntity>> getAppointments();
}
