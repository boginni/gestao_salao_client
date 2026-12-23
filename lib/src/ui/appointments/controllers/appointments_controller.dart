import '../../../domain/dto/enums/appointment_status_enum.dart';
import '../../../domain/repositories/appointment_repository.dart';
import 'appointments_store.dart';

class AppointmentsController {
  final AppointmentRepository repository;
  final AppointmentsStore store;

  const AppointmentsController(
    this.repository, {
    required this.store,
  });

  Future<void> init() async {
    final isFirstLoad = store.state is AppointmentsStoreInitialState;

    if (isFirstLoad) {
      await loadAppointments();
    }
  }

  Future<void> loadAppointments() async {
    store.state = AppointmentsStoreState.loading();

    final result = await repository.getAppointments();

    if (result.isFailure) {
      store.state = AppointmentsStoreState.failure(result.failure);
      result.failure.throwError();
    }

    final appointments = result.success;

    if (appointments.isEmpty) {
      store.state = AppointmentsStoreState.empty();

      return;
    }

    final upcomingAppointments = appointments
        .where((appointment) {
          return appointment.status == AppointmentStatusEnum.scheduled;
        })
        .toList()
        .reversed
        .toList();
    final pastAppointments = appointments.where((appointment) {
      return appointment.status == AppointmentStatusEnum.completed;
    }).toList();

    store.state = AppointmentsStoreState.success(
      upcomingAppointments: upcomingAppointments,
      pastAppointments: pastAppointments,
    );
  }
}
