// lib/features/search/search_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../guidelines/therapy_guidelines_data.dart'; // kGuidelineTabs
import 'molecules_data.dart';
import 'molecule.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _ctrl = TextEditingController();

  List<Molecule> _molecules = [];
  bool _loading = true;
  List<_SearchEntry> _results = [];

  @override
  void initState() {
    super.initState();
    _loadMolecules();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _loadMolecules() async {
    final mols = await MoleculesRepository.instance.getAll();
    setState(() {
      _molecules = mols;
      _loading = false;
      _results = _buildResults('');
    });
  }

  void _onQueryChanged(String query) {
    setState(() => _results = _buildResults(query));
  }

  List<_SearchEntry> _buildResults(String query) {
    final q = query.toLowerCase().trim();

    // Si rien tapé : on affiche les classes ESC (ordre officiel)
    if (q.isEmpty) {
      return kGuidelineTabs
          .map(
            (label) => _SearchEntry(
          label: label,
          subtitle: 'Classe ESC',
          kind: _EntryKind.therapyClass,
          className: label,
          molecule: null,
          score: 0,
        ),
      )
          .toList();
    }

    final out = <_SearchEntry>[];

    // 1) Match sur les classes
    for (final label in kGuidelineTabs) {
      final score = _score(label.toLowerCase(), q);
      if (score > 0) {
        out.add(
          _SearchEntry(
            label: label,
            subtitle: 'Classe ESC',
            kind: _EntryKind.therapyClass,
            className: label,
            molecule: null,
            score: score,
          ),
        );
      }
    }

    // 2) Match sur les molécules + synonymes
    for (final m in _molecules) {
      final name = m.name.trim();
      final className = m.className.trim();

      int bestScore = _score(name.toLowerCase(), q);
      String? matchedSynonym;

      for (final syn in m.synonyms) {
        final synTrim = syn.trim();
        if (synTrim.isEmpty) continue;

        final s = _score(synTrim.toLowerCase(), q);
        if (s > bestScore) {
          bestScore = s;
          matchedSynonym = synTrim;
        }
      }

      if (bestScore > 0) {
        final displayLabel =
        matchedSynonym != null ? '$name ($matchedSynonym)' : name;

        out.add(
          _SearchEntry(
            label: displayLabel,
            subtitle: 'Classe : $className',
            kind: _EntryKind.molecule,
            className: className,
            molecule: m,
            score: bestScore,
          ),
        );
      }
    }

    // Tri : score décroissant, puis alphabétique
    out.sort((a, b) {
      final diff = b.score.compareTo(a.score);
      if (diff != 0) return diff;
      return a.label.toLowerCase().compareTo(b.label.toLowerCase());
    });

    return out;
  }

  /// Score simple :
  /// - égalité exacte -> 100
  /// - commence par   -> 80
  /// - contient       -> 60
  int _score(String text, String q) {
    if (text == q) return 100;
    if (text.startsWith(q)) return 80;
    if (text.contains(q)) return 60;
    return 0;
  }

  void _openGuidelinesTabByLabel(String className) {
    final index = kGuidelineTabs.indexOf(className);
    if (index < 0) return;
    context.push('/guidelines/tabs?i=$index');
  }

  void _open(_SearchEntry entry) {
    // ✅ demandé : cliquer sur une molécule ouvre la page de la classe ESC
    // Donc : classeName -> onglet guidelines correspondant
    _openGuidelinesTabByLabel(entry.className);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Rechercher une molécule')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _ctrl,
                onChanged: _onQueryChanged,
                decoration: const InputDecoration(
                  labelText: 'Nom de molécule ou classe',
                  hintText: 'Ex : kadcyla, trastuzumab, doxorubicine, 5-FU…',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            const Divider(height: 1),
            if (_loading)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              )
            else
              Expanded(
                child: _results.isEmpty
                    ? Center(
                  child: Text(
                    'Aucun résultat.\nVérifiez l’orthographe ou essayez un autre terme.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: cs.onSurfaceVariant),
                  ),
                )
                    : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: _results.length,
                  itemBuilder: (_, i) {
                    final r = _results[i];
                    return ListTile(
                      title: Text(r.label),
                      subtitle: Text(
                        r.subtitle,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _open(r),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

enum _EntryKind { therapyClass, molecule }

class _SearchEntry {
  final String label;
  final String subtitle;
  final _EntryKind kind;
  final String className;
  final Molecule? molecule;
  final int score;

  const _SearchEntry({
    required this.label,
    required this.subtitle,
    required this.kind,
    required this.className,
    required this.molecule,
    required this.score,
  });
}