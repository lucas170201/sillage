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
  String get journalAddIngestion => 'Add ingestion';

  @override
  String get journalPickSubstance => 'Choose a substance';

  @override
  String get journalSubstance => 'Substance';

  @override
  String get journalRoute => 'Route';

  @override
  String get journalDose => 'Dose';

  @override
  String get journalDoseHint => 'Optional';

  @override
  String get journalDoseReferenceOnly =>
      'Optional amount for your notes only — not a dosage calculator.';

  @override
  String get journalTime => 'Time';

  @override
  String get journalNotes => 'Notes';

  @override
  String get journalNotesHint => 'Optional notes';

  @override
  String get journalTitle => 'Title';

  @override
  String get journalSave => 'Save';

  @override
  String get journalCancel => 'Cancel';

  @override
  String get journalEdit => 'Edit';

  @override
  String get journalDelete => 'Delete';

  @override
  String get journalDeleteConfirm =>
      'Delete this experience and all its ingestions from this phone?';

  @override
  String get journalDeleteIngestion => 'Delete ingestion';

  @override
  String get journalDeleteIngestionConfirm =>
      'Remove this ingestion from the experience?';

  @override
  String get journalIngestions => 'Ingestions';

  @override
  String get journalNoIngestions => 'No ingestions yet.';

  @override
  String get journalMissingExperience => 'This experience was removed.';

  @override
  String get journalNeedSubstance => 'Pick a substance to continue.';

  @override
  String get journalInvalidDose =>
      'Enter a valid number for the dose, or leave it empty.';

  @override
  String get journalLogHint =>
      'Quick log — substance, route, optional dose, time. Everything stays on this phone.';

  @override
  String get journalMoreOptions => 'More options';

  @override
  String get journalHideOptions => 'Hide options';

  @override
  String get journalDetailDisclaimer =>
      'Personal notes only. Not medical advice. Reference ranges in the Substances tab are not a dosage calculator.';

  @override
  String journalIngestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingestions',
      one: '1 ingestion',
    );
    return '$_temp0';
  }

  @override
  String get substancesTitle => 'Substances';

  @override
  String get substancesSearch => 'Search substances';

  @override
  String get substancesEmpty => 'No substances match your search.';

  @override
  String get substancesAttribution =>
      'Substance data © PsychonautWiki contributors (CC BY 4.0)';

  @override
  String get substanceDetailDisclaimer =>
      'Reference ranges only — not a dosage calculator or medical advice. Everyone reacts differently.';

  @override
  String get substanceSectionSummary => 'Summary';

  @override
  String get substanceSectionRoutes => 'Routes of administration';

  @override
  String get substanceSectionDose => 'Dose ranges';

  @override
  String get substanceSectionDuration => 'Duration';

  @override
  String get substanceSectionInteractions => 'Interactions';

  @override
  String get substanceSectionTolerance => 'Tolerance';

  @override
  String get substanceSectionEffects => 'Effects';

  @override
  String get substanceDangerous => 'Dangerous';

  @override
  String get substanceUnsafe => 'Unsafe';

  @override
  String get substanceUncertain => 'Uncertain';

  @override
  String get substanceThreshold => 'Threshold';

  @override
  String get substanceLight => 'Light';

  @override
  String get substanceCommon => 'Common';

  @override
  String get substanceStrong => 'Strong';

  @override
  String get substanceHeavy => 'Heavy';

  @override
  String get substanceOnset => 'Onset';

  @override
  String get substanceComeup => 'Comeup';

  @override
  String get substancePeak => 'Peak';

  @override
  String get substanceOffset => 'Offset';

  @override
  String get substanceTotal => 'Total';

  @override
  String get substanceAfterglow => 'Afterglow';

  @override
  String get substanceNoData => 'No data for this section.';

  @override
  String get substanceAlsoKnownAs => 'Also known as';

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
  String get settingsOpenCredits => 'Open credits';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditsAppTitle => 'Sillage';

  @override
  String get creditsAppBody =>
      'Open-source software under the Apache License 2.0. Not affiliated with PsychonautWiki or PsychonautWiki Journal.';

  @override
  String get creditsPwTitle => 'PsychonautWiki data';

  @override
  String get creditsPwBody =>
      'Semantic substance data is included offline and attributed under Creative Commons Attribution 4.0 (CC BY 4.0). Personal experience reports and user-uploaded files are not included.';

  @override
  String get creditsPwCopyrights => 'PsychonautWiki copyrights';

  @override
  String get creditsCcBy => 'CC BY 4.0 licence';

  @override
  String get creditsBifrost => 'Bifrost API';

  @override
  String get creditsLinkCopied => 'Link copied';

  @override
  String get creditsDisclaimerTitle => 'Not medical advice';

  @override
  String get creditsDisclaimerBody =>
      'Sillage is for personal harm-reduction journaling by adults (18+). It does not diagnose, treat, cure, or prevent any condition. Information may be incomplete or inaccurate. In an emergency, contact local emergency services.';

  @override
  String get comingSoon => 'Coming in the next milestone';
}
