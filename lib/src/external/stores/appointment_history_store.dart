import '../../domain/dto/entities/appointment_entity.dart';
import '../../domain/dto/enums/appointment_status_enum.dart';

class AppointmentHistoryStore {
  final appointments = <AppointmentEntity>[
    AppointmentEntity(
      id: 1,
      salonId: 2,
      salonName: 'Barbearia Navalha de Ouro',
      serviceName: 'Corte e barba',
      scheduledAt: DateTime(2026, 12, 5, 15, 30),
      priceInCents: 9000,
      durationInMinutes: 70,
      status: AppointmentStatusEnum.completed,
    ),
    AppointmentEntity(
      id: 2,
      salonId: 1,
      salonName: 'Studio Bella Donna',
      serviceName: 'Manicure e pedicure',
      scheduledAt: DateTime(2026, 11, 21, 10),
      priceInCents: 7000,
      durationInMinutes: 75,
      status: AppointmentStatusEnum.completed,
    ),
  ];
}
