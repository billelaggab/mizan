<div align="center">

# Mizan · ميزان

Application Android gratuite (soutenue par la publicité) pour estimer les factures d'électricité, de gaz et d'eau **avant la réception de la facture officielle**, avec graphiques et suivi des dépenses mensuelles. Développée avec Flutter.

**Traductions :** [English](../README.md) · [العربية](README.ar.md) · [Español](README.es.md) · [Deutsch](README.de.md)

![Mizan — calculatrice intelligente de factures](play/store-listing/assets/feature_graphic_1024x500.png)

</div>

---

## Identité

| | |
|---|---|
| **Nom arabe** | ميزان |
| **Nom anglais** | Mizan |
| **Nom du package** | `com.dzair.mizan` |
| **Version actuelle** | 1.0.0+1 |
| **Langues** | العربية (principale, RTL) · English · Français · Español · Deutsch |
| **Licence** | [Licence Apache 2.0](../LICENSE) |

## Fonctionnalités prévues

- Estimation des factures d'électricité et de gaz (tarif progressif par tranches, tarifs double et triple horaire).
- Estimation de la facture d'eau (à venir).
- Calculateur de salaire et budget mensuel (à venir).
- Graphiques et diagrammes à barres pour l'évolution de la consommation.
- Stockage 100 % local, fonctionnement hors ligne.
- Alertes intelligentes en cas de dépassement des seuils.
- Interface moderne Material 3 avec mode sombre.

> ⚠️ **Avertissement :** Mizan est un outil d'estimation indépendant. Ce n'est pas une facture officielle et il ne représente aucun organisme public ni fournisseur d'énergie.

## État d'avancement

- [x] **Étape 1 :** Squelette du projet + package `com.dzair.mizan` + nom `Mizan` + synchronisation GitHub
- [x] **Étape 2 :** Localisation (ar · en · fr · es · de), RTL et sélecteur de langue
- [x] **Étape 3 :** Système de design (Modern UI · Material 3 · Mode sombre · polices arabe/latin)
- [x] **Étape 4 :** Moteur de calcul (électricité · gaz) avec tests unitaires
- [x] **Étape 5 :** Écrans de saisie et de résultats
- [x] **Étape 6 :** Historique et stockage local
- [x] **Étape 7 :** Graphiques
- [x] **Étape 8 :** Publicités (AdMob) + consentement (UMP)
- [x] **Étape 9 :** Conformité Google Play (confidentialité · autorisations · fiche Play)
- [x] **Étape 10 :** Build final (AAB) et QA

## Développement

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

Nécessite Flutter 3.50+ (Dart 3.14+).

## Système de design

- Thème Material 3 (`lib/core/theme/app_theme.dart`) avec palettes claire et sombre générées à partir de la couleur de marque émeraude `#0E7A5A`. L'apparence suit le système ou peut être forcée en clair/sombre ; le choix est enregistré dans `SharedPreferences` (clé `app.themeMode`).
- Polices arabe + latin intégrées (licence SIL Open Font License, voir `assets/fonts/licenses/`) : **Cairo** (par défaut), **Tajawal** et **Alyamama**. L'utilisateur choisit la police ; le choix est enregistré dans `SharedPreferences` (clé `app.font`).
- Les jetons d'espacement, de rayons, de couleurs et de typographie se trouvent dans `lib/core/theme/`.
- Écran d'accueil : bannière dégradée, cartes de calculateurs (électricité, gaz, eau, salaire/budget) et avertissement légal.

## Moteur de calcul

Le moteur de facturation est écrit en Dart pur dans `lib/features/calculator/domain/`, sans dépendance à Flutter, et entièrement couvert par des tests unitaires (`test/calculator_test.dart`, 66 cas).

Périmètre : électricité basse tension (`54M`, `54NM` progressifs ; `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM` à plages horaires), gaz naturel basse pression (`23M`, `23NM`) et factures combinées électricité + gaz. Tous les montants sont trimestriels (3 mois / 90 jours) en dinars algériens, hors taxes (HT) sauf mention contraire. Les règles suivent le simulateur officiel de facture de la CREG (`mouhakat.creg.dz`) et les tarifs de la décision CREG n° D/22-15/CD (applicables au 1er janvier 2016).

