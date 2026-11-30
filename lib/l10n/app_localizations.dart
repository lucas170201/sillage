import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Sillage'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Your journal, on your phone.'**
  String get tagline;

  /// No description provided for @navJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get navJournal;

  /// No description provided for @navSubstances.
  ///
  /// In en, this message translates to:
  /// **'Substances'**
  String get navSubstances;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get onboardingTitle;

  /// No description provided for @onboardingBody.
  ///
  /// In en, this message translates to:
  /// **'Sillage stores your journal only on this device. There is no account and no cloud sync. Your experiences never leave your phone unless you export a backup file yourself.'**
  String get onboardingBody;

  /// No description provided for @onboardingAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Age confirmation'**
  String get onboardingAgeTitle;

  /// No description provided for @onboardingAgeBody.
  ///
  /// In en, this message translates to:
  /// **'Sillage is for adults (18+). Substance information is for harm reduction and is not medical advice.'**
  String get onboardingAgeBody;

  /// No description provided for @onboardingAgeConfirm.
  ///
  /// In en, this message translates to:
  /// **'I am 18 or older'**
  String get onboardingAgeConfirm;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Information may be incomplete or inaccurate. Timelines are estimates. In an emergency, contact local emergency services.'**
  String get onboardingDisclaimer;

  /// No description provided for @journalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No experiences yet'**
  String get journalEmptyTitle;

  /// No description provided for @journalEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Log what you take, keep notes, and keep everything offline.'**
  String get journalEmptyBody;

  /// No description provided for @journalAdd.
  ///
  /// In en, this message translates to:
  /// **'New experience'**
  String get journalAdd;

  /// No description provided for @substancesTitle.
  ///
  /// In en, this message translates to:
  /// **'Substances'**
  String get substancesTitle;

  /// No description provided for @substancesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search substances'**
  String get substancesSearch;

  /// No description provided for @substancesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No substances match your search.'**
  String get substancesEmpty;

  /// No description provided for @substancesAttribution.
  ///
  /// In en, this message translates to:
  /// **'Substance data © PsychonautWiki contributors (CC BY 4.0)'**
  String get substancesAttribution;

  /// No description provided for @substanceDetailDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Reference ranges only — not a dosage calculator or medical advice. Everyone reacts differently.'**
  String get substanceDetailDisclaimer;

  /// No description provided for @substanceSectionSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get substanceSectionSummary;

  /// No description provided for @substanceSectionRoutes.
  ///
  /// In en, this message translates to:
  /// **'Routes of administration'**
  String get substanceSectionRoutes;

  /// No description provided for @substanceSectionDose.
  ///
  /// In en, this message translates to:
  /// **'Dose ranges'**
  String get substanceSectionDose;

  /// No description provided for @substanceSectionDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get substanceSectionDuration;

  /// No description provided for @substanceSectionInteractions.
  ///
  /// In en, this message translates to:
  /// **'Interactions'**
  String get substanceSectionInteractions;

  /// No description provided for @substanceSectionTolerance.
  ///
  /// In en, this message translates to:
  /// **'Tolerance'**
  String get substanceSectionTolerance;

  /// No description provided for @substanceSectionEffects.
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get substanceSectionEffects;

  /// No description provided for @substanceDangerous.
  ///
  /// In en, this message translates to:
  /// **'Dangerous'**
  String get substanceDangerous;

  /// No description provided for @substanceUnsafe.
  ///
  /// In en, this message translates to:
  /// **'Unsafe'**
  String get substanceUnsafe;

  /// No description provided for @substanceUncertain.
  ///
  /// In en, this message translates to:
  /// **'Uncertain'**
  String get substanceUncertain;

  /// No description provided for @substanceThreshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold'**
  String get substanceThreshold;

  /// No description provided for @substanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get substanceLight;

  /// No description provided for @substanceCommon.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get substanceCommon;

  /// No description provided for @substanceStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get substanceStrong;

  /// No description provided for @substanceHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get substanceHeavy;

  /// No description provided for @substanceOnset.
  ///
  /// In en, this message translates to:
  /// **'Onset'**
  String get substanceOnset;

  /// No description provided for @substanceComeup.
  ///
  /// In en, this message translates to:
  /// **'Comeup'**
  String get substanceComeup;

  /// No description provided for @substancePeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get substancePeak;

  /// No description provided for @substanceOffset.
  ///
  /// In en, this message translates to:
  /// **'Offset'**
  String get substanceOffset;

  /// No description provided for @substanceTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get substanceTotal;

  /// No description provided for @substanceAfterglow.
  ///
  /// In en, this message translates to:
  /// **'Afterglow'**
  String get substanceAfterglow;

  /// No description provided for @substanceNoData.
  ///
  /// In en, this message translates to:
  /// **'No data for this section.'**
  String get substanceNoData;

  /// No description provided for @substanceAlsoKnownAs.
  ///
  /// In en, this message translates to:
  /// **'Also known as'**
  String get substanceAlsoKnownAs;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacyTitle;

  /// No description provided for @settingsPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Journal data stays in a local database on this device. Sillage does not upload your consumptions.'**
  String get settingsPrivacyBody;

  /// No description provided for @settingsBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackupTitle;

  /// No description provided for @settingsBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Export or import a JSON backup. Files leave the device only when you share them.'**
  String get settingsBackupBody;

  /// No description provided for @settingsExport.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get settingsExport;

  /// No description provided for @settingsImport.
  ///
  /// In en, this message translates to:
  /// **'Import JSON'**
  String get settingsImport;

  /// No description provided for @settingsCreditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Credits & licences'**
  String get settingsCreditsTitle;

  /// No description provided for @settingsCreditsBody.
  ///
  /// In en, this message translates to:
  /// **'Sillage is open source (Apache-2.0). Substance semantic data from PsychonautWiki under CC BY 4.0.'**
  String get settingsCreditsBody;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming in the next milestone'**
  String get comingSoon;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
