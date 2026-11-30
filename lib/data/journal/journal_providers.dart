import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sillage/data/journal/journal_database.dart';

final journalDatabaseProvider = Provider<JournalDatabase>((ref) {
  final db = JournalDatabase();
  ref.onDispose(db.close);
  return db;
});

final experiencesProvider = StreamProvider<List<ExperienceListItem>>((ref) {
  return ref.watch(journalDatabaseProvider).watchExperienceList();
});

final experienceProvider =
    StreamProvider.autoDispose.family<Experience?, String>((ref, id) {
  return ref.watch(journalDatabaseProvider).watchExperience(id);
});

final ingestionsProvider =
    StreamProvider.autoDispose.family<List<Ingestion>, String>((ref, id) {
  return ref.watch(journalDatabaseProvider).watchIngestionsFor(id);
});
