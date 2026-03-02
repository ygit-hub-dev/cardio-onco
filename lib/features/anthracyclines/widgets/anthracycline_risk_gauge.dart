import 'package:flutter/material.dart';
import '../anthracycline_risk.dart';

class AnthracyclineRiskGauge extends StatelessWidget {
  final double doxoEq;

  const AnthracyclineRiskGauge({
    super.key,
    required this.doxoEq,
  });

  @override
  Widget build(BuildContext context) {
    final band = AnthracyclineRisk.bandFor(doxoEq);
    final color = AnthracyclineRisk.color(context, band);
    final v = AnthracyclineRisk.gaugeValue(doxoEq);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Dose équivalente doxorubicine',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Text(
                  '${doxoEq.toStringAsFixed(1)} mg/m²',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 10),

            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: v,
                minHeight: 10,
                backgroundColor: Theme.of(context).dividerColor.withOpacity(0.25),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),

            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 6,
              children: [
                _chip(context, '<250', Colors.green),
                _chip(context, '250–399', Colors.orange),
                _chip(context, '400–549', Colors.red),
                _chip(context, '≥550', Colors.purple),
              ],
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'Risque : ',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  AnthracyclineRisk.label(band),
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w800, color: color),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(BuildContext context, String text, Color c) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: c.withOpacity(0.6)),
        color: c.withOpacity(0.12),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: c,
        ),
      ),
    );
  }
}