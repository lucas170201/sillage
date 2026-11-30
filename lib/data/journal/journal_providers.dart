import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sillage/data/journal/journal_database.dart';

final journalDatabaseProvider = Provider<JournalDatabase>((ref) {
  final db = JournalDatabase();
  ref.onDispose(db.close);
  return db;
});

final experiencesProvider = FutureProvider<List<Experience>>((ref) {
  return ref.watch(journalDatabaseProvider).watchRecentExperiences();
});
