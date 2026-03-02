import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('À propos'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          color: cs.surfaceContainer,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cardio-Onco ESC · MVP',
                  style: t.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  'Développée par',
                  style: t.labelLarge?.copyWith(
                    color: cs.primary,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),

                Text(
                  'Dr SCHAFER Yannick',
                  style: t.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  'Service de cardiologie',
                  style: t.bodyLarge,
                ),
                Text(
                  'Hôpital Bel-Air · Thionville',
                  style: t.bodyMedium?.copyWith(
                    color: cs.onSurface.withOpacity(0.7),
                  ),
                ),

                const Spacer(),

                Divider(
                  color: cs.outlineVariant,
                ),

                const SizedBox(height: 12),

                Text(
                  'Contact',
                  style: t.labelLarge?.copyWith(
                    color: cs.primary,
                  ),
                ),
                const SizedBox(height: 6),

                SelectableText(
                  'yannick.schafer@chr-metz-thionville.fr',
                  style: t.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}