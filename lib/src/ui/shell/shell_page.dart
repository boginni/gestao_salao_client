import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../appointments/pages/appointments_page.dart';
import '../explore/pages/explore_page.dart';
import 'controller/shell_controller.dart';
import 'shell_tab_enum.dart';

class ShellPage extends StatelessWidget {
  const ShellPage({
    required this.controller,
    super.key,
  });

  final ShellController controller;

  @override
  Widget build(BuildContext context) {
    final store = controller.store;

    return ListenableBuilder(
      listenable: store,
      builder: (context, child) {
        return Scaffold(
          body: IndexedStack(
            index: store.selectedTab.index,
            children: [
              ExplorePage(controller: controller.exploreController),
              AppointmentsPage(controller: controller.appointmentsController),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: store.selectedTab.index,
            onDestinationSelected: (index) {
              controller.selectTab(ShellTabEnum.values[index]);
            },
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.explore_outlined),
                selectedIcon: const Icon(Icons.explore),
                label: context.l10n.explore,
              ),
              NavigationDestination(
                icon: const Icon(Icons.event_note_outlined),
                selectedIcon: const Icon(Icons.event_note),
                label: context.l10n.appointments,
              ),
            ],
          ),
        );
      },
    );
  }
}
