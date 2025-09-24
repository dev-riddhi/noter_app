import 'package:flutter/material.dart';
import 'package:noter_app_v2/providers/desktop/desktop_theme_provider.dart';
import 'package:noter_app_v2/screens/desktop/widgets/input_field.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Consumer<DesktopThemeProvider>(
      builder: (context, value, child) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: size.height - 150,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      InputField(),
                      InputField(),
                      InputField(),
                      InputField(),
                      InputField(),
                      InputField(),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 120, child: Center(child: InputField())),
            ],
          ),
        );
      },
    );
  }
}
