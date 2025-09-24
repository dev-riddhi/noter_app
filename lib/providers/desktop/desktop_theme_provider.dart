import 'package:flutter/material.dart';
import 'package:noter_app_v2/const/app_desktop_theme.dart';

class DesktopThemeProvider extends ChangeNotifier {
  late SidebarTheme sidebarTheme;
  late SidebarButtonTheme sidebarButtonTheme;
  late MainbodyTheme mainbodyTheme;
  late InputFieldTheme inputFieldTheme;

  bool _isdark = true;
  // late InputFieldTheme inputFieldTheme;

  DesktopThemeProvider() {
    sidebarTheme = AppDesktopTheme.sidebarThemeDark;
    sidebarButtonTheme = AppDesktopTheme.sidebarButtonThemeDark;
    mainbodyTheme = AppDesktopTheme.mainbodyThemeDark;
    inputFieldTheme = AppDesktopTheme.inputFieldThemeDark;
  }

  void changeTheme() {
    if (_isdark) {
      _isdark = false;
      sidebarTheme = AppDesktopTheme.sidebarThemeLight;
      sidebarButtonTheme = AppDesktopTheme.sidebarButtonThemeLight;
      mainbodyTheme = AppDesktopTheme.mainbodyThemeLight;
      inputFieldTheme = AppDesktopTheme.inputFieldThemeLight;
    } else {
      _isdark = true;
      sidebarTheme = AppDesktopTheme.sidebarThemeDark;
      sidebarButtonTheme = AppDesktopTheme.sidebarButtonThemeDark;
      mainbodyTheme = AppDesktopTheme.mainbodyThemeDark;
      inputFieldTheme = AppDesktopTheme.inputFieldThemeDark;
    }
    notifyListeners();
  }
}
