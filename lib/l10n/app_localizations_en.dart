// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Sillage';

  @override
  String get tagline => 'Your journal, on your phone.';

  @override
  String get navJournal => 'Journal';

  @override
  String get navSubstances => 'Substances';

  @override
  String get navSettings => 'Settings';

  @override
  String get onboardingTitle => 'Private by design';

  @override
  String get onboardingBody =>
      'Sillage stores your journal only on this device. There is no account and no cloud sync. Your experiences never leave your phone unless you export a backup file yourself.';

  @override
  String get onboardingAgeTitle => 'Age confirmation';

  @override
  String get onboardingAgeBody =>
      'Sillage is for adults (18+). Substance information is for harm reduction and is not medical advice.';

  @override
  String get onboardingAgeConfirm => 'I am 18 or older';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingDisclaimer =>
      'Information may be incomplete or inaccurate. Timelines are estimates. In an emergency, contact local emergency services.';

  @override
  String get journalEmptyTitle => 'No experiences yet';

  @override
  String get journalEmptyBody =>
      'Log what you take, keep notes, and keep everything offline.';

  @override
  String get journalAdd => 'New experience';

  @override
  String get substancesTitle => 'Substances';

  @override
  String get substancesSearch => 'Search substances';

  @override
  String get substancesEmpty =>
      'Substance catalogue will load here (PsychonautWiki data).';

  @override
  String get substancesAttribution =>
      'Substance data © PsychonautWiki contributors (CC BY 4.0)';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPrivacyTitle => 'Privacy';

  @override
  String get settingsPrivacyBody =>
      'Journal data stays in a local database on this device. Sillage does not upload your consumptions.';

  @override
  String get settingsBackupTitle => 'Backup';

  @override
  String get settingsBackupBody =>
      'Export or import a JSON backup. Files leave the device only when you share them.';

  @override
  String get settingsExport => 'Export JSON';

  @override
  String get settingsImport => 'Import JSON';

  @override
  String get settingsCreditsTitle => 'Credits & licences';

  @override
  String get settingsCreditsBody =>
      'Sillage is open source (Apache-2.0). Substance semantic data from PsychonautWiki under CC BY 4.0.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get comingSoon => 'Coming in the next milestone';
}
