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
- **Niveau 3** — Boucles : FOR/NEXT, WHILE, DO/LOOP, GOTO/GOSUB
- **Niveau 4** — Tableaux : DIM, parcours, multidimensionnels, DATA/READ, REDIM/SWAP
- **Niveau 5** — Fonctions : SUB, FUNCTION, portée
- **Niveau 6** — Texte : chaînes, conversions, formatage
- **Niveau 7** — Fichiers : lecture, écriture, sauvegarde
- **Niveau 8** — Programmation structurée : architecture, debugging
- **Niveau 9** — BASIC avancé : types, récursion, POO

### Histoire de BASIC
Dartmouth BASIC → Microsoft BASIC → Commodore → GW-BASIC → QuickBASIC → QBasic → Visual Basic → FreeBASIC

### Graphisme et jeux
Écran et clavier, dessin, animation et boucle de jeu

### Exercices
60 questions : QCM, vrai/faux, code à compléter, erreur à trouver, résultat à prédire

### Bug Hunter
Mode débogage interactif avec 18 niveaux (facile → expert)

### Challenges
16 défis de programmation de 5, 10 ou 30 minutes, avec indices et solution

### Playground
Éditeur de code avec modèles, sauvegarde locale et export en `.bas`. Il n'exécute pas le code : utilisez FreeBASIC (`fbc -lang qb programme.bas`) ou QB64.

### 27 Mini-Projects + 5 Grands Projets
Projets progressifs de Hello World à Mini RPG et Snake

### Documentation Complète
115 commandes BASIC documentées hors ligne

### Glossaire
40+ termes de programmation en français

### Installation
FreeBASIC pour Windows et Linux, QB64 pour macOS

### Système de Progression
Badges, scores, progression sauvegardée localement

### 4 thèmes
- **Clair** — Moderne et pédagogique
- **Sombre** — Optimisé pour la lecture
- **Système** — Suit le réglage de l'appareil
- **Rétro CRT** — Terminal rétro vert/ambre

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
│   ├── theme/
│   │   └── app_theme.dart       # Thèmes
│   └── utils/
│       └── lesson_content_parser.dart  # Sépare texte et code
├── models/
│   ├── lesson.dart
│   ├── exercise.dart
│   ├── project.dart
│   ├── challenge.dart
│   ├── bug_hunter_level.dart
│   ├── doc_command.dart
│   └── glossary_term.dart
├── data/
│   ├── lessons/                 # Contenu des leçons
│   ├── exercises/               # Exercices
│   ├── projects/                # Projets
│   ├── documentation/           # Documentation BASIC
│   ├── glossary/                # Glossaire
│   ├── installation_data.dart   # Guides d'installation
│   └── user_guide_data.dart     # Mode d'emploi
├── services/
│   └── storage_service.dart     # shared_preferences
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
- Flutter stable récent (testé avec 3.47)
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

### Signer l'application

Google Play refuse la clé de debug. Créez votre clé une seule fois, et gardez-en une copie en lieu sûr :

```bash
keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Créez ensuite `android/key.properties` (ignoré par git) :

```properties
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=upload-keystore.jks
```

---

## 📦 Dépendances

| Package | Usage |
|---------|-------|
| shared_preferences | Stockage local |
| provider | Gestion d'état |
| share_plus | Export des programmes |
| cupertino_icons | Icônes |

---

## 💾 Stockage

Tout est enregistré sur l'appareil avec `shared_preferences` :

| Donnée | Clé |
|--------|-----|
| Thème | `themeIndex`, `isRetro` |
| Leçons, exercices, projets, challenges | `progress_completedLessons`, `progress_completedExercises`, `progress_completedProjects`, `progress_completedChallenges` |
| Bugs trouvés | `progress_foundBugs` |
| Badges | `progress_unlockedBadges` |
| Dernière leçon | `progress_currentLessonId` |
| Favoris | `favorites_list` |
| Notes | `notes_map` |
| Programmes du Playground | `programs_map` |

Les leçons sont enregistrées par leur position (`niveau-position`) : ajoutez les nouvelles leçons à la fin d'un niveau pour ne pas décaler la progression existante.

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
- **4 thèmes** : Clair, Sombre, Système, Rétro CRT

---

## 📄 Licence

Projet éducatif. Utilisation libre.

---

*Basic Academy — Apprendre BASIC de zéro à expert*
