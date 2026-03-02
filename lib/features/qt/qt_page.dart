import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';

import 'qt_math.dart';

enum RRUnit { ms, mm, bpm }
enum QTUnit { ms, mm }

class QtPage extends StatefulWidget {
  const QtPage({super.key});

  @override
  State<QtPage> createState() => _QtPageState();
}

class _QtPageState extends State<QtPage> {
  double? _qtValue;
  QTUnit _qtUnit = QTUnit.ms;

  double? _rrValue;
  RRUnit _rrUnit = RRUnit.ms;

  int _paperSpeed = 25; // 25 ou 50 mm/s

  final _qtCtrl = TextEditingController();
  final _rrCtrl = TextEditingController();

  @override
  void dispose() {
    _qtCtrl.dispose();
    _rrCtrl.dispose();
    super.dispose();
  }

  // ---------- Conversions ----------
  double? _qtMs() {
    final v = _qtValue;
    if (v == null || v <= 0) return null;

    switch (_qtUnit) {
      case QTUnit.ms:
        return v;
      case QTUnit.mm:
      // ms = (mm / (mm/s)) * 1000
        return (v / _paperSpeed) * 1000.0;
    }
  }

  double? _rrSec() {
    final v = _rrValue;
    if (v == null || v <= 0) return null;

    switch (_rrUnit) {
      case RRUnit.ms:
        return v / 1000.0;
      case RRUnit.mm:
      // s = mm / (mm/s)
        return v / _paperSpeed;
      case RRUnit.bpm:
      // RR(s) = 60 / FC
        return 60.0 / v;
    }
  }

  double? _hrBpm() {
    final rr = _rrSec();
    if (rr == null || rr <= 0) return null;
    return 60.0 / rr;
  }

  double? _qtcBazettMs() {
    final qt = _qtMs();
    final rr = _rrSec();
    if (qt == null || rr == null) return null;

    final v = qtcBazett(qtMs: qt, rrSec: rr);
    if (v.isNaN || v.isInfinite) return null;
    return v;
  }

  double? _qtcFridericiaMs() {
    final qt = _qtMs();
    final rr = _rrSec();
    if (qt == null || rr == null) return null;

    final v = qtcFridericia(qtMs: qt, rrSec: rr);
    if (v.isNaN || v.isInfinite) return null;
    return v;
  }

  // ---------- UI helpers ----------
  String _fmt(double? v, {int digits = 0}) {
    if (v == null || v.isNaN || v.isInfinite) return '—';
    return v.toStringAsFixed(digits);
  }

  InputDecoration _dec(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
    filled: true,
  );

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cs = t.colorScheme;

    final rrS = _rrSec();
    final qtMs = _qtMs();
    final hr = _hrBpm();
    final qtcB = _qtcBazettMs();
    final qtcF = _qtcFridericiaMs();

    final needsPaperSpeed = (_qtUnit == QTUnit.mm || _rrUnit == RRUnit.mm);

    return Scaffold(
      appBar: AppBar(title: const Text('QT calculator')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Entrées', style: t.textTheme.titleLarge),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _qtCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: _dec('QT'),
                  onChanged: (s) => setState(() {
                    _qtValue = double.tryParse(s.replaceAll(',', '.'));
                  }),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: DropdownButtonFormField<QTUnit>(
                  value: _qtUnit,
                  decoration: _dec('Unité QT'),
                  items: const [
                    DropdownMenuItem(value: QTUnit.ms, child: Text('ms')),
                    DropdownMenuItem(value: QTUnit.mm, child: Text('mm')),
                  ],
                  onChanged: (u) => setState(() => _qtUnit = u ?? QTUnit.ms),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _rrCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: _dec('RR'),
                  onChanged: (s) => setState(() {
                    _rrValue = double.tryParse(s.replaceAll(',', '.'));
                  }),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 160,
                child: DropdownButtonFormField<RRUnit>(
                  value: _rrUnit,
                  decoration: _dec('Unité RR'),
                  items: const [
                    DropdownMenuItem(value: RRUnit.ms, child: Text('ms')),
                    DropdownMenuItem(value: RRUnit.mm, child: Text('mm')),
                    DropdownMenuItem(value: RRUnit.bpm, child: Text('bpm')),
                  ],
                  onChanged: (u) => setState(() => _rrUnit = u ?? RRUnit.ms),
                ),
              ),
            ],
          ),

          if (needsPaperSpeed) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: cs.surfaceContainer.withOpacity(0.75),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withOpacity(0.06)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.speed, size: 20),
                  const SizedBox(width: 10),
                  const Text('Vitesse papier'),
                  const Spacer(),
                  DropdownButton<int>(
                    value: _paperSpeed,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 25, child: Text('25 mm/s')),
                      DropdownMenuItem(value: 50, child: Text('50 mm/s')),
                    ],
                    onChanged: (v) => setState(() => _paperSpeed = v ?? 25),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 18),
          Divider(color: cs.onSurface.withOpacity(0.12)),
          const SizedBox(height: 12),

          Text('Conversions', style: t.textTheme.titleLarge),
          const SizedBox(height: 10),
          _kv('RR (s)', _fmt(rrS, digits: 3)),
          _kv('RR (ms)', rrS == null ? '—' : _fmt(rrS * 1000, digits: 0)),
          _kv('FC (bpm)', _fmt(hr, digits: 0)),
          _kv('QT (ms)', _fmt(qtMs, digits: 0)),

          const SizedBox(height: 18),
          Text('QTc (ms)', style: t.textTheme.titleLarge),
          const SizedBox(height: 10),

          _qtcCard(
            title: 'Bazett (QT / √RR)',
            value: _fmt(qtcB, digits: 0),
            help: 'RR en secondes. Bazett surestime si FC élevée, sous-estime si FC basse.',
          ),
          const SizedBox(height: 12),
          _qtcCard(
            title: 'Fridericia (QT / RR¹ᐟ³)',
            value: _fmt(qtcF, digits: 0),
            help: 'RR en secondes. Moins sensible à la FC → souvent préféré.',
          ),

          const SizedBox(height: 14),
          Text(
            'Repères usuels (adultes) : QTc ≥480 ms souvent considéré élevé; '
                '≥500 ms associé à un risque accru de TdP. À interpréter selon le contexte clinique.',
            style: t.textTheme.bodySmall?.copyWith(
              color: cs.onSurface.withOpacity(0.75),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kv(String k, String v) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(k)),
          Text(
            v,
            style: const TextStyle(
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtcCard({required String title, required String value, required String help}) {
    final t = Theme.of(context);
    final cs = t.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainer.withOpacity(0.75),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: t.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(value, style: t.textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            help,
            style: t.textTheme.bodySmall?.copyWith(
              color: cs.onSurface.withOpacity(0.75),
            ),
          ),
        ],
      ),
    );
  }
}