import 'dart:math';

enum AnthracyclineAgent {
  doxorubicin,
  epirubicin,
  daunorubicin,
  mitoxantrone,
  idarubicin,
}

class AnthracyclineEquivalence {
  /// ESC – CV toxicity dose ratio (from your ESC table screenshot)
  static const Map<AnthracyclineAgent, double> toDoxoEqFactor = {
    AnthracyclineAgent.doxorubicin: 1.0,
    AnthracyclineAgent.epirubicin: 0.8,
    AnthracyclineAgent.daunorubicin: 0.6,
    AnthracyclineAgent.mitoxantrone: 10.5,
    AnthracyclineAgent.idarubicin: 5.0,
  };

  /// Returns doxorubicin-equivalent cumulative dose (mg/m²)
  static double doxoEqFrom({
    double doxorubicin = 0,
    double epirubicin = 0,
    double daunorubicin = 0,
    double mitoxantrone = 0,
    double idarubicin = 0,
  }) {
    final inputs = <AnthracyclineAgent, double>{
      AnthracyclineAgent.doxorubicin: doxorubicin,
      AnthracyclineAgent.epirubicin: epirubicin,
      AnthracyclineAgent.daunorubicin: daunorubicin,
      AnthracyclineAgent.mitoxantrone: mitoxantrone,
      AnthracyclineAgent.idarubicin: idarubicin,
    };

    double sum = 0;
    for (final e in inputs.entries) {
      final dose = max(0, e.value);
      sum += dose * (toDoxoEqFactor[e.key] ?? 0);
    }
    return sum;
  }
}