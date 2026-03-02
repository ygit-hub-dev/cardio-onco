import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

import 'molecule.dart';

class MoleculesRepository {
  MoleculesRepository._();
  static final instance = MoleculesRepository._();

  Future<List<Molecule>>? _cache;

  Future<List<Molecule>> getAll() {
    _cache ??= _loadFromAssets();
    return _cache!;
  }

  Future<List<Molecule>> _loadFromAssets() async {
    final jsonStr = await rootBundle.loadString('assets/data/molecules.json');
    final List<dynamic> data = jsonDecode(jsonStr) as List<dynamic>;
    return data
        .map((e) => Molecule.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}