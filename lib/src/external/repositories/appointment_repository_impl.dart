import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/architecture/salon_failures.dart';
import '../../domain/dto/entities/appointment_entity.dart';
import '../../domain/dto/entities/booking_options_entity.dart';
import '../../domain/dto/params/book_appointment_params_entity.dart';
import '../../domain/dto/params/get_available_time_slots_params_entity.dart';
import '../../domain/dto/params/get_booking_options_params_entity.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../datasources/appointment_datasource.dart';
import '../datasources/salon_datasource.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  final SalonDatasource salonDatasource;
  final AppointmentDatasource appointmentDatasource;

  const AppointmentRepositoryImpl(
    this.salonDatasource,
    this.appointmentDatasource,
  );

  @override
  Future<Result<BookingOptionsEntity>> getBookingOptions(
    GetBookingOptionsParamsEntity params,
  ) async {
    try {
      final salon = await salonDatasource.getSalon(params.salonId);
      final services = await salonDatasource.getSalonServices(params.salonId);
      final service = services
          .where((service) => service.id == params.serviceId)
          .firstOrNull;

      if (service == null) {
        throw SalonServiceNotFoundFailure(params.serviceId, StackTrace.current);
      }

      final availableDates = await appointmentDatasource.getAvailableDates(
        params.salonId,
      );

      return Result.success(
        BookingOptionsEntity(
          salon: salon,
          service: service,
          availableDates: availableDates,
        ),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<List<DateTime>>> getAvailableTimeSlots(
    GetAvailableTimeSlotsParamsEntity params,
  ) async {
    try {
      return Result.success(
        await appointmentDatasource.getAvailableTimeSlots(params),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<AppointmentEntity>> bookAppointment(
    BookAppointmentParamsEntity params,
  ) async {
    try {
      return Result.success(
        await appointmentDatasource.bookAppointment(params),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<List<AppointmentEntity>>> getAppointments() async {
    try {
      return Result.success(await appointmentDatasource.getAppointments());
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
