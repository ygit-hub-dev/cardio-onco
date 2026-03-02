import 'package:flutter/material.dart';

import 'therapy_guidelines_data.dart';
import 'therapy_guidelines_card.dart';

class TherapyGuidelinesTabsPage extends StatefulWidget {
  final int initialIndex;
  const TherapyGuidelinesTabsPage({super.key, required this.initialIndex});

  @override
  State<TherapyGuidelinesTabsPage> createState() =>
      _TherapyGuidelinesTabsPageState();
}

class _TherapyGuidelinesTabsPageState extends State<TherapyGuidelinesTabsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    final safeIndex = widget.initialIndex.clamp(0, kGuidelineTabs.length - 1);
    _tab = TabController(
      length: kGuidelineTabs.length,
      vsync: this,
      initialIndex: safeIndex,
    );
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ESC Guidelines'),
        bottom: TabBar(
          controller: _tab,
          isScrollable: true,
          tabs: [for (final label in kGuidelineTabs) Tab(text: label)],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          for (final d in kTherapyGuidelinesData)
            d.sections != null
              ? ListView(
            padding: EdgeInsets.zero,
            children: [
              TherapyGuidelinesCard(
                title: d.title,
                sections: d.sections!,
              ),
            ],
          )
                : TherapyGuidelinesPlaceholder(
              title: d.title,
              subtitle: d.placeholderSubtitle ?? '',
            ),
        ],
      ),
    );
  }
}