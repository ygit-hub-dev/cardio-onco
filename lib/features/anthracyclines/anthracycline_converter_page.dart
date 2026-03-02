import 'package:flutter/material.dart';
import 'anthracycline_equivalence.dart';
import 'widgets/anthracycline_risk_gauge.dart';

class AnthracyclineConverterPage extends StatefulWidget {
  const AnthracyclineConverterPage({super.key});

  @override
  State<AnthracyclineConverterPage> createState() => _AnthracyclineConverterPageState();
}

class _AnthracyclineConverterPageState extends State<AnthracyclineConverterPage> {
  final _doxo = TextEditingController();
  final _epi = TextEditingController();
  final _dauno = TextEditingController();
  final _mito = TextEditingController();
  final _idara = TextEditingController();

  double _parse(TextEditingController c) {
    final s = c.text.trim().replaceAll(',', '.');
    return double.tryParse(s) ?? 0;
  }

  double get _doxoEq => AnthracyclineEquivalence.doxoEqFrom(
    doxorubicin: _parse(_doxo),
    epirubicin: _parse(_epi),
    daunorubicin: _parse(_dauno),
    mitoxantrone: _parse(_mito),
    idarubicin: _parse(_idara),
  );

  InputDecoration _dec(String label) => InputDecoration(
    labelText: label,
    isDense: true,
    border: const OutlineInputBorder(),
    suffixText: 'mg/m²',
  );

  @override
  void dispose() {
    _doxo.dispose();
    _epi.dispose();
    _dauno.dispose();
    _mito.dispose();
    _idara.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final doxoEq = _doxoEq;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertisseur anthracyclines'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Entrer les doses cumulées (mg/m²). Conversion selon les ratios ESC de toxicité CV.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _doxo,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _dec('Doxorubicine (×1.0)'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _epi,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _dec('Épirubicine (×0.8)'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _dauno,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _dec('Daunorubicine (×0.6)'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _mito,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _dec('Mitoxantrone (×10.5)'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _idara,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _dec('Idarubicine (×5.0)'),
            onChanged: (_) => setState(() {}),
          ),

          const SizedBox(height: 16),
          AnthracyclineRiskGauge(doxoEq: doxoEq),

          const SizedBox(height: 10),
          Text(
            '⚠️ Aide au calcul. Interprétation clinique selon contexte, schémas et facteurs de risque.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}