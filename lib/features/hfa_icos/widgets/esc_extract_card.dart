import 'package:flutter/material.dart';

import '../../guidelines/therapy_guidelines_card.dart';
import '../../guidelines/therapy_guidelines_data.dart';
import '../../shared/therapy_class.dart';

class EscExtractCard extends StatelessWidget {
  final TherapyClass therapy;
  const EscExtractCard({super.key, required this.therapy});

  @override
  Widget build(BuildContext context) {
    final data = guidelinesDataForTherapy(therapy);

    // Si rien trouvé (label pas aligné, data manquante), on affiche un placeholder safe.
    if (data == null) {
      return Card(
        elevation: 0,
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Text('Aucun extrait ESC disponible pour cette classe.'),
        ),
      );
    }

    if (data.sections == null) {
      // Placeholder ESC
      return TherapyGuidelinesPlaceholder(
        title: data.title,
        subtitle: data.placeholderSubtitle ?? '',
      );
    }

    // ✅ Pas de zoom / pas de paramètres non supportés
    return TherapyGuidelinesCard(
      title: data.title,
      sections: data.sections!,
    );
  }
}