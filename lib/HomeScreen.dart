import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final Function(bool) onThemeChanged;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Главный экран")),

      drawer: NavigationDrawer(
        children: [
          DrawerHeader(child: Text("Меню")),

          SwitchListTile(
            title: Text("Тёмная тема"),
            value: isDark,
            onChanged: onThemeChanged,
          ),
        ],
      ),
    );
  }
}
