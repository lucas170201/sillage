import 'dart:math';

/// Local-only opaque ids (no network / no UUID package dependency).
String newLocalId() {
  final now = DateTime.now().toUtc().microsecondsSinceEpoch;
  final rand = Random.secure().nextInt(1 << 32).toRadixString(16).padLeft(8, '0');
  return '$now-$rand';
}
