import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sillage/app.dart';
import 'package:sillage/core/privacy/privacy_invariant.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  PrivacyInvariant.assertJournalStaysLocal();
  runApp(const ProviderScope(child: SillageApp()));
}
