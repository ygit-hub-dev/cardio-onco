import 'package:flutter/material.dart';

enum AnthracyclineRiskBand {
  green,
  amber,
  red,
  veryHigh,
}

class AnthracyclineRisk {
  // Doxorubicin-equivalent thresholds (mg/m²)
  static const double t1 = 250;
  static const double t2 = 400;
  static const double t3 = 550;

  static AnthracyclineRiskBand bandFor(double doxoEq) {
    if (doxoEq < t1) return AnthracyclineRiskBand.green;
    if (doxoEq < t2) return AnthracyclineRiskBand.amber;
    if (doxoEq < t3) return AnthracyclineRiskBand.red;
    return AnthracyclineRiskBand.veryHigh;
  }

  static String label(AnthracyclineRiskBand band) {
    switch (band) {
      case AnthracyclineRiskBand.green:
        return 'Bas';
      case AnthracyclineRiskBand.amber:
        return 'Modéré';
      case AnthracyclineRiskBand.red:
        return 'Élevé';
      case AnthracyclineRiskBand.veryHigh:
        return 'Très élevé';
    }
  }

  static Color color(BuildContext context, AnthracyclineRiskBand band) {
    // Keep simple and readable in light/dark
    switch (band) {
      case AnthracyclineRiskBand.green:
        return Colors.green;
      case AnthracyclineRiskBand.amber:
        return Colors.orange;
      case AnthracyclineRiskBand.red:
        return Colors.red;
      case AnthracyclineRiskBand.veryHigh:
        return Colors.purple;
    }
  }

  /// Normalizes dose for gauge [0..1] where 1 == t3 (>=550)
  static double gaugeValue(double doxoEq) {
    if (doxoEq <= 0) return 0;
    final v = doxoEq / t3;
    return v.clamp(0, 1);
  }
}