import 'package:flutter/material.dart';
import 'package:noter_app_v2/screens/desktop/widgets/input_field.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  Widget keyTileBuilder({required int itemCount, required Widget tile}) {
    return Column(children: [for (int i = 0; i < itemCount; i++) tile]);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("App Theme", style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            SettingTile(),
            SizedBox(height: 50),
            Text("List of keys", style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            keyTileBuilder(itemCount: 10, tile: SettingKeyTile()),
          ],
        ),
      ),
    );
  }
}

class SettingTitleTile extends StatelessWidget {
  const SettingTitleTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text("data"),
          Row(
            children: [IconButton(onPressed: () {}, icon: Icon(Icons.add))],
          ),
        ],
      ),
    );
  }
}

class SettingKeyTile extends StatefulWidget {
  const SettingKeyTile({super.key});

  @override
  State<SettingKeyTile> createState() => _SettingKeyTileState();
}

class _SettingKeyTileState extends State<SettingKeyTile> {
  bool _readOnly = true;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: InputField(
          readOnly: _readOnly,
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  _readOnly = !_readOnly;
                });
              },
              icon: Icon(Icons.edit, color: Colors.greenAccent),
            ),
            SizedBox(width: 5),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.delete, color: Colors.redAccent),
            ),
            // SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}

class SettingTile extends StatelessWidget {
  const SettingTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [Icon(Icons.delete), Text("data")]),
            SimpleSwitch(onTap: (p0) {}),
          ],
        ),
      ),
    );
  }
}

class SimpleSwitch extends StatefulWidget {
  final void Function(bool) onTap;
  const SimpleSwitch({super.key, required this.onTap});

  @override
  State<SimpleSwitch> createState() => _SimpleSwitchState();
}

class _SimpleSwitchState extends State<SimpleSwitch> {
  bool _isActive = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isActive = !_isActive;
          widget.onTap(_isActive);
        });
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          height: 25,
          width: 45,
          padding: EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: _isActive
                ? Colors.blueAccent
                : const Color.fromARGB(255, 204, 204, 204),
            borderRadius: BorderRadius.circular(15),
          ),
          child: AnimatedAlign(
            alignment: _isActive ? Alignment.centerRight : Alignment.centerLeft,
            duration: Duration(milliseconds: 200),
            child: Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.circular(15),
              ),
              height: 20,
              width: 20,
            ),
          ),
        ),
      ),
    );
  }
}
