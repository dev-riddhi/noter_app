import 'package:flutter/material.dart';
import 'package:noter_app_v2/providers/desktop/desktop_navigation_provider.dart';
import 'package:noter_app_v2/providers/desktop/desktop_theme_provider.dart';
import 'package:provider/provider.dart';

class Sidebar extends StatelessWidget {
  final bool isCollapsed;
  late final List<SidebarButtonData> items;

  Sidebar({super.key, required this.isCollapsed}) {
    items = SidebarButtonData.getData();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<DesktopThemeProvider, DesktopNavigationProvider>(
      builder:
          (context, desktopThemeProvider, desktopNavigationProvider, child) {
            return AnimatedContainer(
              color: desktopThemeProvider.sidebarTheme.backgroundColor,
              duration: Duration(milliseconds: 300),
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return SidebarButton(
                    isCollapsed: isCollapsed,
                    isActive: desktopNavigationProvider.currentIndex == index,
                    icon: items[index].icon,
                    text: items[index].text,
                    onTap: () {
                      desktopNavigationProvider.changeCurrentIndex(index);
                    },
                  );
                },
              ),
            );
          },
    );
  }
}

class SidebarButton extends StatefulWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  final double height;
  final bool isActive;
  final bool isCollapsed;

  const SidebarButton({
    super.key,
    this.height = 35,
    required this.isCollapsed,
    required this.isActive,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  State<SidebarButton> createState() => _SidebarButtonState();
}

class _SidebarButtonState extends State<SidebarButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<DesktopThemeProvider>(
        builder: (context, desktopThemeProvider, child) {
          return GestureDetector(
            onTap: () {
              setState(() {
                widget.onTap();
              });
            },
            child: AnimatedContainer(
              curve: Curves.easeInOut,
              duration: Duration(milliseconds: 300),
              padding: widget.isCollapsed
                  ? EdgeInsets.all(0)
                  : EdgeInsets.only(left: 10),
              height: widget.height,
              decoration: BoxDecoration(
                color: widget.isActive
                    ? desktopThemeProvider.sidebarButtonTheme.activeColor
                    : desktopThemeProvider.sidebarButtonTheme.inActiveColor,
                borderRadius: BorderRadius.circular(10),
              ),
              //duration: Duration(microseconds: 300),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: widget.isCollapsed
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  Icon(
                    widget.icon,
                    color: widget.isActive
                        ? desktopThemeProvider
                              .sidebarButtonTheme
                              .activeIconColor
                        : desktopThemeProvider.sidebarButtonTheme.iconColor,
                  ),

                  if (!widget.isCollapsed) SizedBox(width: 6),
                  if (!widget.isCollapsed)
                    Text(
                      widget.text,
                      style: widget.isActive
                          ? desktopThemeProvider
                                .sidebarButtonTheme
                                .activeTextStyle
                          : desktopThemeProvider.sidebarButtonTheme.textStyle,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class SidebarButtonData {
  final IconData icon;
  final String text;

  const SidebarButtonData({required this.icon, required this.text});

  static List<SidebarButtonData> getData() {
    return [
      SidebarButtonData(icon: Icons.home, text: "Home"),
      SidebarButtonData(icon: Icons.history, text: "History"),
      SidebarButtonData(icon: Icons.settings, text: "Setting"),
    ];
  }
}
