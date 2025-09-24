import 'package:flutter/material.dart';
import 'package:noter_app_v2/const/app_color.dart';

class AppDesktopTheme {
  ////// Dark Themes
  ///
  static final SidebarTheme sidebarThemeDark = SidebarTheme(
    backgroundColor: AppColor.sidebarBackgroundDark,
  );
  static final SidebarButtonTheme sidebarButtonThemeDark = SidebarButtonTheme(
    inActiveColor: AppColor.sidebarButtonInActiveColorDark,
    activeColor: AppColor.sidebarButtonActiveColorDark,
    iconColor: AppColor.sidebarButtonIconInActiveColorDark,
    activeIconColor: AppColor.sidebarButtonIconActiveColorDark,
    textStyle: TextStyle(
      color: AppColor.sidebarButtonTextInActiveColorDark,
      fontSize: 16,
    ),
    activeTextStyle: TextStyle(
      color: AppColor.sidebarButtonTextActiveColorDark,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  );
  static final MainbodyTheme mainbodyThemeDark = MainbodyTheme(
    backgroundColor: AppColor.mainbodyBackgroundDark,
  );

  static final InputFieldTheme inputFieldThemeDark = InputFieldTheme(
    borderColor: AppColor.borderColorDark,
    enabledBorderColor: AppColor.enabledBorderColorDark,
    hintTextColor: AppColor.hintTextColorDark,
    suffixIconColor: AppColor.suffixIconColorDark,
    textColor: AppColor.textColorDark,
    cursorColor: AppColor.cursorColorDark,
  );

  ////////
  //////// Light themes

  static final SidebarTheme sidebarThemeLight = SidebarTheme(
    backgroundColor: AppColor.sidebarBackgroundLight,
  );
  static final SidebarButtonTheme sidebarButtonThemeLight = SidebarButtonTheme(
    inActiveColor: AppColor.sidebarButtonInActiveColorLight,
    activeColor: AppColor.sidebarButtonActiveColorLight,
    iconColor: AppColor.sidebarButtonIconInActiveColorLight,
    activeIconColor: AppColor.sidebarButtonIconActiveColorLight,
    textStyle: TextStyle(
      color: AppColor.sidebarButtonTextInActiveColorLight,
      fontSize: 16,
    ),
    activeTextStyle: TextStyle(
      color: AppColor.sidebarButtonTextActiveColorLight,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  );
  static final MainbodyTheme mainbodyThemeLight = MainbodyTheme(
    backgroundColor: AppColor.mainbodyBackgroundLight,
  );
  static final InputFieldTheme inputFieldThemeLight = InputFieldTheme(
    borderColor: AppColor.borderColorLight,
    enabledBorderColor: AppColor.enabledBorderColorLight,
    hintTextColor: AppColor.hintTextColorLight,
    suffixIconColor: AppColor.suffixIconColorLight,
    textColor: AppColor.textColorLight,
    cursorColor: AppColor.cursorColorLight,
  );
}

class SidebarTheme {
  final Color backgroundColor;

  SidebarTheme({required this.backgroundColor});
}

class MainbodyTheme {
  final Color backgroundColor;
  MainbodyTheme({required this.backgroundColor});
}

class SidebarButtonTheme {
  final Color activeColor;
  final Color inActiveColor;
  final Color iconColor;
  final Color activeIconColor;
  final TextStyle textStyle;
  final TextStyle activeTextStyle;
  const SidebarButtonTheme({
    required this.inActiveColor,
    required this.activeColor,
    required this.iconColor,
    required this.activeIconColor,
    required this.textStyle,
    required this.activeTextStyle,
  });
}

class InputFieldTheme {
  final Color enabledBorderColor;
  final Color borderColor;
  final Color suffixIconColor;
  final Color hintTextColor;
  final Color textColor;
  final Color cursorColor;
  InputFieldTheme({
    required this.borderColor,
    required this.enabledBorderColor,
    required this.hintTextColor,
    required this.suffixIconColor,
    required this.textColor,
    required this.cursorColor,
  });
}
