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
  String get journalAddIngestion => 'Ajouter une ingestion';

  @override
  String get journalPickSubstance => 'Choisir une substance';

  @override
  String get journalSubstance => 'Substance';

  @override
  String get journalRoute => 'Voie';

  @override
  String get journalDose => 'Dose';

  @override
  String get journalDoseHint => 'Optionnel';

  @override
  String get journalDoseReferenceOnly =>
      'Montant optionnel pour tes notes uniquement — pas un calculateur de dose.';

  @override
  String get journalTime => 'Heure';

  @override
  String get journalNotes => 'Notes';

  @override
  String get journalNotesHint => 'Notes optionnelles';

  @override
  String get journalTitle => 'Titre';

  @override
  String get journalSave => 'Enregistrer';

  @override
  String get journalCancel => 'Annuler';

  @override
  String get journalEdit => 'Modifier';

  @override
  String get journalDelete => 'Supprimer';

  @override
  String get journalDeleteConfirm =>
      'Supprimer cette expérience et toutes ses ingestions de ce téléphone ?';

  @override
  String get journalDeleteIngestion => 'Supprimer l’ingestion';

  @override
  String get journalDeleteIngestionConfirm =>
      'Retirer cette ingestion de l’expérience ?';

  @override
  String get journalIngestions => 'Ingestions';

  @override
  String get journalNoIngestions => 'Aucune ingestion pour l’instant.';

  @override
  String get journalMissingExperience => 'Cette expérience a été supprimée.';

  @override
  String get journalNeedSubstance => 'Choisis une substance pour continuer.';

  @override
  String get journalInvalidDose =>
      'Entre un nombre valide pour la dose, ou laisse vide.';

  @override
  String get journalLogHint =>
      'Log rapide — substance, voie, dose optionnelle, heure. Tout reste sur ce téléphone.';

  @override
  String get journalMoreOptions => 'Plus d’options';

  @override
  String get journalHideOptions => 'Masquer les options';

  @override
  String get journalDetailDisclaimer =>
      'Notes personnelles uniquement. Pas un avis médical. Les plages de la fiche Substances ne sont pas un calculateur de dose.';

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
  String get substancesSearch => 'Rechercher une substance';

  @override
  String get substancesEmpty =>
      'Aucune substance ne correspond à ta recherche.';

  @override
  String get substancesAttribution =>
      'Données substances © contributeurs PsychonautWiki (CC BY 4.0)';

  @override
  String get substanceDetailDisclaimer =>
      'Plages de référence uniquement — pas un calculateur de dose ni un avis médical. Chacun réagit différemment.';

  @override
  String get substanceSectionSummary => 'Résumé';

  @override
  String get substanceSectionRoutes => 'Voies d’administration';

  @override
  String get substanceSectionDose => 'Plages de dose';

  @override
  String get substanceSectionDuration => 'Durée';

  @override
  String get substanceSectionInteractions => 'Interactions';

  @override
  String get substanceSectionTolerance => 'Tolérance';

  @override
  String get substanceSectionEffects => 'Effets';

  @override
  String get substanceDangerous => 'Dangereuses';

  @override
  String get substanceUnsafe => 'Risquées';

  @override
  String get substanceUncertain => 'Incertaines';

  @override
  String get substanceThreshold => 'Seuil';

  @override
  String get substanceLight => 'Légère';

  @override
  String get substanceCommon => 'Courante';

  @override
  String get substanceStrong => 'Forte';

  @override
  String get substanceHeavy => 'Très forte';

  @override
  String get substanceOnset => 'Début';

  @override
  String get substanceComeup => 'Montée';

  @override
  String get substancePeak => 'Pic';

  @override
  String get substanceOffset => 'Descente';

  @override
  String get substanceTotal => 'Total';

  @override
  String get substanceAfterglow => 'Afterglow';

  @override
  String get substanceNoData => 'Pas de données pour cette section.';

  @override
  String get substanceAlsoKnownAs => 'Aussi appelé';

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
  String get settingsOpenCredits => 'Ouvrir les crédits';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String get creditsTitle => 'Crédits';

  @override
  String get creditsAppTitle => 'Sillage';

  @override
  String get creditsAppBody =>
      'Logiciel open source sous licence Apache 2.0. Non affilié à PsychonautWiki ni à PsychonautWiki Journal.';

  @override
  String get creditsPwTitle => 'Données PsychonautWiki';

  @override
  String get creditsPwBody =>
      'Les données sémantiques de substances sont embarquées hors ligne et attribuées sous Creative Commons Attribution 4.0 (CC BY 4.0). Les rapports d’expérience personnels et fichiers utilisateurs ne sont pas inclus.';

  @override
  String get creditsPwCopyrights => 'Copyrights PsychonautWiki';

  @override
  String get creditsCcBy => 'Licence CC BY 4.0';

  @override
  String get creditsBifrost => 'API Bifrost';

  @override
  String get creditsLinkCopied => 'Lien copié';

  @override
  String get creditsDisclaimerTitle => 'Pas un avis médical';

  @override
  String get creditsDisclaimerBody =>
      'Sillage est un journal personnel de réduction des risques pour adultes (18+). Il ne diagnostique, traite, guérit ni ne prévient aucune pathologie. Les infos peuvent être incomplètes ou inexactes. En urgence, contacte les services d’urgence locaux.';

  @override
  String get comingSoon => 'Bientôt, prochaine étape';
}
