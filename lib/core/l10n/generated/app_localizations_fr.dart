// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Mizan';

  @override
  String get appTagline => 'Calculateur de factures intelligent';

  @override
  String get homeSectionServices => 'Calculateurs';

  @override
  String get serviceElectricity => 'Électricité';

  @override
  String get serviceElectricityDescription =>
      'Estimations progressive et double tarif';

  @override
  String get serviceGas => 'Gaz';

  @override
  String get serviceGasDescription => 'Estimations en unités thermiques (th)';

  @override
  String get serviceWater => 'Eau';

  @override
  String get serviceWaterDescription =>
      'Estimation de la facture de consommation';

  @override
  String get serviceSalary => 'Salaire et budget';

  @override
  String get serviceSalaryDescription => 'Planifiez vos dépenses mensuelles';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get themeLabel => 'Apparence';

  @override
  String get themeSystem => 'Par défaut du système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageLabel => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get fontLabel => 'Police';

  @override
  String get disclaimerShort =>
      'Estimation uniquement — ce n\'est pas une facture officielle.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get calculatorTitle => 'Calculateur de facture';

  @override
  String get energyBoth => 'Électricité + Gaz';

  @override
  String get sectionElectricity => 'Électricité';

  @override
  String get sectionGas => 'Gaz';

  @override
  String get tariffLabel => 'Option tarifaire';

  @override
  String get tariff54M => '54M · Progressive (ménage)';

  @override
  String get tariff54NM => '54NM · Progressive (non-ménage)';

  @override
  String get tariff51M =>
      '51M · Plages horaires : pointe / pleine / creux (ménage)';

  @override
  String get tariff51NM =>
      '51NM · Plages horaires : pointe / pleine / creux (non-ménage)';

  @override
  String get tariff52M =>
      '52M · Plages horaires : pointe / hors pointe (ménage)';

  @override
  String get tariff52NM =>
      '52NM · Plages horaires : pointe / hors pointe (non-ménage)';

  @override
  String get tariff53M => '53M · Plages horaires : jour / nuit (ménage)';

  @override
  String get tariff53NM => '53NM · Plages horaires : jour / nuit (non-ménage)';

  @override
  String get tariff23M => '23M · Progressive (ménage)';

  @override
  String get tariff23NM => '23NM · Progressive (non-ménage)';

  @override
  String get consumptionKwhLabel => 'Consommation (kWh)';

  @override
  String get consumptionHelper => 'Total du trimestre (3 mois)';

  @override
  String get pmdLabel => 'Puissance souscrite (PMD)';

  @override
  String get pmdHelper =>
      'En kilowatts (kW), indiquée sur la facture ou le compteur';

  @override
  String get slotTranche1 => 'Tranche 1';

  @override
  String get slotTranche2 => 'Tranche 2';

  @override
  String get slotTranche3 => 'Tranche 3';

  @override
  String get slotTranche4 => 'Tranche 4';

  @override
  String get slotPointe => 'Pointe';

  @override
  String get slotPleine => 'Pleine';

  @override
  String get slotCreux => 'Creux';

  @override
  String get slotHorsPointe => 'Hors pointe';

  @override
  String get slotJour => 'Jour';

  @override
  String get slotNuit => 'Nuit';

  @override
  String get gasInputModeVolume => 'Volume (m³)';

  @override
  String get gasInputModeThermies => 'Énergie (th)';

  @override
  String get gasInputModeMeter => 'Index du compteur';

  @override
  String get gasVolumeLabel => 'Volume de gaz (m³)';

  @override
  String get gasThermiesLabel => 'Énergie (th)';

  @override
  String get gasPreviousIndexLabel => 'Index précédent (m³)';

  @override
  String get gasCurrentIndexLabel => 'Index actuel (m³)';

  @override
  String get gasMeterHelper => 'Consommation = index actuel − index précédent';

  @override
  String get gasPcsLabel => 'PCS (th/m³)';

  @override
  String get gasPcsHelper => 'Par défaut 9,45 — plage autorisée de 8 à 12';

  @override
  String get sectionBillSettings => 'Paramètres de la facture';

  @override
  String get usageLabel => 'Type d\'usage';

  @override
  String get usageHousehold => 'Ménage';

  @override
  String get usageAgriculture => 'Agriculture';

  @override
  String get usageEconomic => 'Professionnel';

  @override
  String get locationLabel => 'Wilaya';

  @override
  String get communeTypeLabel => 'Type de commune';

  @override
  String get communeChefLieu => 'Chef-lieu';

  @override
  String get communeOther => 'Autre commune';

  @override
  String get communeHelper =>
      'Les communes chef-lieu paient la taxe d\'habitation la plus élevée.';

  @override
  String get communeAlwaysChefLieu =>
      'Toutes les communes de cette wilaya appliquent le tarif chef-lieu.';

  @override
  String get paymentLabel => 'Mode de paiement';

  @override
  String get paymentCash => 'Espèces à l\'agence';

  @override
  String get paymentOther => 'Chèque / virement / en ligne';

  @override
  String get zoneSouthNote =>
      'Wilaya du Sud : l\'électricité bénéficie du soutien de l\'État (65 % ménages et agriculture, 25 % professionnels).';

  @override
  String get zoneHighlandsNote =>
      'Wilaya des Hauts-Plateaux : l\'électricité bénéficie de 10 % de soutien de l\'État.';

  @override
  String get calculateButton => 'Calculer la facture';

  @override
  String get errorRequired => 'Champ obligatoire';

  @override
  String get errorInvalidNumber => 'Saisissez un nombre valide';

  @override
  String get errorNegativeNumber => 'La valeur ne peut pas être négative';

  @override
  String get errorPcsRange => 'Le PCS doit être compris entre 8 et 12';

  @override
  String get errorIndexOrder =>
      'L\'index actuel doit être supérieur ou égal à l\'index précédent';

  @override
  String get errorFixFields => 'Veuillez corriger les champs signalés.';

  @override
  String get resultTitle => 'Facture estimée';

  @override
  String get resultTotalDue => 'Total à payer';

  @override
  String get resultPeriod => 'Estimation trimestrielle · 3 mois (90 jours)';

  @override
  String resultPerMonth(String amount) {
    return 'Environ $amount par mois';
  }

  @override
  String get resultConsumption => 'Consommation';

  @override
  String get resultPrimeFixe => 'Prime fixe';

  @override
  String get resultConsumptionHt => 'Consommation hors taxes';

  @override
  String get resultVat9 => 'TVA 9 %';

  @override
  String get resultVat19 => 'TVA 19 %';

  @override
  String get resultTotalHt => 'Total hors taxes';

  @override
  String get resultTotalVat => 'TVA';

  @override
  String get resultTotalTtc => 'Total TTC';

  @override
  String resultSupport(String rate) {
    return 'Soutien de l\'État ($rate %)';
  }

  @override
  String get resultFixedDuty => 'Droit fixe radio/TV';

  @override
  String get resultHousingTax => 'Taxe d\'habitation';

  @override
  String get resultNet => 'Montant net';

  @override
  String get resultStampDuty => 'Droit de timbre';

  @override
  String get resultAverages => 'Moyennes et indicateurs';

  @override
  String get resultDailyConsumption => 'Consommation quotidienne moyenne';

  @override
  String get resultDailyCost => 'Coût énergétique quotidien moyen';

  @override
  String get resultTransparency =>
      'Contribution de transparence (non facturée)';

  @override
  String get resultMonthlyEstimate => 'Estimation mensuelle';

  @override
  String get resultTariff => 'Tarif';

  @override
  String get resultVolume => 'Volume';

  @override
  String get resultPcs => 'PCS';

  @override
  String get resultNoConsumption =>
      'Aucune consommation — charges fixes uniquement.';

  @override
  String get currencyDa => 'DA';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitTh => 'th';

  @override
  String get unitM3 => 'm³';

  @override
  String get unitKw => 'kW';

  @override
  String perDayKwh(String value) {
    return '$value kWh/jour';
  }

  @override
  String perDayTh(String value) {
    return '$value th/jour';
  }

  @override
  String get historyTitle => 'Historique';

  @override
  String get historyRecent => 'Dernières estimations';

  @override
  String get historyViewAll => 'Tout voir';

  @override
  String get historyEmptyTitle => 'Aucune estimation enregistrée';

  @override
  String get historyEmptyBody =>
      'Chaque facture calculée est enregistrée ici sur votre appareil.';

  @override
  String get historyDelete => 'Supprimer';

  @override
  String get historyClearAll => 'Tout effacer';

  @override
  String get historyClearConfirmTitle => 'Effacer l\'historique ?';

  @override
  String get historyClearConfirmBody =>
      'Toutes les estimations enregistrées seront supprimées de cet appareil.';

  @override
  String get historyCancel => 'Annuler';

  @override
  String get historyClear => 'Effacer';

  @override
  String get historyDeleted => 'Estimation supprimée';

  @override
  String get chartsTitle => 'Graphiques';

  @override
  String get chartsSubtitle =>
      'Dépenses mensuelles et répartition de l\'énergie';

  @override
  String get chartsMonthlyTitle => 'Dépenses mensuelles estimées';

  @override
  String get chartsMonthlySubtitle => '6 derniers mois, électricité et gaz';

  @override
  String get chartsMonthlyTotal => 'Total sur 6 mois';

  @override
  String get chartsMonthlyAverage => 'Moyenne mensuelle';

  @override
  String get chartsEnergyMixTitle => 'Répartition des dépenses énergétiques';

  @override
  String get chartsEnergyMixSubtitle =>
      'Part des dépenses estimées par énergie';

  @override
  String get chartsTotal => 'Total';

  @override
  String get chartsNoRecent => 'Aucune estimation sur les 6 derniers mois.';

  @override
  String get chartsEmptyTitle => 'Aucune donnée à afficher';

  @override
  String get chartsEmptyBody =>
      'Calculez une facture et vos tendances de dépenses apparaîtront ici.';

  @override
  String get privacyOptions => 'Options de confidentialité';

  @override
  String get advertisement => 'Publicité';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String privacyEffectiveDate(String date) {
    return 'Date d\'effet : $date';
  }

  @override
  String get privacyIntro =>
      'Mizan est une application gratuite et indépendante d\'estimation de factures. Cette politique explique quelles informations sont stockées sur votre appareil et comment fonctionne la publicité dans l\'application. Nous n\'exploitons ni comptes ni serveurs.';

  @override
  String get privacyIndependentBody =>
      'Mizan est un outil d\'estimation indépendant. Ce n\'est pas une facture officielle et il n\'est affilié ni approuvé par aucun organisme public ou fournisseur de services.';

  @override
  String get privacyLocalTitle => 'Données stockées sur votre appareil';

  @override
  String get privacyLocalBody =>
      'Vos saisies, estimations enregistrées (50 maximum), choix de langue, de thème et de police restent uniquement sur votre appareil. Ils ne nous sont jamais transmis. Vous pouvez supprimer une estimation ou tout l\'historique dans l\'application, et la désinstaller efface les données locales restantes.';

  @override
  String get privacyAdsTitle => 'Publicité et consentement';

  @override
  String get privacyAdsBody =>
      'L\'application est gratuite grâce à Google AdMob. Le Google Mobile Ads SDK peut collecter et partager automatiquement l\'adresse IP (pour estimer la localisation générale), les interactions avec l\'application (lancements, appuis, vues), des informations de diagnostic (journaux de plantage, temps de lancement, taux de blocage, consommation d\'énergie) et des identifiants d\'appareil ou de compte (identifiant publicitaire Android et app set ID). Ces données servent à la publicité, à l\'analyse et à la prévention de la fraude et sont chiffrées en transit via TLS. Lorsque la loi l\'exige, l\'application demande le consentement via Google User Messaging Platform avant de demander des publicités ; un bouton Options de confidentialité apparaît sur l\'accueil pour modifier votre choix. Aucune publicité n\'est demandée en cas de refus ou si les informations requises sont indisponibles.';

  @override
  String get privacyGoogleBody =>
      'Google traite les données collectées par le Mobile Ads SDK selon sa propre politique de confidentialité : https://policies.google.com/privacy. Vous pouvez réinitialiser ou supprimer votre identifiant publicitaire dans les paramètres Android de votre appareil.';

  @override
  String get privacyNoCollectTitle => 'Données que nous ne collectons pas';

  @override
  String get privacyNoCollectBody =>
      'Mizan n\'a ni compte ni connexion et ne demande pas votre nom, votre adresse e-mail, votre numéro de téléphone, vos contacts, vos photos, vos fichiers ni votre localisation précise. Nous ne vendons aucune donnée personnelle et n\'intégrons aucun outil tiers d\'analyse ou de rapport de plantage en dehors du Google Mobile Ads SDK.';

  @override
  String get privacyChildrenTitle => 'Confidentialité des enfants';

  @override
  String get privacyChildrenBody =>
      'Mizan s\'adresse à un public général et n\'est pas destiné aux enfants de moins de 13 ans. Nous ne collectons pas sciemment de données personnelles auprès d\'enfants. Si vous pensez qu\'un enfant a fourni des informations, contactez-nous pour nous aider à les supprimer.';

  @override
  String get privacyRetentionTitle => 'Conservation et suppression';

  @override
  String get privacyRetentionBody =>
      'L\'historique local reste sur votre appareil jusqu\'à sa suppression ou la désinstallation de l\'application. Les données collectées par Google sont conservées selon ses politiques. Vous pouvez utiliser le bouton Options de confidentialité lorsqu\'il est disponible, réinitialiser votre identifiant publicitaire ou ouvrir un ticket pour toute question sur cette politique.';

  @override
  String get privacyChangesTitle => 'Modifications de cette politique';

  @override
  String get privacyChangesBody =>
      'Nous pouvons mettre à jour cette politique lorsque l\'application ou les exigences légales évoluent. La version révisée affichera une nouvelle date d\'effet dans l\'application et sur la page en ligne.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String get privacyContactBody =>
      'Questions, demandes ou préoccupations concernant la confidentialité ? Ouvrez un ticket sur https://github.com/billelaggab/mizan/issues.';
}
