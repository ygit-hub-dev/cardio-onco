import 'dart:math';

import '../shared/therapy_class.dart';

enum Sex { male, female }

/// Niveau d’un facteur (logique HFA-ICOS simplifiée)
enum RiskLevel { none, M1, M2, H, VH }

int pointsFor(RiskLevel r) => switch (r) {
  RiskLevel.M1 => 1,
  RiskLevel.M2 => 2,
  _ => 0,
};

enum AgeBand {
  lt60('< 60'),
  a60_64('60–64'),
  a65_74('65–74'),
  ge75('≥ 75'),
  ge80('≥ 80');

  final String label;
  const AgeBand(this.label);
}

enum LvefBand {
  ge55('≥ 55 %'),
  a50_54('50–54 %'),
  lt50('< 50 %');

  final String label;
  const LvefBand(this.label);
}

double qtcFridericia({required double qtMs, required double rrSec}) {
  if (rrSec <= 0) return qtMs;
  return qtMs / pow(rrSec, 1 / 3);
}

/// Entrées utilisateur (par classe thérapeutique)
class HfaInputs {
  final TherapyClass therapy;

  Sex sex = Sex.male;

  // Démographie & FdR
  AgeBand ageBand = AgeBand.a65_74;
  bool hta = false;
  bool diab = false;
  bool ckd = false;
  bool proteinuria = false;
  bool hyperlip = false;
  bool smoker = false;
  bool obesity = false;
  bool risk10yOver20 = false;

  // ATCD CV
  bool hfCtrcd = false;
  bool severeVhd = false;
  bool miPciCabg = false;
  bool stableAngina = false;
  bool peripheralArteryDz = false;
  bool abnormalABPI = false;
  bool pulmonaryHtn = false;
  bool arterialThrombosisWithTki = false;
  bool vte = false;
  bool familyThrombophilia = false;
  bool arrhythmia = false;
  bool priorPICardiotox = false;
  bool priorImiDCVToxicity = false;
  bool cardiacAmyloidosis = false;
  bool lvHypertrophy = false;

  // Imagerie & biomarqueurs
  LvefBand lvefBand = LvefBand.ge55;
  bool baselineTroponinHigh = false;
  bool baselineNPHigh = false;

  // Expositions
  bool priorAnthracycline = false;
  bool priorTrastuzumab = false;
  bool priorNonAnthraChemo = false;
  bool chestRTLeftMediastinum = false;
  bool concurrentAnthraHer2 = false;
  bool highDoseDexamethasone = false;

  // QT / ECG
  bool qtcGiven = false;
  double qtMs = 420;
  double rrSec = 1.0;
  double qtcMs = 0; // si saisi directement

  HfaInputs(this.therapy);

  double qtcF() => qtcGiven ? qtcMs : qtcFridericia(qtMs: qtMs, rrSec: rrSec);
}

class RiskResult {
  final String label; // Faible / Modéré / Élevé / Très élevé
  final RiskLevel highest;
  final int moderatePoints;
  const RiskResult(this.label, this.highest, this.moderatePoints);
}

class VisibleProfile {
  final Set<String> atcd; // inclut FdR + ATCD + imagerie/ECG (si tu veux)
  final Set<String> exposures;
  final bool showLvef;
  final bool showTroponin;
  final bool showNP;
  final bool showQTc;

  const VisibleProfile({
    required this.atcd,
    required this.exposures,
    this.showLvef = true,
    this.showTroponin = true,
    this.showNP = true,
    this.showQTc = false,
  });
}