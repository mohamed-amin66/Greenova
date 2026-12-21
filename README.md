# 🌱 Greenova

<p align="center"><img src="assets/images/logo.png" alt="Logo Greenova" width="140"></p>

**Application mobile de gestion agricole, conçue pour fonctionner sans connexion Internet.**

Greenova permet à un agriculteur de centraliser les activités de son exploitation
(cultures, parcelles, récoltes, stock, irrigation) depuis son smartphone, en
exploitant le matériel du téléphone : caméra, GPS, capteurs de mouvement,
empreinte digitale et notifications.

> Projet éducatif — équipe de 6 membres · Flutter / Dart · Android

---

## 📋 Les six gestions

| # | Module | Matériel | Dossier | État |
|---|--------|----------|---------|------|
| 1 | Santé et croissance des plantes | Caméra + IA locale | `lib/modules/sante_et_croissance_des_plantes/` | 🚧 En cours |
| 2 | Parcelles et caractéristiques du terrain | GPS + accéléromètre / gyroscope | `lib/modules/parcelles_et_caracteristiques_du_terrain/` | 🚧 En cours |
| 3 | Profil et identification de l'agriculteur | Capteur d'empreintes | `lib/modules/profil_et_identification_de_lagriculteur/` | ✅ Terminé |
| 4 | Récoltes et rentabilité | Caméra | `lib/modules/recoltes_et_rentabilite/` | 🚧 En cours |
| 5 | Stock agricole | Caméra + scanner QR / code-barres | `lib/modules/stock_agricole/` | 🚧 En cours |
| 6 | Irrigation et planning agricole | GPS + notifications locales | `lib/modules/irrigation_et_planning_agricole/` | ✅ Terminé |

Chaque module a (ou aura) son propre `README.md` dans son dossier.

### ✅ Module 3 — Profil et identification (terminé)

- Création d'un profil local au premier lancement (agriculteur + exploitation)
- Déverrouillage par **empreinte digitale** (si le téléphone est compatible)
- **Code PIN de secours** à 4 chiffres, jamais stocké en clair (PBKDF2-HMAC-SHA256)
- Blocage de 30 s après 5 codes erronés
- **Verrouillage automatique** après inactivité (1 à 15 min) et au retour d'arrière-plan
- Modification du profil, changement du PIN, réinitialisation
- Données conservées dans le stockage chiffré du téléphone

Détails : [`lib/modules/profil_et_identification_de_lagriculteur/README.md`](lib/modules/profil_et_identification_de_lagriculteur/README.md)

### ✅ Module 6 — Irrigation et planning agricole (terminé)

