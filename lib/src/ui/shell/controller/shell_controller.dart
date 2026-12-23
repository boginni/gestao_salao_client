import '../../app/controllers/app_controller.dart';
import '../../appointments/controllers/appointments_controller.dart';
import '../../explore/controllers/explore_controller.dart';
import '../shell_tab_enum.dart';
import 'shell_store.dart';

class ShellController {
  final ShellStore store;
  final AppController appController;
  final ExploreController exploreController;
  final AppointmentsController appointmentsController;

  const ShellController({
    required this.store,
    required this.appController,
    required this.exploreController,
    required this.appointmentsController,
  });

  void selectTab(ShellTabEnum tab) {
    store.selectedTab = tab;
  }
}