- **Électricité – progressif (DA/kWh HT) :** `54M` 0–125 : 1,7787 · 125–250 : 4,1789 · 250–1000 : 4,8120 · >1000 : 5,4796. `54NM` commence à 4,1789 pour 0–250, puis 4,8120 et 5,4796. La TVA est de 9 % sur les deux premières tranches et de 19 % au-delà.
- **Électricité – plages horaires (DA/kWh HT) :** `51` Pointe 8,1147, Pleine 2,1645, Creux 1,2050 ; `52` Pointe 8,1147, Hors-Pointe 1,7807 ; `53` Jour 4,8698, Nuit 1,2050. La TVA réduite de 9 % couvre les 250 premiers kWh au prorata des plages ; le reste est taxé à 19 %.
- **Prime fixe électricité :** `(redevance + PMD × MAD) × 3` avec TVA 9 %. `54M`/`54NM` : 4,37 DA/kW/mois ; `51` : 286,44 DA/mois + 29,85 DA/kW/mois ; `52` : 66,40 + 29,85 ; `53` : 66,40 + 14,81. Choix de PMD : 4, 6, 12, 20, 40, 60, 80 kW.
- **Gaz (DA/thermie HT, 1 thermie = m³ × PCS) :** `23M` 0–1125 : 0,1682 (9 %) · 1125–2500 : 0,3245 (9 %) · 2500–7500 : 0,4025 (19 %) · >7500 : 0,4599 (19 %). `23NM` 0–2500 : 0,3245 (9 %) · 2500–7500 : 0,4025 (19 %) · >7500 : 0,4599 (19 %). PCS par défaut : 9,45 thermie/m³ (plage acceptée 8–12) ; redevance fixe : 28,50 DA/mois (85,50 DA/trimestre, TVA 9 %).
- **Droits et taxes :** le droit fixe radio/TV ne s'applique qu'à l'usage ménage sur les tarifs électricité `M` : 0 jusqu'à 70 kWh, 25 jusqu'à 190 kWh, 100 jusqu'à 390 kWh, 200 au-delà (sur le total des kWh électriques de la facture). Taxe d'habitation trimestrielle : 150 DA (chef-lieu) ou 75 DA (autres) pour le tarif ménage, 600 / 300 DA pour le non-ménage ; sur une facture combinée, c'est le tarif électricité qui décide. Droit de timbre pour paiement en espèces : `max(5 DA, ceil(1 % × net))` ; aucun pour les autres moyens de paiement.
- **Soutien de l'État (électricité uniquement, déduit après TVA) :** les wilayas du sud (01, 03, 07, 08, 11, 30, 33, 37, 39, 47 et 49–58) accordent 65 % de (montant énergie électricité HT + prime fixe HT) aux ménages et agriculteurs, et 25 % aux autres activités économiques. Les wilayas des Hauts-Plateaux (17, 32, 45) accordent 10 % du montant de la consommation électrique HT. Le gaz n'est jamais subventionné. Les plafonds annuels (12 000 / 200 000 kWh) ne sont ni proratisés ni appliqués à une estimation trimestrielle, comme dans le simulateur officiel ; pour les Hauts-Plateaux, le moteur applique la règle documentée de 10 % sur une consommation correctement tranchée (le simulateur web a un bug de tarification sur `54M`).
- **Arrondi et compléments :** le HT de chaque tranche est arrondi au centime (demi vers le haut) avant le calcul de la TVA ; les totaux additionnent les lignes arrondies. Les moyennes quotidiennes divisent par 90 jours. La contribution de transparence (0,70 DA/kWh et 0,0007 DA/thermie) est affichée à titre indicatif et n'est jamais ajoutée au total.
- **Écarts mineurs :** le simulateur affiche un écart de 0,01 DA sur de rares égalités d'arrondi et sur l'arrondi des factures combinées ; le moteur conserve un arrondi déterministe demi vers le haut. La liste des wilayas du sud suit la géographie réelle (50 Bordj Badji Mokhtar incluse, 34 Bordj Bou Arreridj exclue) alors que la configuration du simulateur contient une coquille.

