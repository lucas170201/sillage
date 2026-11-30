// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Sillage';

  @override
  String get tagline => 'Ton journal, sur ton téléphone.';

  @override
  String get navJournal => 'Journal';

  @override
  String get navSubstances => 'Substances';

  @override
  String get navSettings => 'Réglages';

  @override
  String get onboardingTitle => 'Privé par conception';

  @override
  String get onboardingBody =>
      'Sillage stocke ton journal uniquement sur cet appareil. Pas de compte, pas de sync cloud. Tes expériences ne quittent jamais ton téléphone, sauf si tu exportes toi-même un fichier de sauvegarde.';

  @override
  String get onboardingAgeTitle => 'Confirmation d’âge';

  @override
  String get onboardingAgeBody =>
      'Sillage est réservé aux adultes (18+). Les infos substances sont de la réduction des risques, pas un avis médical.';

  @override
  String get onboardingAgeConfirm => 'J’ai 18 ans ou plus';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingDisclaimer =>
      'Les informations peuvent être incomplètes ou inexactes. Les timelines sont des estimations. En urgence, contacte les services d’urgence locaux.';

  @override
  String get journalEmptyTitle => 'Aucune expérience';

  @override
  String get journalEmptyBody =>
      'Note ce que tu prends, ajoute des notes, le tout hors ligne.';

  @override
  String get journalAdd => 'Nouvelle expérience';

  @override
  String get substancesTitle => 'Substances';

  @override
  String get substancesSearch => 'Rechercher une substance';

  @override
  String get substancesEmpty =>
      'Le catalogue substances arrivera ici (données PsychonautWiki).';

  @override
  String get substancesAttribution =>
      'Données substances © contributeurs PsychonautWiki (CC BY 4.0)';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsPrivacyTitle => 'Confidentialité';

  @override
  String get settingsPrivacyBody =>
      'Le journal reste dans une base locale sur cet appareil. Sillage n’envoie pas tes consommations.';

  @override
  String get settingsBackupTitle => 'Sauvegarde';

  @override
  String get settingsBackupBody =>
      'Exporte ou importe une sauvegarde JSON. Les fichiers ne quittent l’appareil que si tu les partages.';

  @override
  String get settingsExport => 'Exporter JSON';

  @override
  String get settingsImport => 'Importer JSON';

  @override
  String get settingsCreditsTitle => 'Crédits & licences';

  @override
  String get settingsCreditsBody =>
      'Sillage est open source (Apache-2.0). Données sémantiques PsychonautWiki sous CC BY 4.0.';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String get comingSoon => 'Bientôt, prochaine étape';
}
