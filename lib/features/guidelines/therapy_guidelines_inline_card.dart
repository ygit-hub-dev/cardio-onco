import 'package:flutter/material.dart';

import '../shared/therapy_class.dart';
import 'therapy_guidelines_data.dart';
import 'therapy_guidelines_card.dart';

class TherapyGuidelinesInlineCard extends StatelessWidget {
  final TherapyClass therapy;

  const TherapyGuidelinesInlineCard({super.key, required this.therapy});

  @override
  Widget build(BuildContext context) {
    final data = guidelinesDataForTherapy(therapy);

    if (data == null) {
      return TherapyGuidelinesPlaceholder(
        title: 'ESC Guidelines',
        subtitle: 'Aucune donnée liée à ${therapy.label} pour le moment.',
      );
    }

    if (data.sections == null) {
      return TherapyGuidelinesPlaceholder(
        title: data.title,
        subtitle: data.placeholderSubtitle ?? '',
      );
    }

    // 🔥 PAS de fullscreen, PAS de zoom
    return TherapyGuidelinesCard(
      title: data.title,
      sections: data.sections!,
    );
  }
}