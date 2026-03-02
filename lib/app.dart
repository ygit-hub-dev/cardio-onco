// lib/app.dart
import 'package:flutter/material.dart';

import 'app_router.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

class CardioOncoApp extends StatelessWidget {
  const CardioOncoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController.mode,
      builder: (_, mode, __) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Cardio-Onco ESC · MVP',
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: mode,
          routerConfig: appRouter,
        );
      },
    );
  }
}