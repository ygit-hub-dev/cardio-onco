import '../shared/therapy_class.dart';
import 'hfa_icos_models.dart';

RiskLevel mapFactor(TherapyClass t, String factor, HfaInputs x) {
  switch (factor) {
    case 'HF/CTRCD':
      return switch (t) {
        TherapyClass.anthracyclines ||
        TherapyClass.her2 ||
        TherapyClass.vegfi ||
        TherapyClass.proteasome ||
        TherapyClass.rafMek =>
        RiskLevel.VH,
        TherapyClass.bcrAbl => RiskLevel.H,
      };

    case 'SevereVHD':
      return switch (t) {
        TherapyClass.anthracyclines ||
        TherapyClass.her2 ||
        TherapyClass.rafMek =>
        RiskLevel.H,
        _ => RiskLevel.none,
      };

    case 'MI/PCI/CABG':
    case 'StableAngina':
      return switch (t) {
        TherapyClass.vegfi => RiskLevel.VH,
        TherapyClass.bcrAbl => RiskLevel.VH,
        TherapyClass.proteasome => RiskLevel.VH,
        TherapyClass.anthracyclines ||
        TherapyClass.her2 ||
        TherapyClass.rafMek =>
        RiskLevel.H,
        _ => RiskLevel.none,
      };

    case 'PeripheralArteryDz':
      return switch (t) {
        TherapyClass.vegfi || TherapyClass.bcrAbl || TherapyClass.proteasome =>
        RiskLevel.VH,
        _ => RiskLevel.none,
      };

    case 'AbnormalABPI':
      return t == TherapyClass.bcrAbl ? RiskLevel.H : RiskLevel.none;

    case 'ArterialThrombosisWithTki':
      return t == TherapyClass.bcrAbl ? RiskLevel.VH : RiskLevel.none;

    case 'PulmonaryHtn':
      return (t == TherapyClass.proteasome || t == TherapyClass.bcrAbl)
          ? RiskLevel.H
          : RiskLevel.none;

    case 'VTE':
      return switch (t) {
        TherapyClass.proteasome => RiskLevel.VH,
        TherapyClass.vegfi => RiskLevel.H,
        TherapyClass.bcrAbl => RiskLevel.M2,
        _ => RiskLevel.none,
      };

    case 'FamilyThrombophilia':
      return (t == TherapyClass.bcrAbl || t == TherapyClass.proteasome)
          ? RiskLevel.M1
          : RiskLevel.none;

    case 'Arrhythmia':
      return switch (t) {
        TherapyClass.rafMek => RiskLevel.M1,
        TherapyClass.anthracyclines ||
        TherapyClass.her2 ||
        TherapyClass.vegfi ||
        TherapyClass.bcrAbl ||
        TherapyClass.proteasome =>
        RiskLevel.M2,
      };

    case 'CardiacAmyloidosis':
      return t == TherapyClass.proteasome ? RiskLevel.VH : RiskLevel.none;

    case 'LVH':
      return t == TherapyClass.proteasome ? RiskLevel.M1 : RiskLevel.none;

    case 'QTcHigh':
      return switch (t) {
        TherapyClass.vegfi || TherapyClass.bcrAbl => RiskLevel.H,
        _ => RiskLevel.none,
      };

    case 'QTcBorderline':
      return switch (t) {
        TherapyClass.vegfi || TherapyClass.bcrAbl => RiskLevel.M2,
        _ => RiskLevel.none,
      };

    case 'LVEF<50':
      return RiskLevel.H;

    case 'LVEF50-54':
      return t == TherapyClass.bcrAbl ? RiskLevel.none : RiskLevel.M2;

    case 'TroponinHigh':
      return switch (t) {
        TherapyClass.her2 || TherapyClass.proteasome || TherapyClass.rafMek =>
        RiskLevel.M2,
        TherapyClass.anthracyclines || TherapyClass.vegfi => RiskLevel.M1,
        _ => RiskLevel.none,
      };

    case 'NPHigh':
      return switch (t) {
        TherapyClass.proteasome => RiskLevel.H,
        TherapyClass.her2 || TherapyClass.rafMek => RiskLevel.M2,
        TherapyClass.anthracyclines || TherapyClass.vegfi => RiskLevel.M1,
        _ => RiskLevel.none,
      };

    case 'Age':
      final a = x.ageBand;
      switch (t) {
        case TherapyClass.anthracyclines:
        case TherapyClass.her2:
          if (a == AgeBand.ge80) return RiskLevel.H;
          if (a == AgeBand.a65_74 || a == AgeBand.ge75) return RiskLevel.M2;
          return RiskLevel.none;

        case TherapyClass.vegfi:
          if (a == AgeBand.ge80 || a == AgeBand.ge75) return RiskLevel.H;
          if (a == AgeBand.a65_74) return RiskLevel.M1;
          return RiskLevel.none;

        case TherapyClass.bcrAbl:
          if (a == AgeBand.ge80 || a == AgeBand.ge75) return RiskLevel.H;
          if (a == AgeBand.a65_74) return RiskLevel.M2;
          if (a == AgeBand.a60_64) return RiskLevel.M1;
          return RiskLevel.none;

        case TherapyClass.proteasome:
          if (a == AgeBand.ge80 || a == AgeBand.ge75) return RiskLevel.H;
          if (a == AgeBand.a65_74) return RiskLevel.M1;
          return RiskLevel.none;

        case TherapyClass.rafMek:
          if (a == AgeBand.a65_74 || a == AgeBand.ge75 || a == AgeBand.ge80) {
            return RiskLevel.M1;
          }
          return RiskLevel.none;
      }

    case 'HTA':
      if (t == TherapyClass.vegfi) return RiskLevel.H;
      if (t == TherapyClass.bcrAbl || t == TherapyClass.rafMek) return RiskLevel.M2;
      return RiskLevel.M1;

    case 'CKD':
    case 'Proteinuria':
      return t == TherapyClass.vegfi ? RiskLevel.M1 : RiskLevel.none;

    case 'DM':
      return RiskLevel.M1;

    case 'Hyperlip':
      return (t == TherapyClass.vegfi || t == TherapyClass.proteasome)
          ? RiskLevel.M1
          : RiskLevel.none;

    case 'Risk10y>20':
      return (t == TherapyClass.anthracyclines ||
          t == TherapyClass.her2 ||
          t == TherapyClass.bcrAbl)
          ? RiskLevel.H
          : RiskLevel.none;

    case 'Smoker':
      return t == TherapyClass.bcrAbl ? RiskLevel.H : RiskLevel.M1;

    case 'Obesity':
      return RiskLevel.M1;

    case 'PriorAnthra':
      return switch (t) {
        TherapyClass.her2 => RiskLevel.M2,
        TherapyClass.anthracyclines ||
        TherapyClass.vegfi ||
        TherapyClass.proteasome ||
        TherapyClass.rafMek =>
        RiskLevel.H,
        _ => RiskLevel.none,
      };

    case 'PriorNonAnthraChemo':
      return t == TherapyClass.anthracyclines ? RiskLevel.M1 : RiskLevel.none;

    case 'PriorTrastu':
      return t == TherapyClass.her2 ? RiskLevel.VH : RiskLevel.none;

    case 'ChestRT':
      return switch (t) {
        TherapyClass.anthracyclines => RiskLevel.H,
        TherapyClass.her2 || TherapyClass.rafMek => RiskLevel.M2,
        TherapyClass.vegfi => RiskLevel.M1,
        TherapyClass.proteasome => RiskLevel.M1,
        _ => RiskLevel.none,
      };

    case 'PriorImiDCVToxicity':
      return t == TherapyClass.proteasome ? RiskLevel.H : RiskLevel.none;

    case 'PriorPICardiotox':
      return t == TherapyClass.proteasome ? RiskLevel.VH : RiskLevel.none;

    case 'ConcurrentAnthraHer2':
      return (t == TherapyClass.her2) ? RiskLevel.M1 : RiskLevel.none;

    case 'DexamethasoneHigh':
      return (t == TherapyClass.proteasome) ? RiskLevel.M1 : RiskLevel.none;

    default:
      return RiskLevel.none;
  }
}

