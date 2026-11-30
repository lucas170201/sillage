/// Hard product rules for Sillage privacy.
///
/// Journal content (experiences, ingestions, notes) must never leave the device
/// automatically. The only intentional egress is a user-triggered JSON export.
abstract final class PrivacyInvariant {
  static const String journalDbFileName = 'sillage_journal.sqlite';

  /// Journal tables must not be readable by analytics, ads, or sync SDKs.
  /// Keep network code out of `data/journal/`.
  static const bool journalMayUseNetwork = false;

  static void assertJournalStaysLocal() {
    assert(
      !journalMayUseNetwork,
      'Sillage journal must remain local-only. Do not enable network for journal data.',
    );
  }
}
