import 'package:flutter/material.dart';

class ChipGroup extends StatelessWidget {
  final String? title;
  final List<Widget> chips;

  const ChipGroup({
    super.key,
    this.title,
    required this.chips,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (title != null) ...[
        Text(title!, style: theme.textTheme.titleMedium),
        const SizedBox(height: 6),
      ],
      Wrap(
        spacing: 8,
        runSpacing: 6,
        children: chips,
      ),
    ]);
  }
}