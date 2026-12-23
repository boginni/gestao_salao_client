import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/appointment_entity.dart';
import '../dto/entities/booking_options_entity.dart';
import '../dto/params/book_appointment_params_entity.dart';
import '../dto/params/get_available_time_slots_params_entity.dart';
import '../dto/params/get_booking_options_params_entity.dart';

abstract interface class AppointmentRepository {
  Future<Result<BookingOptionsEntity>> getBookingOptions(
    GetBookingOptionsParamsEntity params,
  );

  Future<Result<List<DateTime>>> getAvailableTimeSlots(
    GetAvailableTimeSlotsParamsEntity params,
  );

  Future<Result<AppointmentEntity>> bookAppointment(
    BookAppointmentParamsEntity params,
  );

  Future<Result<List<AppointmentEntity>>> getAppointments();
}
