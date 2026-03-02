import 'package:flutter/material.dart';
import 'molecules_data.dart';

class MoleculeDetailPage extends StatefulWidget {
  final String moleculeId; // "mol:Name" ou "class:ClassName"
  const MoleculeDetailPage({super.key, required this.moleculeId});

  @override
  State<MoleculeDetailPage> createState() => _MoleculeDetailPageState();
}

class _MoleculeDetailPageState extends State<MoleculeDetailPage> {
  bool _loading = true;
  String? _title;
  String? _subtitle;
  List<String> _synonyms = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final id = widget.moleculeId;
    if (id.startsWith('class:')) {
      final className = id.substring('class:'.length);
      setState(() {
        _title = className;
        _subtitle = 'Classe thérapeutique';
        _loading = false;
      });
      return;
    }

    if (id.startsWith('mol:')) {
      final name = id.substring('mol:'.length);
      final all = await MoleculesRepository.instance.getAll();
      final m = all.firstWhere(
            (e) => e.name.toLowerCase() == name.toLowerCase(),
        orElse: () => all.firstWhere(
              (e) => e.name.toLowerCase().contains(name.toLowerCase()),
          orElse: () => all.isEmpty
              ? throw StateError('No molecules loaded')
              : all.first,
        ),
      );

      setState(() {
        _title = m.name;
        _subtitle = 'Classe : ${m.className}';
        _synonyms = m.synonyms.where((s) => s.trim().isNotEmpty).toList();
        _loading = false;
      });
      return;
    }

    setState(() {
      _title = 'Détail';
      _subtitle = 'Identifiant invalide';
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(_title ?? 'Détail')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(_title ?? '—', style: t.textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(_subtitle ?? '—', style: t.textTheme.bodyMedium),
          const SizedBox(height: 16),

          if (_synonyms.isNotEmpty) ...[
            Text('Synonymes', style: t.textTheme.titleLarge),
            const SizedBox(height: 8),
            ..._synonyms.map((s) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s),
            )),
          ] else
            Text(
              'À compléter : effets cardio, alertes, extraits ESC…',
              style: t.textTheme.bodyMedium,
            ),
        ],
      ),
    );
  }
}