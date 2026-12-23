import 'package:error_handler_with_result/error_handler_with_result.dart';

class InvalidRouteParamsFailure extends Failure {
  const InvalidRouteParamsFailure([super.stackTrace = StackTrace.empty]);

  @override
  bool get isFatal => false;

  @override
  String toString() => 'InvalidRouteParamsFailure';
}