## Écrans de saisie et de résultats

`lib/features/calculator/presentation/` fournit le formulaire Material 3 et le détail du résultat ; les cartes électricité et gaz de l'accueil ouvrent directement le mode correspondant (l'eau et le salaire restent marqués *bientôt disponible*).

- **Mode énergie :** électricité, gaz, ou électricité + gaz sur une facture trimestrielle combinée.
- **Électricité :** choix parmi les 8 tarifs (`54M`, `54NM`, `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM`), saisie d'un total trimestriel en kWh pour les tarifs progressifs ou d'un champ par plage horaire, et sélection de la puissance souscrite PMD (4 à 80 kW).
- **Gaz :** choix de `23M` ou `23NM` et saisie du volume (m³), directement en thermies (th) ou à partir de deux index de compteur (actuel − précédent). Le PCS vaut 9,45 th/m³ par défaut et accepte 8 à 12.
- **Paramètres :** type d'usage (ménage, agriculture, professionnel), wilaya (les 58, avec avis de zone pour le Sud et les Hauts-Plateaux), type de commune (chef-lieu ou autre ; imposé pour Alger, Annaba, Constantine et Oran) et mode de paiement (espèces ou autre).
- **Validation :** les champs numériques acceptent les chiffres latins ou arabo-indiens et `.`, `,` ou `٫` comme séparateur décimal ; les erreurs (vide, non numérique, négatif, PCS hors plage, index inversé) s'affichent en ligne et sont localisées.
- **Résultats :** total à payer avec équivalent mensuel, une carte de détail par énergie (chaque ligne avec quantité × prix unitaire et TTC, puis consommation HT, prime fixe, TVA 9 %/19 % et TTC), une carte taxes et droits (TVA, soutien de l'État, droit radio/TV, taxe d'habitation, net, timbre, total final), une carte moyennes (quotidien kWh ou th, coût énergétique quotidien, estimation mensuelle, contribution de transparence indicative) et l'avertissement légal.

Les tests de widgets, de formatage et d'analyse des nombres se trouvent dans `test/calculator_ui_test.dart`, `test/calculator_data_test.dart` et `test/number_input_test.dart`.

## Historique et stockage local

Chaque calcul réussi est enregistré automatiquement dans un historique hors ligne stocké dans `SharedPreferences` (clé `calculator.history`, du plus récent au plus ancien, 50 entrées maximum). L'accueil affiche les trois dernières estimations avec un bouton *Tout voir* qui ouvre l'écran d'historique ; toucher une carte rouvre le détail complet du résultat.

- Les entrées conservent toutes les données de la facture (mode, tarifs, kWh/plages/PMD, volume/th/PCS du gaz, usage, wilaya, type de commune, mode de paiement) et un horodatage UTC ; le résultat est recalculé avec le même moteur déterministe à l'ouverture, si bien que les estimations enregistrées et nouvelles coïncident toujours.
- L'écran d'historique permet de supprimer une entrée et de tout effacer après confirmation ; les entrées corrompues ou obsolètes sont ignorées sans perdre le reste de l'historique.
- Les libellés, dates et dialogues sont localisés dans les cinq langues ; les horodatages utilisent les noms de mois de la locale avec des chiffres latins.
- Tests : `test/history_test.dart` (sérialisation, contrôleur, persistance, plafond, corruption) et `test/history_ui_test.dart` (enregistrement, réouverture, suppression, effacement, persistance après redémarrage, arabe RTL).

## Graphiques

`lib/features/calculator/presentation/charts_page.dart` transforme l'historique en visualisations, accessible depuis la carte *Graphiques* de l'accueil ou l'icône graphique de la barre d'historique.

