import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('bundled catalogue is valid PsychonautWiki snapshot', () {
    final file = File('assets/substances/catalogue.json');
    expect(file.existsSync(), isTrue);
    final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    expect(json['license'], 'CC BY 4.0');
    expect(json['source'], 'PsychonautWiki');
    expect(json['attribution'], contains('CC BY 4.0'));
    final substances = json['substances'] as List<dynamic>;
    expect(substances.length, greaterThan(300));
    final caffeine = substances.cast<Map<String, dynamic>>().firstWhere(
          (s) => s['name'] == 'Caffeine',
        );
    expect(caffeine['id'], 'caffeine');
    expect((caffeine['roas'] as List).isNotEmpty, isTrue);
  });
}
