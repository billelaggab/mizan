# Mizan · ميزان

Application Android gratuite (soutenue par la publicité) pour estimer les factures d'électricité, de gaz et d'eau **avant la réception de la facture officielle**, avec graphiques et suivi des dépenses mensuelles. Développée avec Flutter.

**Traductions :** [English](../README.md) · [العربية](README.ar.md) · [Español](README.es.md) · [Deutsch](README.de.md)

---

## Identité

| | |
|---|---|
| **Nom arabe** | ميزان |
| **Nom anglais** | Mizan |
| **Nom du package** | `com.dzair.mizan` |
| **Version actuelle** | 1.0.0+1 |
| **Langues** | العربية (principale, RTL) · English · Français · Español · Deutsch |
| **Licence** | Propriétaire — tous droits réservés |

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
- [ ] **Étape 4 :** Moteur de calcul (électricité · gaz) avec tests unitaires
- [ ] **Étape 5 :** Écrans de saisie et de résultats
- [ ] **Étape 6 :** Historique et stockage local
- [ ] **Étape 7 :** Graphiques
- [ ] **Étape 8 :** Publicités (AdMob) + consentement (UMP)
- [ ] **Étape 9 :** Conformité Google Play (confidentialité · autorisations · fiche Play)
- [ ] **Étape 10 :** Build final (AAB) et QA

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

## Structure du projet

```
lib/
├── main.dart              # Point d'entrée (charge les préférences)
├── app/                   # Initialisation (MizanApp)
├── core/                  # Infrastructure partagée
│   ├── l10n/              # Fichiers ARB + AppLocalizations générées
│   ├── localization/      # Contrôleur de langue, portée et délégués
│   ├── theme/             # Couleurs, typographie, espacements, thèmes
│   ├── widgets/           # Widgets partagés (logo, menu de choix…)
│   └── app_info.dart      # Métadonnées de l'application
└── features/              # Fonctionnalités (un dossier par fonctionnalité)
    └── home/              # Écran d'accueil + widgets
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + licences OFL
```