- **Dépenses mensuelles estimées :** diagramme à barres groupées des 6 derniers mois calendaires, séparant électricité et gaz (énergie TTC) par mois, avec le total sur 6 mois et la moyenne mensuelle. Les mois sont libellés dans la locale courante avec des chiffres latins et la mise en page s'adapte au RTL.
- **Répartition des dépenses énergétiques :** diagramme en anneau indiquant la part et le montant de l'électricité face au gaz sur toutes les estimations enregistrées, avec un total compact au centre et des libellés sémantiques accessibles.
- L'agrégation pure Dart se trouve dans `lib/features/calculator/domain/history_stats.dart` (`HistoryStats.monthlySpend`, `HistoryStats.energyMix`) ; un historique vide affiche un message localisé à la place des graphiques.
- Tests : `test/history_stats_test.dart` (regroupement mensuel, changement d'année, entrées hors fenêtre, répartitions) et `test/charts_ui_test.dart` (état vide, graphiques depuis les factures enregistrées, accès depuis l'historique, arabe RTL et mise en page étroite).

## Publicités et consentement

L'application est gratuite grâce aux bannières Google AdMob, conditionnées au flux de consentement Google User Messaging Platform (UMP) fourni avec `google_mobile_ads` 9.3.0.

- **Flux de consentement au démarrage** (`lib/core/ads/`) : à chaque lancement l'application demande une mise à jour des informations de consentement, affiche le formulaire UMP si nécessaire, actualise `canRequestAds()` et l'exigence du formulaire d'options de confidentialité, puis initialise le Mobile Ads SDK. Toute erreur réseau, de consentement ou de SDK est interceptée et laisse les publicités désactivées sans affecter les calculateurs.
- **Conditionnement au consentement :** aucune bannière n'est demandée tant que UMP ne l'autorise pas. `AdBanner` se réduit à rien pendant l'attente, en cas de refus ou d'échec de chargement, sans déplacer le reste de la mise en page.
- **Emplacement :** une bannière adaptative ancrée en bas de l'accueil et une à la fin du détail du résultat. Chaque emplacement est étiqueté *Publicité* (traduit dans les cinq langues, avec libellé sémantique) et ne recouvre jamais les boutons ni le contenu.
- **Options de confidentialité :** lorsque UMP l'exige, un bouton localisé *Options de confidentialité* apparaît sur l'accueil (au-dessus de la bannière) et rouvre le formulaire d'options de confidentialité.
- **Configuration :** les identifiants de test officiels de Google sont utilisés par défaut (bannière `ca-app-pub-3940256099942544/9214589741`, ID d'application `ca-app-pub-3940256099942544~3347511713`). Pour une version de production, définissez la bannière avec `--dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` et ajoutez `admobAppId=ca-app-pub-...~...` dans `android/gradle.properties` ; le manifeste lit `${admobAppId}`. Pour les tests de consentement : `--dart-define=ADMOB_CONSENT_DEBUG_GEOGRAPHY=eea|us|other` et `--dart-define=ADMOB_CONSENT_TEST_DEVICE_IDS=<hashed-id,...>`.
- Tests : `test/ads_test.dart` (identifiants de test, filtrage par consentement, gestion des erreurs, actualisation du formulaire, sécurité à la destruction) et `test/ads_ui_test.dart` (initialisation au démarrage, visibilité/action des options de confidentialité, arabe RTL, refus du consentement, échec de bannière sur l'accueil et les résultats).

## Build de version et QA

La version `1.0.0+1` (versionName `1.0.0`, versionCode `1`) est prête pour Play Console une fois les identifiants AdMob de production et le keystore d'upload fournis.

- **Signature :** `android/app/build.gradle.kts` lit `android/key.properties` (`keyAlias`, `keyPassword`, `storeFile`, `storePassword`) lorsqu'il existe et signe les builds release avec le keystore d'upload ; sinon, les builds release locaux utilisent la signature debug pour les tests QA uniquement. `android/key.properties`, `*.jks` et `*.keystore` sont ignorés par Git. Activez Play App Signing.
- **Build :** ajoutez `admobAppId=ca-app-pub-...~...` dans vos propriétés Gradle utilisateur, puis lancez `flutter build appbundle --release --dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...`. Sortie : `build/app/outputs/bundle/release/app-release.aab`.
- **Vérification :** `flutter analyze` sans remarque, 167 tests réussis (`flutter test`), et un AAB release signé construit et vérifié localement (package `com.dzair.mizan`, versionName `1.0.0`, versionCode `1`, minSdk 24, targetSdk 36, libellé `Mizan`, uniquement des autorisations normales). Les étapes de QA manuelle sur appareil sont dans `docs/play/release-checklist.md`.

## Conformité Google Play et confidentialité

Les éléments de soumission Google Play se trouvent dans `docs/play/` ; la politique hébergée est `docs/privacy-policy.html` (cinq langues, arabe RTL, modes clair/sombre ; à publier via GitHub Pages depuis `/docs`).

- **Politique de confidentialité dans l'app :** un bouton *Politique de confidentialité* en pied de l'accueil ouvre une page hors ligne traduite dans les cinq langues (date d'effet `2026-12-21`) : stockage local uniquement, données collectées par Google Mobile Ads, consentement UMP, confidentialité des enfants, conservation et contact via le suivi des tickets.
- **Autorisations :** uniquement des autorisations normales (`INTERNET` et celles du SDK publicitaire : `AD_ID`, `ACCESS_NETWORK_STATE`, Privacy Sandbox) ; ni localisation, ni caméra, ni micro, ni contacts, ni stockage, ni autorisation à l'exécution. Voir `docs/play/permissions.md`.
- **Réponses Play Console :** `docs/play/data-safety.md` (types de données Google Mobile Ads, finalités, chiffrement), `docs/play/app-content.md` (publicités, accès, classement, public cible 13+, identifiant publicitaire, indépendance) et `docs/play/store-listing/` (titres, descriptions courtes/longues et notes de version en `en`, `ar`, `fr`, `es`, `de`, dans les limites Play et avec la mention estimation uniquement).
- **Liste de contrôle de version :** `docs/play/release-checklist.md` couvre l'hébergement de la politique, le remplacement des identifiants AdMob de test par ceux de production (`admobAppId` côté Gradle + `--dart-define=ADMOB_ANDROID_BANNER_ID=...`), la signature avec la clé d'upload, la compilation et la vérification de l'AAB, les tests QA et le déploiement.
- **Tests de garde :** `test/privacy_policy_ui_test.dart` (politique hors ligne, arabe RTL, écran étroit dans chaque langue) et `test/play_compliance_test.dart` (politique hébergée alignée sur les chaînes ARB, limites de longueur de la fiche, déclarations requises, autorisations du manifeste, scan des marques interdites).

## Licence

Le projet est distribué sous la [licence Apache 2.0](../LICENSE).
Copyright 2026 Billel Aggab. Voir [NOTICE](../NOTICE) pour les attributions et les mentions des tiers.
Les polices intégrées restent sous SIL Open Font License 1.1 (voir `assets/fonts/licenses/`).

## Structure du projet

```
lib/
├── main.dart              # Point d'entrée (charge les préférences)
├── app/                   # Initialisation (MizanApp)
├── core/                  # Infrastructure partagée
│   ├── ads/               # Bannière AdMob, contrôleur et portée de consentement UMP
│   ├── legal/             # Page de politique de confidentialité hors ligne
│   ├── l10n/              # Fichiers ARB + AppLocalizations générées
│   ├── localization/      # Contrôleur de langue, portée et délégués
│   ├── theme/             # Couleurs, typographie, espacements, thèmes
│   ├── widgets/           # Widgets partagés (logo, menu de choix…)
│   └── app_info.dart      # Métadonnées de l'application
└── features/              # Fonctionnalités (un dossier par fonctionnalité)
    ├── calculator/        # Moteur de facturation (domain/), historique local (data/) + interface saisie/résultats/graphiques (presentation/)
    └── home/              # Écran d'accueil + widgets
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + licences OFL
```
