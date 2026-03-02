import 'package:flutter/material.dart';

import '../shared/therapy_class.dart';
import 'hfa_icos_label.dart';
import 'hfa_icos_models.dart';
import 'hfa_icos_rules.dart';

import 'widgets/chip_group.dart';
import 'widgets/chip_section_header.dart';
import 'widgets/esc_extract_card.dart';
import 'widgets/risk_card.dart';

class HfaIcosPage extends StatefulWidget {
  const HfaIcosPage({super.key});

  @override
  State<HfaIcosPage> createState() => _HfaIcosPageState();
}

class _HfaIcosPageState extends State<HfaIcosPage> {
  late final Map<TherapyClass, HfaInputs> _inputs = {
    for (final t in TherapyClass.values) t: HfaInputs(t),
  };

  InputDecoration dec(String label) =>
      const InputDecoration(isDense: true).copyWith(labelText: label);

  String _label(String key) => kHfaLabels[key] ?? key;

  Widget twoUp({required Widget left, required Widget right}) {
    return LayoutBuilder(builder: (context, c) {
      final twoCols = c.maxWidth >= 480;
      if (twoCols) {
        final w = (c.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: w, child: left),
            SizedBox(width: w, child: right),
          ],
        );
      }
      return Column(children: [left, const SizedBox(height: 12), right]);
    });
  }

  bool _getBool(HfaInputs x, String key) {
    switch (key) {
      case 'HF/CTRCD':
        return x.hfCtrcd;
      case 'SevereVHD':
        return x.severeVhd;
      case 'MI/PCI/CABG':
        return x.miPciCabg;
      case 'StableAngina':
        return x.stableAngina;
      case 'Arrhythmia':
        return x.arrhythmia;

      case 'PeripheralArteryDz':
        return x.peripheralArteryDz;
      case 'AbnormalABPI':
        return x.abnormalABPI;
      case 'PulmonaryHtn':
        return x.pulmonaryHtn;
      case 'ArterialThrombosisWithTki':
        return x.arterialThrombosisWithTki;

      case 'VTE':
        return x.vte;
      case 'FamilyThrombophilia':
        return x.familyThrombophilia;

      case 'HTA':
        return x.hta;
      case 'DM':
        return x.diab;
      case 'CKD':
        return x.ckd;
      case 'Proteinuria':
        return x.proteinuria;
      case 'Hyperlip':
        return x.hyperlip;
      case 'Risk10y>20':
        return x.risk10yOver20;
      case 'Smoker':
        return x.smoker;
      case 'Obesity':
        return x.obesity;

      case 'CardiacAmyloidosis':
        return x.cardiacAmyloidosis;
      case 'LVH':
        return x.lvHypertrophy;
      case 'PriorPICardiotox':
        return x.priorPICardiotox;
      case 'PriorImiDCVToxicity':
        return x.priorImiDCVToxicity;
    }
    return false;
  }

  void _setBool(HfaInputs x, String key, bool value) {
    switch (key) {
      case 'HF/CTRCD':
        x.hfCtrcd = value;
        return;
      case 'SevereVHD':
        x.severeVhd = value;
        return;
      case 'MI/PCI/CABG':
        x.miPciCabg = value;
        return;
      case 'StableAngina':
        x.stableAngina = value;
        return;
      case 'Arrhythmia':
        x.arrhythmia = value;
        return;

      case 'PeripheralArteryDz':
        x.peripheralArteryDz = value;
        return;
      case 'AbnormalABPI':
        x.abnormalABPI = value;
        return;
      case 'PulmonaryHtn':
        x.pulmonaryHtn = value;
        return;
      case 'ArterialThrombosisWithTki':
        x.arterialThrombosisWithTki = value;
        return;

      case 'VTE':
        x.vte = value;
        return;
      case 'FamilyThrombophilia':
        x.familyThrombophilia = value;
        return;

      case 'HTA':
        x.hta = value;
        return;
      case 'DM':
        x.diab = value;
        return;
      case 'CKD':
        x.ckd = value;
        return;
      case 'Proteinuria':
        x.proteinuria = value;
        return;
      case 'Hyperlip':
        x.hyperlip = value;
        return;
      case 'Risk10y>20':
        x.risk10yOver20 = value;
        return;
      case 'Smoker':
        x.smoker = value;
        return;
      case 'Obesity':
        x.obesity = value;
        return;

      case 'CardiacAmyloidosis':
        x.cardiacAmyloidosis = value;
        return;
      case 'LVH':
        x.lvHypertrophy = value;
        return;
      case 'PriorPICardiotox':
        x.priorPICardiotox = value;
        return;
      case 'PriorImiDCVToxicity':
        x.priorImiDCVToxicity = value;
        return;
    }
  }

  List<Widget> _cvHistoryChips(HfaInputs x, VisibleProfile p) {
    final keys = <String>[
      'HF/CTRCD',
      'SevereVHD',
      'MI/PCI/CABG',
      'StableAngina',
      'Arrhythmia',
      'PeripheralArteryDz',
      'AbnormalABPI',
      'PulmonaryHtn',
      'ArterialThrombosisWithTki',
      'VTE',
      'FamilyThrombophilia',
      'CardiacAmyloidosis',
      'PriorPICardiotox',
      'PriorImiDCVToxicity',
      'LVH', // (utilisé surtout proteasome)
    ];

    final out = <Widget>[];
    for (final k in keys) {
      if (!p.atcd.contains(k)) continue;
      out.add(
        FilterChip(
          label: Text(_label(k)),
          selected: _getBool(x, k),
          onSelected: (b) => setState(() => _setBool(x, k, b)),
        ),
      );
    }
    return out;
  }

  List<Widget> _riskFactorChips(HfaInputs x, VisibleProfile p) {
    final keys = <String>[
      'HTA',
      'DM',
      'CKD',
      'Proteinuria',
      'Hyperlip',
      'Risk10y>20',
      'Smoker',
      'Obesity',
    ];

    final out = <Widget>[];
    for (final k in keys) {
      if (!p.atcd.contains(k)) continue;
      out.add(
        FilterChip(
          label: Text(_label(k)),
          selected: _getBool(x, k),
          onSelected: (b) => setState(() => _setBool(x, k, b)),
        ),
      );
    }
    return out;
  }

  List<Widget> _exposureChips(HfaInputs x, VisibleProfile p) {
    final items = <Widget>[];

    void add(String key, String label, bool value, void Function(bool) set) {
      if (!p.exposures.contains(key)) return;
      items.add(
        FilterChip(
          label: Text(label),
          selected: value,
          onSelected: (b) => setState(() => set(b)),
        ),
      );
    }

    add('PriorAnthra', 'Anthracyclines antérieures', x.priorAnthracycline,
            (b) => x.priorAnthracycline = b);
    add('PriorTrastu', 'Trastuzumab antérieur', x.priorTrastuzumab,
            (b) => x.priorTrastuzumab = b);
    add('PriorNonAnthraChemo', 'Chimiothérapie non-anthracycline antérieure',
        x.priorNonAnthraChemo, (b) => x.priorNonAnthraChemo = b);
    add('ChestRT', 'Radiothérapie sein gauche / médiastin',
        x.chestRTLeftMediastinum, (b) => x.chestRTLeftMediastinum = b);
    add('ConcurrentAnthraHer2', 'Anthracyclines + HER2 concomitants',
        x.concurrentAnthraHer2, (b) => x.concurrentAnthraHer2 = b);
    add('DexamethasoneHigh', 'Dexaméthasone >160 mg/mois',
        x.highDoseDexamethasone, (b) => x.highDoseDexamethasone = b);

    return items;
  }

  Widget _therapyPage(TherapyClass t) {
    final x = _inputs[t]!;
    final p = profileFor(t);

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              twoUp(
                left: DropdownButtonFormField<AgeBand>(
                  value: x.ageBand,
                  decoration: dec('Âge'),
                  isExpanded: true,
                  items: AgeBand.values
                      .map((a) => DropdownMenuItem(
                    value: a,
                    child: Center(child: Text(a.label)),
                  ))
                      .toList(),
                  selectedItemBuilder: (_) => AgeBand.values
                      .map((a) => Center(child: Text(a.label)))
                      .toList(),
                  onChanged: (v) => setState(() => x.ageBand = v ?? x.ageBand),
                ),
                right: DropdownButtonFormField<Sex>(
                  value: x.sex,
                  decoration: dec('Sexe'),
                  items: const [
                    DropdownMenuItem(value: Sex.male, child: Text('Homme')),
                    DropdownMenuItem(value: Sex.female, child: Text('Femme')),
                  ],
                  onChanged: (v) => setState(() => x.sex = v ?? x.sex),
                ),
              ),

              const SizedBox(height: 14),

              ChipSectionHeader(title: 'Antécédents cardiovasculaires'),
              ChipGroup(chips: _cvHistoryChips(x, p)),

              const SizedBox(height: 16),

              ChipSectionHeader(title: 'Facteurs de risque'),
              ChipGroup(chips: _riskFactorChips(x, p)),

              if (p.showLvef) ...[
                const SizedBox(height: 16),
                ChipSectionHeader(title: 'Imagerie / biomarqueurs'),
                twoUp(
                  left: DropdownButtonFormField<LvefBand>(
                    value: x.lvefBand,
                    decoration: dec('FEVG'),
                    isExpanded: true,
                    items: LvefBand.values
                        .map((l) => DropdownMenuItem(
                      value: l,
                      child: Center(child: Text(l.label)),
                    ))
                        .toList(),
                    selectedItemBuilder: (_) => LvefBand.values
                        .map((l) => Center(child: Text(l.label)))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => x.lvefBand = v ?? x.lvefBand),
                  ),
                  right: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (p.showTroponin)
                        FilterChip(
                          label: const Text('Troponine élevée'),
                          selected: x.baselineTroponinHigh,
                          onSelected: (b) =>
                              setState(() => x.baselineTroponinHigh = b),
                        ),
                      if (p.showNP)
                        FilterChip(
                          label: const Text(
                              'Peptides natriurétiques élevés (BNP/NT-proBNP)'),
                          selected: x.baselineNPHigh,
                          onSelected: (b) =>
                              setState(() => x.baselineNPHigh = b),
                        ),
                      if (t == TherapyClass.proteasome)
                        FilterChip(
                          label: Text(_label('LVH')),
                          selected: x.lvHypertrophy,
                          onSelected: (b) =>
                              setState(() => x.lvHypertrophy = b),
                        ),
                    ],
                  ),
                ),
              ],

              if (p.showQTc) ...[
                const SizedBox(height: 16),
                ChipSectionHeader(title: 'ECG — intervalle QT'),
                SwitchListTile(
                  title: const Text('Je saisis QTc directement'),
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: x.qtcGiven,
                  onChanged: (b) => setState(() => x.qtcGiven = b),
                ),
                if (x.qtcGiven)
                  TextFormField(
                    initialValue:
                    x.qtcMs == 0 ? '' : x.qtcMs.toStringAsFixed(0),
                    decoration: dec('QTc (ms)'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) =>
                        setState(() => x.qtcMs = double.tryParse(v) ?? 0),
                  )
                else
                  twoUp(
                    left: TextFormField(
                      initialValue: x.qtMs.toStringAsFixed(0),
                      decoration: dec('QT mesuré (ms)'),
                      keyboardType: TextInputType.number,
                      onChanged: (v) => setState(
                              () => x.qtMs = double.tryParse(v) ?? x.qtMs),
                    ),
                    right: TextFormField(
                      initialValue: x.rrSec.toStringAsFixed(2),
                      decoration: dec('RR (s)'),
                      keyboardType: TextInputType.number,
                      onChanged: (v) => setState(
                              () => x.rrSec = double.tryParse(v) ?? x.rrSec),
                    ),
                  ),
                const SizedBox(height: 8),
                Text('QTcF estimé : ${x.qtcF().toStringAsFixed(0)} ms (Fridericia)'),
              ],

              const SizedBox(height: 16),

              ChipSectionHeader(title: 'Expositions pertinentes'),
              ChipGroup(chips: _exposureChips(x, p)),

              const SizedBox(height: 20),
              RiskCard(inputs: x),

              const SizedBox(height: 12),
            ],
          ),
        ),

        EscExtractCard(therapy: t),

        const Padding(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Text(
            '⚠️ Aide éducative alignée sur la logique HFA-ICOS (version simplifiée). '
                'À valider/adapter selon ESC et protocoles locaux.',
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = TherapyClass.values;

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('HFA-ICOS — par chimiothérapie'),
          bottom: TabBar(
            isScrollable: true,
            tabs: tabs.map((t) => Tab(text: t.label)).toList(),
          ),
        ),
        body: TabBarView(
          children: tabs.map(_therapyPage).toList(),
        ),
      ),
    );
  }
}