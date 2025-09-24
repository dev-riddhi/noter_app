import 'package:flutter/material.dart';
import 'package:noter_app_v2/providers/desktop/desktop_navigation_provider.dart';
import 'package:noter_app_v2/providers/desktop/desktop_theme_provider.dart';
import 'package:provider/provider.dart';

class Mainbody extends StatelessWidget {
  final int pageIndex;
  final List<Widget> children;
  const Mainbody({super.key, required this.children, required this.pageIndex});

  @override
  Widget build(BuildContext context) {
    return Consumer2<DesktopThemeProvider, DesktopNavigationProvider>(
      builder:
          (context, desktopThemeProvider, desktopNavigationProvider, child) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              color: desktopThemeProvider.mainbodyTheme.backgroundColor,
              child: IndexedStack(
                index: desktopNavigationProvider.currentIndex,
                children: children,
              ),
            );
          },
    );
  }
}
