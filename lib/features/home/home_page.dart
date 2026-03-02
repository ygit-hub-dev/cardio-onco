import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cardio-Onco ESC · MVP'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Outils', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),

          _ToolCard(
            icon: Icons.monitor_heart_outlined,
            title: 'QT Calculator',
            subtitle: 'QTc (Bazett / Fridericia),\nconversions RR/FC',
            onTap: () => context.push('/qt'),
            accent: cs.primary,
          ),
          const SizedBox(height: 12),

          _ToolCard(
            icon: Icons.bar_chart_rounded,
            title: 'HFA-ICOS (baseline)',
            subtitle: 'Score de risque cardio-onco\npar classe thérapeutique',
            onTap: () => context.push('/hfa'),
            accent: cs.primary,
          ),
          const SizedBox(height: 12),

          _ToolCard(
            icon: Icons.search,
            title: 'Recherche molécule ou\nclasse thérapeutique',
            subtitle: 'Médicaments, classe',
            onTap: () => context.push('/search'),
            accent: cs.primary,
          ),
          const SizedBox(height: 12),

          // 🔴 NOUVEAU BOUTON
          _ToolCard(
              icon: Icons.calculate_outlined,
            title: 'Convertisseur anthracyclines',
            subtitle: 'Dose cumulée → équivalent doxorubicine',
            onTap: () => context.push('/anthracycline-converter'),
            accent: cs.primary,
          ),
        ],
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color accent;

  const _ToolCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: t.colorScheme.surfaceContainer.withOpacity(0.75),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: accent.withOpacity(0.14),
              ),
              child: Icon(icon, color: accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: t.textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: t.textTheme.bodyMedium?.copyWith(
                      color: t.colorScheme.onSurface.withOpacity(0.75),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}