- **Programmes récurrents** par parcelle : chaque jour, tous les N jours ou jours fixes, avec heure, date de début et de fin
- **Rappels locaux** sur le téléphone, sans Internet, même app fermée, reprogrammés après redémarrage
- **Agenda** sur 7 jours : arrosages prévus, faits, à faire maintenant ou oubliés
- **Saisie des arrosages réels** : durée, eau estimée (calculée d'après le débit du programme), état du sol, météo, observations
- **GPS** : position de la parcelle et position de la saisie (« saisi à 12 m de la parcelle »)
- **Historique** filtré par parcelle et par culture, total d'eau, eau par parcelle
- Tableau de bord « Ma ferme » branché sur les vraies données (prochain arrosage, eau des 7 derniers jours)

Détails : [`lib/modules/irrigation_et_planning_agricole/README.md`](lib/modules/irrigation_et_planning_agricole/README.md)

---

## 🎨 Design « Terre & Récolte »

L'identité visuelle s'inspire des champs : vert des haies, or du blé, terre cuite
des sillons, fond crème façon papier kraft.

| Couleur | Code | Rôle |
|---|---|---|
| Vert forêt | `#1F3D2B` | Couleur principale, boutons |
| Vert feuille | `#4F7B32` | Icônes, module Santé |
| Or du blé | `#DDA23A` | Accent, élément sélectionné |
| Terre cuite | `#B85A2B` | Titres de section, module Stock |
| Brun terre | `#6A4A2F` | Module Parcelles |
| Bleu eau | `#3C8DA6` | Module Irrigation |
| Crème | `#F6F0E3` | Fond de l'application |

- **Titres** : police *DM Serif Display* embarquée (`assets/fonts/`, licence OFL)
- **Motifs** : paysage de champs dessiné en code, coins en forme de feuille
- **Logo** : une pousse qui sort d'un champ labouré devant un soleil levant, dessiné en code (`lib/shared/widgets/greenova_mark.dart`).
  Les icônes Android (adaptative, ronde, monochrome Android 13) et web se régénèrent avec
  `flutter test tool/generate_app_icons_test.dart`

**Pour les modules**, utilisez les éléments communs plutôt que des couleurs en dur :

```dart
import 'package:greenova/core/theme/app_theme.dart';      // GreenovaColors, AppTheme
import 'package:greenova/shared/widgets/field_art.dart';  // FieldBanner, LeafBadge, SectionLabel

Text('Mes parcelles', style: AppTheme.display(24));
LeafBadge(icon: Icons.terrain_rounded, color: GreenovaColors.soil);
const SectionLabel('Historique');
FieldBanner(height: 160, child: ...);   // bandeau paysage
```

---

## 🛠️ Technologies

| Technologie | Rôle |
|---|---|
| Flutter / Dart | Application mobile |
| provider | Gestion d'état |
| flutter_secure_storage | Stockage local chiffré (profil, sécurité) |
| local_auth | Empreinte digitale |
| crypto | Hachage du code PIN |
| SQLite + Drift | Base de données locale (prévue pour les modules) |
| camera / image_picker | Photos des plantes et des factures |
| geolocator | Localisation GPS |
| flutter_local_notifications | Rappels d'irrigation et alertes de stock |
| TensorFlow Lite | Reconnaissance locale des maladies (prévue) |

---

## 🗂️ Structure

```
lib/
├── main.dart                 # Point d'entrée, navigation, tableau de bord
├── core/
│   └── theme/app_theme.dart  # Palette GreenovaColors + thème
├── shared/
│   ├── models/               # Modèles partagés (Crop, PlotReference, FarmerReference)
│   └── widgets/field_art.dart# Paysage, badges feuille, titres de section
└── modules/                  # Les 6 gestions (models, services, repositories,
                              #   providers, screens, widgets)
assets/fonts/                 # Police des titres
test/                         # Tests unitaires et de widgets
```

Voir [`ARCHITECTURE.md`](ARCHITECTURE.md) pour l'architecture en couches.

---

## 🚀 Démarrage

**Prérequis :** Flutter SDK (Dart 3), Android Studio ou VS Code, un téléphone Android
ou un émulateur.

```bash
git clone https://github.com/mohamed-amin66/Greenova.git
cd Greenova
flutter pub get
flutter run
```

Au premier lancement, l'application demande de créer le profil puis un code PIN.

> **Empreinte digitale :** à tester sur un vrai téléphone avec une empreinte
> enregistrée dans les paramètres Android. Sans empreinte, le code PIN suffit.

### Tests

```bash
flutter test
```

---

## 🤝 Travailler en équipe

1. Partir de `main` à jour : `git checkout main && git pull`
2. Créer une branche pour son module : `git checkout -b module-<nom>`
3. Ne modifier que son dossier de module ; coordonner les changements dans
   `lib/core/`, `lib/shared/` et `main.dart`
4. Lancer `flutter test` avant chaque commit
5. Pousser la branche et ouvrir une Pull Request vers `main`

Après chaque `git pull`, lancer `flutter pub get`.

Guide complet : [`CONTRIBUTING.md`](CONTRIBUTING.md) · Démarrage rapide : [`QUICKSTART.md`](QUICKSTART.md)

---

## 📌 Limites

- Les mesures GPS et de pente sont indicatives.
- La reconnaissance des maladies dépend du modèle d'IA et de la qualité des photos.
- Le téléphone seul ne mesure ni l'humidité du sol ni l'eau réellement distribuée.
- Les notifications dépendent des autorisations du système.

---

*Greenova — Cultivez mieux, même hors ligne.* 🌾
