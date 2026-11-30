/// Catalogue models (read-only). Separate from the journal silo.
class SubstanceSummary {
  const SubstanceSummary({
    required this.id,
    required this.name,
    required this.commonNames,
    required this.classes,
  });

  final String id;
  final String name;
  final List<String> commonNames;
  final List<String> classes;
}

class SubstanceCatalogue {
  const SubstanceCatalogue({
    required this.version,
    required this.source,
    required this.license,
    required this.substances,
  });

  final String version;
  final String source;
  final String license;
  final List<SubstanceSummary> substances;
}
