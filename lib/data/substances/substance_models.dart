/// Catalogue models (read-only). Separate from the journal silo.
class SubstanceSummary {
  const SubstanceSummary({
    required this.id,
    required this.name,
    required this.commonNames,
    required this.classes,
    this.summary,
    this.featured = false,
  });

  final String id;
  final String name;
  final List<String> commonNames;
  final List<String> classes;
  final String? summary;
  final bool featured;
}

class DoseRange {
  const DoseRange({this.min, this.max});

  final double? min;
  final double? max;

  String format() {
    if (min != null && max != null) return '${_num(min!)}–${_num(max!)}';
    if (min != null) return '≥${_num(min!)}';
    if (max != null) return '≤${_num(max!)}';
    return '—';
  }

  static String _num(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toString();
  }
}

class DurationRange {
  const DurationRange({this.min, this.max, this.units});

  final double? min;
  final double? max;
  final String? units;

  String format() {
    final span = DoseRange(min: min, max: max).format();
    if (span == '—') return '—';
    final u = (units ?? '').trim();
    return u.isEmpty ? span : '$span $u';
  }
}

class RoaDose {
  const RoaDose({
    this.units,
    this.threshold,
    this.light,
    this.common,
    this.strong,
    this.heavy,
  });

  final String? units;
  final double? threshold;
  final DoseRange? light;
  final DoseRange? common;
  final DoseRange? strong;
  final double? heavy;
}

class RoaDuration {
  const RoaDuration({
    this.onset,
    this.comeup,
    this.peak,
    this.offset,
    this.total,
    this.afterglow,
  });

  final DurationRange? onset;
  final DurationRange? comeup;
  final DurationRange? peak;
  final DurationRange? offset;
  final DurationRange? total;
  final DurationRange? afterglow;
}

class RouteOfAdministration {
  const RouteOfAdministration({
    required this.name,
    this.dose,
    this.duration,
    this.bioavailability,
  });

  final String name;
  final RoaDose? dose;
  final RoaDuration? duration;
  final DoseRange? bioavailability;
}

class SubstanceInteractions {
  const SubstanceInteractions({
    this.uncertain = const [],
    this.unsafe = const [],
    this.dangerous = const [],
  });

  final List<String> uncertain;
  final List<String> unsafe;
  final List<String> dangerous;

  bool get isEmpty =>
      uncertain.isEmpty && unsafe.isEmpty && dangerous.isEmpty;
}

class SubstanceTolerance {
  const SubstanceTolerance({this.full, this.half, this.zero});

  final String? full;
  final String? half;
  final String? zero;
}

class SubstanceDetail {
  const SubstanceDetail({
    required this.id,
    required this.name,
    required this.commonNames,
    required this.classes,
    required this.psychoactiveClasses,
    required this.chemicalClasses,
    required this.roas,
    required this.interactions,
    required this.effects,
    required this.toxicity,
    required this.crossTolerances,
    this.summary,
    this.url,
    this.featured = false,
    this.systematicName,
    this.addictionPotential,
    this.tolerance,
  });

  final String id;
  final String name;
  final List<String> commonNames;
  final List<String> classes;
  final List<String> psychoactiveClasses;
  final List<String> chemicalClasses;
  final String? summary;
  final String? url;
  final bool featured;
  final String? systematicName;
  final String? addictionPotential;
  final List<String> toxicity;
  final List<String> crossTolerances;
  final SubstanceTolerance? tolerance;
  final SubstanceInteractions interactions;
  final List<String> effects;
  final List<RouteOfAdministration> roas;

  SubstanceSummary get asSummary => SubstanceSummary(
        id: id,
        name: name,
        commonNames: commonNames,
        classes: classes,
        summary: summary,
        featured: featured,
      );
}

class SubstanceCatalogue {
  const SubstanceCatalogue({
    required this.version,
    required this.source,
    required this.license,
    required this.attribution,
    required this.substances,
  });

  final String version;
  final String source;
  final String license;
  final String attribution;
  final List<SubstanceDetail> substances;
}
