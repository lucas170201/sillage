import 'dart:ffi';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sillage/data/journal/journal_database.dart';
import 'package:sqlite3/open.dart';

void main() {
  late JournalDatabase db;

  setUpAll(() {
    if (Platform.isLinux) {
      open.overrideFor(
        OperatingSystem.linux,
        () => DynamicLibrary.open('libsqlite3.so.0'),
      );
    }
  });

  setUp(() {
    db = JournalDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('createExperienceWithIngestion stores experience and ingestion', () async {
    final takenAt = DateTime.utc(2026, 12, 1, 10, 30);
    final id = await db.createExperienceWithIngestion(
      substanceId: 'lsd',
      substanceName: 'LSD',
      route: 'oral',
      dose: 100,
      doseUnit: 'µg',
      takenAt: takenAt,
      notes: 'test note',
    );

    final experience = await db.getExperience(id);
    expect(experience, isNotNull);
    expect(experience!.title, 'LSD');
    expect(experience.startedAt.toUtc(), takenAt);

    final ingestions = await db.getIngestionsFor(id);
    expect(ingestions, hasLength(1));
    expect(ingestions.first.substanceName, 'LSD');
    expect(ingestions.first.dose, 100);
    expect(ingestions.first.doseUnit, 'µg');
    expect(ingestions.first.notes, 'test note');
  });

  test('addIngestion appends and may move startedAt earlier', () async {
    final first = DateTime.utc(2026, 12, 1, 12);
    final earlier = DateTime.utc(2026, 12, 1, 10);
    final id = await db.createExperienceWithIngestion(
      substanceId: 'caffeine',
      substanceName: 'Caffeine',
      route: 'oral',
      dose: 100,
      doseUnit: 'mg',
      takenAt: first,
    );

    await db.addIngestion(
      experienceId: id,
      substanceId: 'l-theanine',
      substanceName: 'L-Theanine',
      route: 'oral',
      dose: 200,
      doseUnit: 'mg',
      takenAt: earlier,
    );

    final experience = await db.getExperience(id);
    expect(experience!.startedAt.toUtc(), earlier);

    final ingestions = await db.getIngestionsFor(id);
    expect(ingestions, hasLength(2));
    expect(ingestions.first.substanceName, 'L-Theanine');
  });

  test('deleteExperienceById removes ingestions too', () async {
    final id = await db.createExperienceWithIngestion(
      substanceId: 'cannabis',
      substanceName: 'Cannabis',
      route: 'smoked',
      takenAt: DateTime.utc(2026, 11, 30),
    );
    await db.deleteExperienceById(id);
    expect(await db.getExperience(id), isNull);
    expect(await db.getIngestionsFor(id), isEmpty);
  });

  test('exportJournalMap includes created rows', () async {
    await db.createExperienceWithIngestion(
      substanceId: 'mdma',
      substanceName: 'MDMA',
      route: 'oral',
      dose: 80,
      doseUnit: 'mg',
      takenAt: DateTime.utc(2026, 11, 1),
    );
    final map = await db.exportJournalMap(appVersion: '0.1.0');
    expect(map['schemaVersion'], 1);
    expect((map['experiences'] as List), hasLength(1));
    expect((map['ingestions'] as List), hasLength(1));
  });
}
