import 'package:flutter/material.dart';

import '../hfa_icos_models.dart';
import '../hfa_icos_rules.dart';

class RiskCard extends StatelessWidget {
  final HfaInputs inputs;

  const RiskCard({super.key, required this.inputs});

  Color _riskColor(String label, BuildContext context) => switch (label) {
    'Très élevé' => Colors.red,
    'Élevé' => Colors.orange,
    'Modéré' => Colors.amber,
    _ => Theme.of(context).colorScheme.primary,
  };

  String _labelForKey(String k, HfaInputs x) {
    final qtc = x.qtcF().toStringAsFixed(0);
    switch (k) {
      case 'HF/CTRCD':
        return 'IC / cardiomyopathie / CTRCD';
      case 'SevereVHD':
        return 'Valvulopathie sévère';
      case 'MI/PCI/CABG':
        return 'SCA/IM ou PCI/CABG';
      case 'StableAngina':
        return 'Angor stable';
      case 'PeripheralArteryDz':
        return 'Artériopathie périphérique';
      case 'AbnormalABPI':
        return 'ABPI anormal';
      case 'PulmonaryHtn':
        return 'HTAP';
      case 'ArterialThrombosisWithTki':
        return 'Thrombose artérielle (TKI)';
      case 'VTE':
        return 'MTEV (TVP/EP)';
      case 'FamilyThrombophilia':
        return 'ATCD familial thrombophilie';
      case 'Arrhythmia':
        return 'Arythmie (FA/Flutter/TV/VF)';
      case 'LVEF<50':
        return 'LVEF < 50 %';
      case 'LVEF50-54':
        return 'LVEF 50–54 %';
      case 'TroponinHigh':
        return 'Troponine élevée';
      case 'NPHigh':
        return 'BNP/NT-proBNP élevés';
      case 'Age':
        return 'Âge ${x.ageBand.label}';
      case 'HTA':
        return 'HTA';
      case 'CKD':
        return 'MRC/CKD';
      case 'Proteinuria':
        return 'Protéinurie';
      case 'DM':
        return 'Diabète';
      case 'Hyperlip':
        return 'Hyperlipidémie';
      case 'Risk10y>20':
        return 'Risque CV 10 ans > 20 %';
      case 'Smoker':
        return 'Fumeur';
      case 'Obesity':
        return 'Obésité (IMC>30)';
      case 'PriorAnthra':
        return 'Anthracyclines antérieures';
      case 'PriorTrastu':
        return 'Trastuzumab antérieur';
      case 'PriorNonAnthraChemo':
        return 'Chimio non-anthracycline antérieure';
      case 'ChestRT':
        return 'RT sein gauche / médiastin';
      case 'ConcurrentAnthraHer2':
        return 'Anthra + HER2 concomitants';
      case 'DexamethasoneHigh':
        return 'Dexaméthasone >160 mg/mois';
      case 'QTcHigh':
        return 'QTc élevé ≥480 ms ($qtc ms)';
      case 'QTcBorderline':
        return 'QTc limite ($qtc ms)';
      case 'PriorPICardiotox':
        return 'Cardiotoxicité PI antérieure';
      case 'CardiacAmyloidosis':
        return 'Amylose cardiaque';
      case 'PriorImiDCVToxicity':
        return 'Toxicité CV ImiD antérieure';
      case 'LVH':
        return 'HVG (hypertrophie VG)';
      default:
        return k;
    }
  }

  Map<RiskLevel, List<String>> _breakdown(HfaInputs x) {
    final out = {
      RiskLevel.VH: <String>[],
      RiskLevel.H: <String>[],
      RiskLevel.M2: <String>[],
      RiskLevel.M1: <String>[],
    };
    final t = x.therapy;
    final flags = buildFlags(x);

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
      if (rl == RiskLevel.none) continue;
      out[rl]!.add(_labelForKey(key, x));
    }
    return out;
  }

  Widget _block(String title, List<String> items, BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        ...items.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text('• $s'),
        )),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = computeRisk(inputs);
    final bd = _breakdown(inputs);

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            'Risque global : ${r.label}',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: _riskColor(r.label, context)),
          ),
          const SizedBox(height: 8),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: const Text('Détails des facteurs'),
              children: [
                _block('Très élevés', bd[RiskLevel.VH]!, context),
                _block('Élevés', bd[RiskLevel.H]!, context),
                _block('Modérés', bd[RiskLevel.M2]!, context),
                _block('Faibles', bd[RiskLevel.M1]!, context),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}