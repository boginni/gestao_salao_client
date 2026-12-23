import 'package:error_handler_with_result/error_handler_with_result.dart';

class SalonNotFoundFailure extends Failure {
  const SalonNotFoundFailure(this.salonId, super.stackTrace);

  final int salonId;

  @override
  bool get isFatal => false;

  @override
  String toString() => 'SalonNotFoundFailure: $salonId';
}

class SalonServiceNotFoundFailure extends Failure {
  const SalonServiceNotFoundFailure(this.serviceId, super.stackTrace);

  final int serviceId;

  @override
  bool get isFatal => false;

  @override
  String toString() => 'SalonServiceNotFoundFailure: $serviceId';
}

class TimeSlotUnavailableFailure extends Failure {
  const TimeSlotUnavailableFailure(this.scheduledAt, super.stackTrace);

  final DateTime scheduledAt;

  @override
  bool get isFatal => false;

  @override
  String toString() => 'TimeSlotUnavailableFailure: $scheduledAt';
}
