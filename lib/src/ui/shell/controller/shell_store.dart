import 'package:flutter/foundation.dart';

import '../shell_tab_enum.dart';

class ShellStore extends ChangeNotifier {
  ShellStore({ShellTabEnum initialTab = ShellTabEnum.explore})
    : _selectedTab = initialTab;

  ShellTabEnum _selectedTab;

  ShellTabEnum get selectedTab => _selectedTab;

  set selectedTab(ShellTabEnum newTab) {
    _selectedTab = newTab;
    notifyListeners();
  }
}