Map<String, bool> buildFlags(HfaInputs x) {
  final qtc = x.qtcF();
  final qtcHigh = qtc >= 480;
  final qtcBorder =
  (x.sex == Sex.male) ? (qtc >= 450 && qtc < 480) : (qtc >= 460 && qtc < 480);

  return <String, bool>{
    'HF/CTRCD': x.hfCtrcd,
    'SevereVHD': x.severeVhd,
    'MI/PCI/CABG': x.miPciCabg,
    'StableAngina': x.stableAngina,
    'PeripheralArteryDz': x.peripheralArteryDz,
    'AbnormalABPI': x.abnormalABPI,
    'PulmonaryHtn': x.pulmonaryHtn,
    'ArterialThrombosisWithTki': x.arterialThrombosisWithTki,
    'VTE': x.vte,
    'FamilyThrombophilia': x.familyThrombophilia,
    'Arrhythmia': x.arrhythmia,
    'PriorPICardiotox': x.priorPICardiotox,
    'PriorImiDCVToxicity': x.priorImiDCVToxicity,
    'CardiacAmyloidosis': x.cardiacAmyloidosis,
    'LVH': x.lvHypertrophy,
    'LVEF<50': x.lvefBand == LvefBand.lt50,
    'LVEF50-54': x.lvefBand == LvefBand.a50_54,
    'TroponinHigh': x.baselineTroponinHigh,
    'NPHigh': x.baselineNPHigh,
    'Age': true,
    'HTA': x.hta,
    'CKD': x.ckd,
    'Proteinuria': x.proteinuria,
    'DM': x.diab,
    'Hyperlip': x.hyperlip,
    'Risk10y>20': x.risk10yOver20,
    'Smoker': x.smoker,
    'Obesity': x.obesity,
    'PriorAnthra': x.priorAnthracycline,
    'PriorTrastu': x.priorTrastuzumab,
    'PriorNonAnthraChemo': x.priorNonAnthraChemo,
    'ChestRT': x.chestRTLeftMediastinum,
    'ConcurrentAnthraHer2': x.concurrentAnthraHer2,
    'DexamethasoneHigh': x.highDoseDexamethasone,
    'QTcHigh': qtcHigh,
    'QTcBorderline': qtcBorder,
  };
}

