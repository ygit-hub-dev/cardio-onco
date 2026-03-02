class Molecule {
  final String name;
  final List<String> synonyms;
  final String className;

  const Molecule({
    required this.name,
    required this.synonyms,
    required this.className,
  });

  factory Molecule.fromJson(Map<String, dynamic> json) {
    return Molecule(
      name: (json['name'] as String).trim(),
      synonyms: (json['synonyms'] as List<dynamic>).cast<String>(),
      className: (json['class'] as String).trim(),
    );
  }
}