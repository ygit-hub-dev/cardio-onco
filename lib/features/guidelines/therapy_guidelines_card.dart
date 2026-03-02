// lib/features/guidelines/therapy_guidelines_card.dart

import 'package:flutter/material.dart';

class TherapyGuidelinesSection {
  final String header;
  final List<String> bullets;
  final List<String> assets;
  final String? caption;

  const TherapyGuidelinesSection({
    required this.header,
    this.bullets = const [],
    this.assets = const [],
    this.caption,
  });
}

class TherapyGuidelinesCard extends StatelessWidget {
  final String title;
  final List<TherapyGuidelinesSection> sections;

  const TherapyGuidelinesCard({
    super.key,
    required this.title,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Titre
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Text(title, style: theme.textTheme.titleLarge),
          ),

          // Sections
          for (final s in sections)
            _SectionView(
              section: s,
              enableImageTap: false,
            ),

          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _SectionView extends StatelessWidget {
  final TherapyGuidelinesSection section;
  final bool enableImageTap;

  const _SectionView({
    required this.section,
    required this.enableImageTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final hasImages = section.assets.isNotEmpty;
    final stitched = section.assets.length >= 2;

    Widget buildImageBlock() {
      if (!hasImages) return const SizedBox.shrink();

      if (stitched) {
        final stitchedWidget =
        _GuidelinesStitchedImages(assetPaths: section.assets);

        // ✅ pas de tap image si disable
        if (!enableImageTap) return stitchedWidget;

        return InkWell(
          onTap: () {},
          child: stitchedWidget,
        );
      }

      final path = section.assets.first;
      final img = _FullWidthAssetImage(path: path);

      // ✅ pas de tap image si disable
      if (!enableImageTap) return img;

      return InkWell(
        onTap: () {},
        child: img,
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ✅ Header + bullets (padding)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(section.header, style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                ...section.bullets.map(
                      (b) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('• $b'),
                  ),
                ),
                if (hasImages) const SizedBox(height: 10),
              ],
            ),
          ),

          // ✅ Images collées aux bords (sans padding)
          if (hasImages) buildImageBlock(),

          // ✅ Caption (padding)
          if (section.caption != null && section.caption!.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(section.caption!, style: theme.textTheme.bodySmall),
            ),
          ],
        ],
      ),
    );
  }
}

/// Image pleine largeur + fitWidth
class _FullWidthAssetImage extends StatelessWidget {
  final String path;
  const _FullWidthAssetImage({required this.path});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.fitWidth,
      alignment: Alignment.topCenter,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, __, ___) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Image introuvable: $path'),
      ),
    );
  }
}

/// Bloc stitched (plusieurs images) collées + pleine largeur
class _GuidelinesStitchedImages extends StatelessWidget {
  final List<String> assetPaths;
  const _GuidelinesStitchedImages({required this.assetPaths});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final p in assetPaths)
          Image.asset(
            p,
            width: double.infinity,
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.high,
            errorBuilder: (_, __, ___) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Image introuvable: $p'),
            ),
          ),
      ],
    );
  }
}

/// ✅ Placeholder (nom compatible avec therapy_guidelines_page.dart)
class TherapyGuidelinesPlaceholder extends StatelessWidget {
  final String title;
  final String subtitle;

  const TherapyGuidelinesPlaceholder({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          elevation: 0,
          color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