RiskResult computeRisk(HfaInputs x) {
  final t = x.therapy;
  final flags = buildFlags(x);

  var highest = RiskLevel.none;
  var moderatePoints = 0;

  for (final entry in flags.entries) {
    final key = entry.key;
    final active = entry.value;

    RiskLevel rl;
    if (key == 'Age') {
      rl = mapFactor(t, 'Age', x);
    } else {
      if (!active) continue;
      rl = mapFactor(t, key, x);
    }

    if (rl == RiskLevel.VH) {
      highest = RiskLevel.VH;
    } else if (rl == RiskLevel.H && highest != RiskLevel.VH) {
      highest = RiskLevel.H;
    } else if (rl == RiskLevel.M1 || rl == RiskLevel.M2) {
      moderatePoints += pointsFor(rl);
    }
  }

  final label = (highest == RiskLevel.VH)
      ? 'Très élevé'
      : (highest == RiskLevel.H || moderatePoints >= 5)
      ? 'Élevé'
      : (moderatePoints >= 2)
      ? 'Modéré'
      : 'Faible';

  return RiskResult(label, highest, moderatePoints);
}

VisibleProfile profileFor(TherapyClass t) {
  switch (t) {
    case TherapyClass.anthracyclines:
      return const VisibleProfile(
        atcd: {
          'HTA',
          'DM',
          'CKD',
          'Smoker',
          'Obesity',
          'HF/CTRCD',
          'SevereVHD',
          'MI/PCI/CABG',
          'StableAngina',
          'Arrhythmia',
        },
        exposures: {'PriorAnthra', 'PriorNonAnthraChemo', 'ChestRT'},
        showQTc: false,
      );
    case TherapyClass.her2:
      return const VisibleProfile(
        atcd: {
          'HTA',
          'DM',
          'CKD',
          'Smoker',
          'Obesity',
          'HF/CTRCD',
          'SevereVHD',
          'MI/PCI/CABG',
          'StableAngina',
          'Arrhythmia',
        },
        exposures: {'PriorTrastu', 'PriorAnthra', 'ConcurrentAnthraHer2', 'ChestRT'},
        showQTc: false,
      );
    case TherapyClass.vegfi:
      return const VisibleProfile(
        atcd: {
          'HTA',
          'DM',
          'CKD',
          'Smoker',
          'Obesity',
          'MI/PCI/CABG',
          'PeripheralArteryDz',
          'VTE',
          'Arrhythmia',
          'StableAngina',
        },
        exposures: {'PriorAnthra', 'ChestRT'},
        showQTc: true,
      );
    case TherapyClass.bcrAbl:
      return const VisibleProfile(
        atcd: {
          'HTA',
          'DM',
          'CKD',
          'Smoker',
          'Obesity',
          'MI/PCI/CABG',
          'StableAngina',
          'PeripheralArteryDz',
          'AbnormalABPI',
          'ArterialThrombosisWithTki',
          'PulmonaryHtn',
          'VTE',
          'Arrhythmia',
        },
        exposures: {},
        showTroponin: false,
        showNP: false,
        showQTc: true,
      );
    case TherapyClass.proteasome:
      return const VisibleProfile(
        atcd: {
          'HTA',
          'DM',
          'CKD',
          'Smoker',
          'Obesity',
          'HF/CTRCD',
          'PriorPICardiotox',
          'PriorImiDCVToxicity',
          'VTE',
          'CardiacAmyloidosis',
          'MI/PCI/CABG',
          'StableAngina',
          'PeripheralArteryDz',
          'Arrhythmia',
          'LVH',
        },
        exposures: {'PriorAnthra', 'ChestRT', 'DexamethasoneHigh'},
        showQTc: false,
      );
    case TherapyClass.rafMek:
      return const VisibleProfile(
        atcd: {
          'HTA',
          'DM',
          'CKD',
          'Smoker',
          'Obesity',
          'HF/CTRCD',
          'MI/PCI/CABG',
          'SevereVHD',
          'Arrhythmia',
        },
        exposures: {'PriorAnthra', 'ChestRT'},
        showQTc: false,
      );
  }
}