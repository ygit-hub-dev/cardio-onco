import 'package:flutter/material.dart';

class ThemeController {
  final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.dark);

  bool get isDark => mode.value == ThemeMode.dark;

  void toggle(bool dark) {
    mode.value = dark ? ThemeMode.dark : ThemeMode.light;
  }

  void dispose() => mode.dispose();
}

final themeController = ThemeController();