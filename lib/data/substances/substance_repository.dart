import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:sillage/data/substances/substance_models.dart';

class SubstanceRepository {
  SubstanceCatalogue? _cache;

  Future<SubstanceCatalogue> load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/substances/catalogue.json');
    final json = jsonDecode(raw) as Map<String, Object?>;
    final list = (json['substances'] as List<dynamic>? ?? [])
        .cast<Map<String, Object?>>()
        .map(
          (s) => SubstanceSummary(
            id: s['id'] as String,
            name: s['name'] as String,
            commonNames: ((s['commonNames'] as List<dynamic>?) ?? [])
                .cast<String>(),
            classes: ((s['classes'] as List<dynamic>?) ?? []).cast<String>(),
          ),
        )
        .toList();
    _cache = SubstanceCatalogue(
      version: json['version'] as String? ?? '0',
      source: json['source'] as String? ?? 'PsychonautWiki',
      license: json['license'] as String? ?? 'CC BY 4.0',
      substances: list,
    );
    return _cache!;
  }

  Future<List<SubstanceSummary>> search(String query) async {
    final catalogue = await load();
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return catalogue.substances;
    return catalogue.substances.where((s) {
      if (s.name.toLowerCase().contains(q)) return true;
      return s.commonNames.any((n) => n.toLowerCase().contains(q));
    }).toList();
  }
}
