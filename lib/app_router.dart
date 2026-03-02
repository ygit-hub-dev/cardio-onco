import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/hfa_icos/hfa_icos_page.dart';
import 'features/home/home_page.dart';
import 'features/qt/qt_page.dart';
import 'features/search/search_page.dart';
import 'features/settings/settings_page.dart';
import 'features/settings/about_page.dart';
import 'features/guidelines/therapy_guidelines_page.dart';

// 👇 NOUVEL IMPORT
import 'features/anthracyclines/anthracycline_converter_page.dart';

final appRouter = GoRouter(
  routes: [

    // ---------------- HOME ----------------
    GoRoute(
      path: '/',
      builder: (_, __) => const HomePage(),
    ),

    GoRoute(
      path: '/hfa',
      builder: (context, state) => const HfaIcosPage(),
    ),

    // ---------------- QT ----------------
    GoRoute(
      path: '/qt',
      builder: (_, __) => const QtPage(),
    ),

    // ---------------- SEARCH ----------------
    GoRoute(
      path: '/search',
      builder: (_, __) => const SearchPage(),
    ),

    // ---------------- ESC GUIDELINES TABS ----------------
    GoRoute(
      path: '/guidelines/tabs',
      builder: (_, state) {
        final index =
            int.tryParse(state.uri.queryParameters['i'] ?? '') ?? 0;

        return TherapyGuidelinesTabsPage(
          initialIndex: index,
        );
      },
    ),

    // ---------------- ANTHRACYCLINE CONVERTER ----------------
    GoRoute(
      path: '/anthracycline-converter',
      builder: (_, __) => const AnthracyclineConverterPage(),
    ),

    // ---------------- SETTINGS ----------------
    GoRoute(
      path: '/settings',
      builder: (_, __) => const SettingsPage(),
      routes: [
        GoRoute(
          path: 'about',
          builder: (_, __) => const AboutPage(),
        ),
      ],
    ),
  ],
);