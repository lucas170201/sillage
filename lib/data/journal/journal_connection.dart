import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:sillage/core/privacy/privacy_invariant.dart';

/// Opens the journal database for the current platform.
///
/// On mobile/desktop: SQLite file in app support storage.
/// On web (preview only): WASM SQLite — still local to the browser origin,
/// never uploaded by Sillage.
QueryExecutor openJournalConnection() {
  PrivacyInvariant.assertJournalStaysLocal();
  return driftDatabase(
    name: 'sillage_journal',
    native: const DriftNativeOptions(
      // Prefer app-support via path_provider default in drift_flutter.
      shareAcrossIsolates: false,
    ),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
