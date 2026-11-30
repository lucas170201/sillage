import 'package:flutter_test/flutter_test.dart';
import 'package:sillage/core/privacy/privacy_invariant.dart';

void main() {
  test('journal network flag stays false', () {
    expect(PrivacyInvariant.journalMayUseNetwork, isFalse);
    PrivacyInvariant.assertJournalStaysLocal();
  });
}
