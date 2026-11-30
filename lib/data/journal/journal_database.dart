import 'package:drift/drift.dart';
import 'package:sillage/core/privacy/privacy_invariant.dart';
import 'package:sillage/data/journal/journal_connection.dart';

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

@DriftDatabase(tables: [Experiences, Ingestions])
class JournalDatabase extends _$JournalDatabase {
  JournalDatabase() : super(openJournalConnection());

  JournalDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  Future<List<Experience>> watchRecentExperiences() {
    return (select(experiences)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .get();
  }

  Future<void> upsertExperience(ExperiencesCompanion row) {
    return into(experiences).insertOnConflictUpdate(row);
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
