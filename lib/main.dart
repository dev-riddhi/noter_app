import 'dart:io';

import 'package:flutter/material.dart';
import 'package:noter_app_v2/providers/desktop/desktop_navigation_provider.dart';
import 'package:noter_app_v2/providers/desktop/desktop_theme_provider.dart';
import 'package:noter_app_v2/screens/desktop/desktop_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const NoterApp());
}

class NoterApp extends StatelessWidget {
  const NoterApp({super.key});

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      return MobileApp();
    }
    return DesktopApp();
  }
}

class DesktopApp extends StatelessWidget {
  const DesktopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DesktopThemeProvider()),
        ChangeNotifierProvider(
          create: (context) => DesktopNavigationProvider(),
        ),
      ],

      builder: (context, child) {
        return MaterialApp(home: DesktopScreen());
      },
    );
  }
}

class MobileApp extends StatelessWidget {
  const MobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp();
  }
}
