import 'package:flutter/material.dart';
import 'package:noter_app_v2/providers/desktop/desktop_theme_provider.dart';
import 'package:provider/provider.dart';

class InputField extends StatelessWidget {
  final bool obscureText;
  final String? hintText;
  final List<Widget>? actions;
  final bool readOnly;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final bool showBorder;
  const InputField({
    super.key,
    this.obscureText = false,
    this.hintText,
    this.actions,
    this.readOnly = false,
    this.prefixIcon,
    this.controller,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DesktopThemeProvider>(
      builder: (context, desktopThemeProvider, child) {
        return TextField(
          controller: controller,
          readOnly: readOnly,
          style: TextStyle(
            color: desktopThemeProvider.inputFieldTheme.textColor,
          ),
          obscureText: obscureText,
          cursorColor: desktopThemeProvider.inputFieldTheme.cursorColor,
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: actions != null
                ? SizedBox(
                    width: 100,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: actions!,
                    ),
                  )
                : null,
            hintText: hintText,
            suffixIconColor:
                desktopThemeProvider.inputFieldTheme.suffixIconColor,
            hintStyle: TextStyle(
              color: desktopThemeProvider.inputFieldTheme.hintTextColor,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: showBorder
                  ? BorderSide(
                      color: desktopThemeProvider.inputFieldTheme.borderColor,
                    )
                  : BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: showBorder
                  ? BorderSide(
                      color: desktopThemeProvider
                          .inputFieldTheme
                          .enabledBorderColor,
                    )
                  : BorderSide.none,
            ),
          ),
        );
      },
    );
  }
}
