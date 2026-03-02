// lib/features/shared/therapy_class.dart

enum TherapyClass {
  anthracyclines,
  her2,
  vegfi,
  bcrAbl,
  proteasome,
  rafMek,
}

extension TherapyClassX on TherapyClass {
  /// Label court affiché dans les tabs HFA-ICOS
  String get label {
    switch (this) {
      case TherapyClass.anthracyclines:
        return 'Anthracyclines';
      case TherapyClass.her2:
        return 'HER2-i';
      case TherapyClass.vegfi:
        return 'VEGF-i';
      case TherapyClass.bcrAbl:
        return 'BCR-ABL';
      case TherapyClass.proteasome:
        return 'Proteasom-i';
      case TherapyClass.rafMek:
        return 'RAF-MEK-i';
    }
  }

  /// Si un jour tu veux un label plus “clinique”
  String get fullLabel {
    switch (this) {
      case TherapyClass.anthracyclines:
        return 'Anthracyclines';
      case TherapyClass.her2:
        return 'HER2-targeted therapies';
      case TherapyClass.vegfi:
        return 'VEGF inhibitors';
      case TherapyClass.bcrAbl:
        return 'BCR-ABL tyrosine kinase inhibitors';
      case TherapyClass.proteasome:
        return 'Proteasome inhibitors';
      case TherapyClass.rafMek:
        return 'RAF / MEK inhibitors';
    }
  }
}

/// Conversion depuis label ESC
TherapyClass? therapyClassFromLabel(String label) {
  for (final t in TherapyClass.values) {
    if (t.label == label) return t;
  }
  return null;
}