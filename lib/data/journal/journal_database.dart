import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sillage/core/ids.dart';
import 'package:sillage/core/privacy/privacy_invariant.dart';

part 'journal_database.g.dart';

class Experiences extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Ingestions extends Table {
  TextColumn get id => text()();
  TextColumn get experienceId => text()();
  TextColumn get substanceId => text()();
  TextColumn get substanceName => text()();
  TextColumn get route => text().withDefault(const Constant('oral'))();
  RealColumn get dose => real().nullable()();
  TextColumn get doseUnit => text().nullable()();
  DateTimeColumn get takenAt => dateTime()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Snapshot used by the journal list (experience + first ingestions).
class ExperienceListItem {
  const ExperienceListItem({
    required this.experience,
    required this.ingestions,
  });

  final Experience experience;
  final List<Ingestion> ingestions;

  String get primaryLabel {
    if (experience.title.trim().isNotEmpty) return experience.title.trim();
    if (ingestions.isEmpty) return 'Experience';
    final names = ingestions.map((i) => i.substanceName).toSet().toList();
    if (names.length == 1) return names.first;
    return names.take(3).join(' · ');
  }
}

@DriftDatabase(tables: [Experiences, Ingestions])
class JournalDatabase extends _$JournalDatabase {
  JournalDatabase() : super(_openConnection());

  JournalDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  Stream<List<Experience>> watchExperiences() {
    return (select(experiences)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .watch();
  }

  Future<List<Experience>> getRecentExperiences() {
    return (select(experiences)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .get();
  }

  Stream<Experience?> watchExperience(String id) {
    return (select(experiences)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  Future<Experience?> getExperience(String id) {
    return (select(experiences)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Stream<List<Ingestion>> watchIngestionsFor(String experienceId) {
    return (select(ingestions)
          ..where((t) => t.experienceId.equals(experienceId))
          ..orderBy([(t) => OrderingTerm.asc(t.takenAt)]))
        .watch();
  }

  Future<List<Ingestion>> getIngestionsFor(String experienceId) {
    return (select(ingestions)
          ..where((t) => t.experienceId.equals(experienceId))
          ..orderBy([(t) => OrderingTerm.asc(t.takenAt)]))
        .get();
  }

  Stream<List<ExperienceListItem>> watchExperienceList() {
    return watchExperiences().asyncMap((rows) async {
      final items = <ExperienceListItem>[];
      for (final e in rows) {
        final ings = await getIngestionsFor(e.id);
        items.add(ExperienceListItem(experience: e, ingestions: ings));
      }
      return items;
    });
  }

  Future<void> upsertExperience(ExperiencesCompanion row) {
    return into(experiences).insertOnConflictUpdate(row);
  }

  Future<void> upsertIngestion(IngestionsCompanion row) {
    return into(ingestions).insertOnConflictUpdate(row);
  }

  /// Creates a new experience with its first ingestion in one write.
  Future<String> createExperienceWithIngestion({
    required String substanceId,
    required String substanceName,
    required String route,
    double? dose,
    String? doseUnit,
    required DateTime takenAt,
    String notes = '',
    String experienceNotes = '',
    String? title,
  }) async {
    PrivacyInvariant.assertJournalStaysLocal();
    final now = DateTime.now().toUtc();
    final experienceId = newLocalId();
    final ingestionId = newLocalId();
    final resolvedTitle =
        (title != null && title.trim().isNotEmpty) ? title.trim() : substanceName;

    await transaction(() async {
      await into(experiences).insert(
        ExperiencesCompanion.insert(
          id: experienceId,
          title: Value(resolvedTitle),
          startedAt: takenAt.toUtc(),
          notes: Value(experienceNotes),
          createdAt: now,
          updatedAt: now,
        ),
      );
      await into(ingestions).insert(
        IngestionsCompanion.insert(
          id: ingestionId,
          experienceId: experienceId,
          substanceId: substanceId,
          substanceName: substanceName,
          route: Value(route),
          dose: Value(dose),
          doseUnit: Value(doseUnit),
          takenAt: takenAt.toUtc(),
          notes: Value(notes),
        ),
      );
    });
    return experienceId;
  }

  Future<void> addIngestion({
    required String experienceId,
    required String substanceId,
    required String substanceName,
    required String route,
    double? dose,
    String? doseUnit,
    required DateTime takenAt,
    String notes = '',
  }) async {
    PrivacyInvariant.assertJournalStaysLocal();
    final now = DateTime.now().toUtc();
    await transaction(() async {
      await into(ingestions).insert(
        IngestionsCompanion.insert(
          id: newLocalId(),
          experienceId: experienceId,
          substanceId: substanceId,
          substanceName: substanceName,
          route: Value(route),
          dose: Value(dose),
          doseUnit: Value(doseUnit),
          takenAt: takenAt.toUtc(),
          notes: Value(notes),
        ),
      );
      final existing = await getExperience(experienceId);
      if (existing != null) {
        final started = existing.startedAt.isBefore(takenAt.toUtc())
            ? existing.startedAt
            : takenAt.toUtc();
        await (update(experiences)..where((t) => t.id.equals(experienceId)))
            .write(
          ExperiencesCompanion(
            startedAt: Value(started),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  Future<void> updateExperienceMeta({
    required String id,
    String? title,
    String? notes,
  }) async {
    await (update(experiences)..where((t) => t.id.equals(id))).write(
      ExperiencesCompanion(
        title: title == null ? const Value.absent() : Value(title),
        notes: notes == null ? const Value.absent() : Value(notes),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> deleteIngestionById(String id) {
    return (delete(ingestions)..where((t) => t.id.equals(id))).go();
  }

  Future<void> deleteExperienceById(String id) async {
    await (delete(ingestions)..where((t) => t.experienceId.equals(id))).go();
    await (delete(experiences)..where((t) => t.id.equals(id))).go();
  }

  /// Portable backup payload (journal only — no PW catalogue).
  Future<Map<String, Object?>> exportJournalMap({
    required String appVersion,
  }) async {
    PrivacyInvariant.assertJournalStaysLocal();
    final experienceRows = await select(experiences).get();
    final ingestionRows = await select(ingestions).get();
    return {
      'schemaVersion': 1,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'app': {'name': 'Sillage', 'version': appVersion},
      'experiences': [
        for (final e in experienceRows)
          {
            'id': e.id,
            'title': e.title,
            'startedAt': e.startedAt.toUtc().toIso8601String(),
            'endedAt': e.endedAt?.toUtc().toIso8601String(),
            'notes': e.notes,
            'createdAt': e.createdAt.toUtc().toIso8601String(),
            'updatedAt': e.updatedAt.toUtc().toIso8601String(),
          },
      ],
      'ingestions': [
        for (final i in ingestionRows)
          {
            'id': i.id,
            'experienceId': i.experienceId,
            'substanceId': i.substanceId,
            'substanceName': i.substanceName,
            'route': i.route,
            'dose': i.dose,
            'doseUnit': i.doseUnit,
            'takenAt': i.takenAt.toUtc().toIso8601String(),
            'notes': i.notes,
          },
      ],
    };
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    PrivacyInvariant.assertJournalStaysLocal();
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, PrivacyInvariant.journalDbFileName));
    await _excludeFromOsCloudBackup(file);
    return NativeDatabase.createInBackground(file);
  });
}

/// Best-effort: keep journal out of iCloud / similar OS backups.
Future<void> _excludeFromOsCloudBackup(File file) async {
  if (!file.existsSync()) {
    await file.parent.create(recursive: true);
    await file.create();
  }
  if (Platform.isIOS) {
    try {
      final result = await Process.run('xattr', [
        '-w',
        'com.apple.MobileBackup',
        '1',
        file.path,
      ]);
      if (result.exitCode != 0) {
        // Ignore on simulator / missing xattr; Dart path still local.
      }
    } catch (_) {
      // No-op on hosts without xattr.
    }
  }
}
