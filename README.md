# BASIC Academy

**Apprendre BASIC de zéro à expert**

Application pédagogique Flutter complète pour apprendre le langage BASIC, de la découverte de l'informatique jusqu'à la programmation avancée.

---

## 🎯 Objectif

BASIC Academy est une application éducative permettant à quelqu'un qui ne connaît rien à la programmation d'apprendre progressivement le langage BASIC. L'application fonctionne principalement hors ligne, sans compte obligatoire.

## 📱 Fonctionnalités

### Cours Progressifs (10 niveaux)
- **Niveau 0** — Découverte : ordinateur, programmation, BASIC, premier programme
- **Niveau 1** — Fondamentaux : PRINT, INPUT, variables, opérateurs
- **Niveau 2** — Conditions : IF/THEN/ELSE, AND/OR/NOT, SELECT CASE
- **Niveau 3** — Boucles : FOR/NEXT, WHILE, DO/LOOP
- **Niveau 4** — Tableaux : DIM, parcours, multidimensionnels
- **Niveau 5** — Fonctions : SUB, FUNCTION, portée
- **Niveau 6** — Texte : chaînes, conversions, formatage
- **Niveau 7** — Fichiers : lecture, écriture, sauvegarde
- **Niveau 8** — Programmation structurée : architecture, debugging
- **Niveau 9** — BASIC avancé : types, récursion, POO

### Histoire de BASIC
Dartmouth BASIC → Microsoft BASIC → Commodore → GW-BASIC → QuickBASIC → QBasic → Visual Basic → FreeBASIC

### Exercices
- QCM, vrai/faux, compléter le code
- Trouver l'erreur, prédire le résultat
- Remettre les lignes dans l'ordre

### Bug Hunter
Mode débogage interactif avec 15 niveaux (facile → expert)

### Challenges
- 5 minutes (pair/impair, moyenne, palindrome)
- 10 minutes (calculatrice, pyramide ASCII)
- 30 minutes (aventure textuelle, Mini RPG)

### Playground
Éditeur de code pédagogique avec export en `.bas`

### 22 Mini-Projects + 4 Grands Projets
Projets progressifs de Hello World à Mini RPG

### Documentation Complète
75+ commandes BASIC documentées hors ligne

### Glossaire
40+ termes de programmation en français

### Installation
Guides complets pour Windows, Linux et macOS

### Système de Progression
Badges, scores, progression sauvegardée localement

### 3 Thèmes
- **Clair** — Moderne et pédagogique
- **Sombre** — Optimisé pour la lecture
- **Retro CRT** — Terminal rétro vert/ambre

---

## 🏗️ Architecture

```
lib/
├── main.dart                    # Point d'entrée
├── app/
│   └── app.dart                 # MaterialApp
├── core/
│   ├── constants/
│   │   └── app_constants.dart   # Constantes
│   ├── routes/
│   │   └── app_routes.dart      # Routes
│   └── theme/
│       └── app_theme.dart       # Thèmes
├── models/
│   ├── lesson.dart
│   ├── exercise.dart
│   ├── project.dart
│   ├── challenge.dart
│   ├── bug_hunter_level.dart
│   ├── doc_command.dart
│   ├── glossary_term.dart
│   └── user_note.dart
├── data/
│   ├── lessons/                 # Contenu des leçons
│   ├── exercises/               # Exercices
│   ├── projects/                # Projets
│   ├── documentation/           # Documentation BASIC
│   ├── glossary/                # Glossaire
│   ├── installation_data.dart   # Guides d'installation
│   └── user_guide_data.dart     # Mode d'emploi
├── services/
│   └── storage_service.dart     # Hive storage
├── providers/
│   ├── theme_provider.dart
│   ├── progress_provider.dart
│   ├── favorites_provider.dart
│   └── notes_provider.dart
├── screens/
│   ├── main_shell.dart          # Navigation
│   ├── home/                    # Tableau de bord
│   ├── lessons/                 # Cours
│   ├── practice/                # Exercices, Bug Hunter, Challenges
│   ├── projects/                # Mini-projets et grands projets
│   ├── more/                    # Plus (documentation, glossaire, etc.)
│   ├── playground/              # Éditeur de code
│   └── search/                  # Recherche globale
└── widgets/                     # Composants réutilisables
```

---

## 🚀 Installation

### Prérequis
- Flutter SDK ≥ 3.2.0
- Dart SDK ≥ 3.2.0
- Android Studio ou VS Code (pour le développement)
- Émulateur Android ou appareil physique

### Configuration

```bash
# Cloner le projet
git clone <repo-url>
cd basic_academy

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

### Build Android APK

```bash
# Build release
flutter build apk --release

# APK généré : build/app/outputs/flutter-apk/app-release.apk
```

### Build App Bundle (Google Play)

```bash
flutter build appbundle --release
```

---

## 📦 Dépendances

| Package | Version | Usage |
|---------|---------|-------|
| flutter | SDK | Framework UI |
| hive_ce | ^2.8.0 | Stockage local |
| hive_ce_flutter | ^2.5.0 | Hive Flutter |
| shared_preferences | ^2.3.3 | Paramètres simples |
| provider | ^6.1.2 | Gestion d'état |
| google_fonts | ^6.2.1 | Typographie |
| path_provider | ^2.1.4 | Chemins fichiers |
| share_plus | ^10.1.4 | Partage |
| intl | ^0.19.0 | Formatage |

---

## 💾 Stockage

L'application utilise **Hive CE** pour le stockage local :

| Donnée | Clé Hive |
|--------|----------|
| Thème | `settings/themeIndex`, `settings/isRetro` |
| Leçons terminées | `progress/completedLessons` |
| Exercices réussis | `progress/completedExercises` |
| Projets terminés | `progress/completedProjects` |
| Challenges | `progress/completedChallenges` |
| Badges | `progress/unlockedBadges` |
| Dernière leçon | `progress/currentLessonId` |
| Favoris | `favorites/favorites` |
| Notes | `notes/notes` |

---

## 🔧 Personnalisation

### Ajouter une leçon

1. Créer un fichier dans `lib/data/lessons/`
2. Importer `Lesson` depuis `../../models/lesson.dart`
3. Retourner une `List<Lesson>` avec le contenu
4. Ajouter l'import dans `lessons_data.dart`

### Ajouter un exercice

1. Ouvrir `lib/data/exercises/exercises_data.dart`
2. Ajouter un objet `Exercise` dans `getAllExercises()`

### Ajouter un projet

1. Ouvrir `lib/data/projects/projects_data.dart`
2. Ajouter un objet `Project` dans `getAllProjects()`

### Modifier les thèmes

Modifier `lib/core/theme/app_theme.dart` pour ajuster les couleurs et styles.

---

## 📝 Notes Techniques

- **Mobile-first** : optimisé pour 360px-412px
- **Hors ligne** : pas de connexion requise
- **Pas de compte** : tout est stocké localement
- **Material 3** : design moderne
- **3 thèmes** : Clair, Sombre, Retro CRT

---

## 📄 Licence

Projet éducatif. Utilisation libre.

---

*Basic Academy — Apprendre BASIC de zéro à expert*
