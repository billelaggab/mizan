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
- [ ] **Étape 3 :** Système de design (Modern UI · Material 3 · Mode sombre)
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

## Structure du projet

```
lib/
├── main.dart              # Point d'entrée
├── app/                   # Initialisation (MizanApp)
└── features/              # Fonctionnalités (un dossier par fonctionnalité)
    └── home/              # Écran d'accueil
```
