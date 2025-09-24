import 'package:flutter/material.dart';
import 'package:noter_app_v2/screens/desktop/pages/history_page.dart';
import 'package:noter_app_v2/screens/desktop/pages/home_page.dart';
import 'package:noter_app_v2/screens/desktop/pages/setting_page.dart';
import 'package:noter_app_v2/screens/desktop/widgets/mainbody.dart';
import 'package:noter_app_v2/screens/desktop/widgets/sidebar.dart';

class DesktopScreen extends StatefulWidget {
  const DesktopScreen({super.key});

  @override
  State<DesktopScreen> createState() => _DesktopScreenState();
}

class _DesktopScreenState extends State<DesktopScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constrains) {
        return Scaffold(
          body: Row(
            children: [
              Expanded(
                flex: 2,
                child: Sidebar(isCollapsed: constrains.maxWidth < 800),
              ),
              Expanded(
                flex: 10,
                child: Mainbody(
                  pageIndex: 0,
                  children: [HomePage(), HistoryPage(), SettingPage()],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
