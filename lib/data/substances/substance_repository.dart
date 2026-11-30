import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:sillage/data/substances/substance_models.dart';

class SubstanceRepository {
  SubstanceCatalogue? _cache;

  Future<SubstanceCatalogue> load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/substances/catalogue.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final list = (json['substances'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>()
        .map(_parseDetail)
        .toList();
    _cache = SubstanceCatalogue(
      version: json['version'] as String? ?? '0',
      source: json['source'] as String? ?? 'PsychonautWiki',
      license: json['license'] as String? ?? 'CC BY 4.0',
      attribution: json['attribution'] as String? ??
          'Substance semantic data © PsychonautWiki contributors (CC BY 4.0).',
      substances: list,
    );
    return _cache!;
  }

  Future<List<SubstanceSummary>> search(String query) async {
    final catalogue = await load();
    final q = query.trim().toLowerCase();
    final all = catalogue.substances.map((s) => s.asSummary).toList();
    if (q.isEmpty) {
      all.sort((a, b) {
        if (a.featured != b.featured) return a.featured ? -1 : 1;
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });
      return all;
    }
    return all.where((s) {
      if (s.name.toLowerCase().contains(q)) return true;
      if (s.classes.any((c) => c.toLowerCase().contains(q))) return true;
      return s.commonNames.any((n) => n.toLowerCase().contains(q));
    }).toList();
  }

  Future<SubstanceDetail?> byId(String id) async {
    final catalogue = await load();
    for (final s in catalogue.substances) {
      if (s.id == id) return s;
    }
    return null;
  }

  SubstanceDetail _parseDetail(Map<String, dynamic> s) {
    final interactionsRaw =
        (s['interactions'] as Map<String, dynamic>?) ?? const {};
    final toleranceRaw = s['tolerance'] as Map<String, dynamic>?;
    return SubstanceDetail(
      id: s['id'] as String,
      name: s['name'] as String,
      commonNames: _stringList(s['commonNames']),
      classes: _stringList(s['classes']),
      psychoactiveClasses: _stringList(s['psychoactiveClasses']),
      chemicalClasses: _stringList(s['chemicalClasses']),
      summary: s['summary'] as String?,
      url: s['url'] as String?,
      featured: s['featured'] as bool? ?? false,
      systematicName: s['systematicName'] as String?,
      addictionPotential: s['addictionPotential'] as String?,
      toxicity: _stringList(s['toxicity']),
      crossTolerances: _stringList(s['crossTolerances']),
      tolerance: toleranceRaw == null
          ? null
          : SubstanceTolerance(
              full: toleranceRaw['full'] as String?,
              half: toleranceRaw['half'] as String?,
              zero: toleranceRaw['zero'] as String?,
            ),
      interactions: SubstanceInteractions(
        uncertain: _stringList(interactionsRaw['uncertain']),
        unsafe: _stringList(interactionsRaw['unsafe']),
        dangerous: _stringList(interactionsRaw['dangerous']),
      ),
      effects: _stringList(s['effects']),
      roas: ((s['roas'] as List<dynamic>?) ?? [])
          .cast<Map<String, dynamic>>()
          .map(_parseRoa)
          .toList(),
    );
  }

  RouteOfAdministration _parseRoa(Map<String, dynamic> roa) {
    final doseRaw = roa['dose'] as Map<String, dynamic>?;
    final durationRaw = roa['duration'] as Map<String, dynamic>?;
    final bioRaw = roa['bioavailability'] as Map<String, dynamic>?;
    return RouteOfAdministration(
      name: roa['name'] as String? ?? 'unknown',
      dose: doseRaw == null
          ? null
          : RoaDose(
              units: doseRaw['units'] as String?,
              threshold: (doseRaw['threshold'] as num?)?.toDouble(),
              heavy: (doseRaw['heavy'] as num?)?.toDouble(),
              light: _doseRange(doseRaw['light']),
              common: _doseRange(doseRaw['common']),
              strong: _doseRange(doseRaw['strong']),
            ),
      duration: durationRaw == null
          ? null
          : RoaDuration(
              onset: _durationRange(durationRaw['onset']),
              comeup: _durationRange(durationRaw['comeup']),
              peak: _durationRange(durationRaw['peak']),
              offset: _durationRange(durationRaw['offset']),
              total: _durationRange(durationRaw['total']),
              afterglow: _durationRange(durationRaw['afterglow']),
            ),
      bioavailability: _doseRange(bioRaw),
    );
  }

  DoseRange? _doseRange(Object? raw) {
    if (raw is! Map) return null;
    return DoseRange(
      min: (raw['min'] as num?)?.toDouble(),
      max: (raw['max'] as num?)?.toDouble(),
    );
  }

  DurationRange? _durationRange(Object? raw) {
    if (raw is! Map) return null;
    return DurationRange(
      min: (raw['min'] as num?)?.toDouble(),
      max: (raw['max'] as num?)?.toDouble(),
      units: raw['units'] as String?,
    );
  }

  List<String> _stringList(Object? raw) {
    if (raw is! List) return const [];
    return raw.whereType<String>().where((e) => e.trim().isNotEmpty).toList();
  }
}
