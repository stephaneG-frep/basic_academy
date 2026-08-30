import 'package:flutter/material.dart';

class GuideSection {
  final IconData icon;
  final String title;
  final String description;
  final String content;

  GuideSection({
    required this.icon,
    required this.title,
    required this.description,
    required this.content,
  });
}

class UserGuideData {
  static final List<GuideSection> sections = [
    GuideSection(
      icon: Icons.home,
      title: 'Accueil',
      description: 'Tableau de bord et navigation',
      content: getUserGuideSections()[0]['content']!,
    ),
    GuideSection(
      icon: Icons.school,
      title: 'Cours',
      description: 'Leçons et apprentissage',
      content: getUserGuideSections()[1]['content']!,
    ),
    GuideSection(
      icon: Icons.trending_up,
      title: 'Progression',
      description: 'Suivi et badges',
      content: getUserGuideSections()[2]['content']!,
    ),
    GuideSection(
      icon: Icons.quiz,
      title: 'Exercices',
      description: 'Pratique et validation',
      content: getUserGuideSections()[3]['content']!,
    ),
    GuideSection(
      icon: Icons.bug_report,
      title: 'Bug Hunter',
      description: 'Mode débogage',
      content: getUserGuideSections()[4]['content']!,
    ),
    GuideSection(
      icon: Icons.code,
      title: 'Playground',
      description: 'Éditeur de code',
      content: getUserGuideSections()[5]['content']!,
    ),
    GuideSection(
      icon: Icons.construction,
      title: 'Projets',
      description: 'Défis complets',
      content: getUserGuideSections()[6]['content']!,
    ),
    GuideSection(
      icon: Icons.favorite,
      title: 'Favoris',
      description: 'Éléments sauvegardés',
      content: getUserGuideSections()[7]['content']!,
    ),
    GuideSection(
      icon: Icons.note,
      title: 'Notes',
      description: 'Notes personnelles',
      content: getUserGuideSections()[8]['content']!,
    ),
    GuideSection(
      icon: Icons.menu_book,
      title: 'Documentation',
      description: 'Référence du langage',
      content: getUserGuideSections()[9]['content']!,
    ),
    GuideSection(
      icon: Icons.settings,
      title: 'Paramètres',
      description: 'Configuration',
      content: getUserGuideSections()[10]['content']!,
    ),
    GuideSection(
      icon: Icons.palette,
      title: 'Thèmes',
      description: 'Personnalisation visuelle',
      content: getUserGuideSections()[11]['content']!,
    ),
    GuideSection(
      icon: Icons.restore,
      title: 'Réinitialisation',
      description: 'Réinitialiser la progression',
      content: getUserGuideSections()[12]['content']!,
    ),
  ];
}

List<Map<String, String>> getUserGuideSections() {
  return [
    {
      'title': 'Accueil',
      'content':
          'L\'écran d\'accueil est le point de départ de votre apprentissage. '
          'Il affiche un tableau de bord complet de votre progression dans le cours BASIC. '
          'Vous y trouverez votre pourcentage de progression global, le nombre de leçons complétées et votre streak (série de jours consécutifs d\'étude). '
          'Les leçons recommandées apparaissent en haut de l\'écran pour vous guider vers la prochaine étape. '
          'Utilisez les raccourcis rapides pour accéder directement aux sections principales : Cours, Exercices, Playground et Documentation. '
          'Le tableau de bord se met à jour automatiquement à chaque connexion.',
    },
    {
      'title': 'Cours',
      'content':
          'La section Cours contient l\'ensemble des leçons organisées par thème et par difficulté. '
          'Les leçons sont classées en catégories : Bases de la programmation, Structures de contrôle, Fonctions, Graphisme, Fichiers et Avancé. '
          'Chaque leçon comprend une explication théorique, des exemples de code et un quiz de validation. '
          'Pour naviguer, utilisez les flèches ou swipez horizontalement. '
          'Les leçons complétées sont marquées d\'une coche verte. '
          'Vous pouvez reprendre n\'importe quelle leçon à tout moment, même si elle est déjà complétée. '
          'Un marque-page automatique sauvegarde votre dernière position dans chaque leçon.',
    },
    {
      'title': 'Progression',
      'content':
          'La progression est suivie automatiquement par l\'application. '
          'Chaque leçon complétée avec un score de 70% ou plus est considérée comme acquise. '
          'La barre de progression globale indique le pourcentage total du cours terminé. '
          'Vous pouvez visualiser votre progression par catégorie (Bases, Contrôle, Fonctions, etc.). '
          'Un historique de vos activités récentes est disponible dans la section Progression. '
          'Les badges et achievements sont débloqués en atteignant des jalons spécifiques (5 leçons, 10 leçons, streak de 7 jours, etc.). '
          'Vous pouvez réinitialiser votre progression depuis les Paramètres si vous souhaitez recommencer.',
    },
    {
      'title': 'Exercices',
      'content':
          'Les exercices vous permettent de mettre en pratique les concepts appris dans les cours. '
          'Chaque exercice présente un énoncé, un éditeur de code et des tests de validation. '
          'Écrivez votre solution dans l\'éditeur, puis cliquez sur "Vérifier" pour lancer les tests. '
          'Les tests vérifient la sortie de votre programme contre les résultats attendus. '
          'Vous disposez de plusieurs tentatives. Si vous êtes bloqué, un indice peut être affiché. '
          'Les exercices sont classés par difficulté (Facile, Moyen, Difficile) et par thème. '
          'Compléter tous les exercices d\'un thème débloque un badge spécial.',
    },
    {
      'title': 'Bug Hunter',
      'content':
          'Le mode Bug Hunter est un jeu éducatif où vous devez trouver et corriger des erreurs dans du code BASIC. '
          'Un programme avec des bugs vous est présenté. Votre mission est d\'identifier les erreurs et de proposer les corrections. '
          'Les types d\'erreurs incluent : erreurs de syntaxe, erreurs de logique, boucles infinies, variables non initialisées, etc. '
          'Vous gagnez des points en trouvant les bugs rapidement et en proposant des corrections précises. '
          'Le mode Bug Hunter est classé par niveaux de difficulté. '
          'C\'est un excellent moyen de développer votre esprit de débogage et votre compréhension du code.',
    },
    {
      'title': 'Playground',
      'content':
          'Le Playground est un éditeur de code intégré qui vous permet d\'écrire et d\'exécuter du code BASIC directement dans l\'application. '
          'L\'éditeur propose la coloration syntaxique, l\'autocomplétion et la détection d\'erreurs en temps réel. '
          'Pour exécuter votre code, appuyez sur le bouton "Exécuter" ou utilisez le raccourci Ctrl+Enter. '
          'La sortie s\'affiche dans la console en dessous de l\'éditeur. '
          'Vous pouvez sauvegarder vos programmes dans l\'onglet "Mes programmes" pour y accéder ultérieurement. '
          'Le Playground supporte les instructions PRINT, INPUT, les boucles FOR, WHILE, DO, les fonctions, les tableaux et les graphiques.',
    },
    {
      'title': 'Projets',
      'content':
          'La section Projets propose des défis complets à réaliser de A à Z. '
          'Chaque projet inclut un cahier des charges, des indications et des étapes à suivre. '
          'Les projets vont du simple (calculatrice) au complexe (jeu en mode texte). '
          'Vous commencez avec le code de base et enrichissez progressivement le programme. '
          'À la fin de chaque projet, vous avez un programme fonctionnel et complet. '
          'Les projets sont classés par niveau : Débutant, Intermédiaire, Avancé. '
          'Partagez vos réalisations et comparez votre solution avec celles des autres utilisateurs.',
    },
    {
      'title': 'Favoris',
      'content':
          'La section Favoris vous permet de sauvegarder les leçons, exercices et documentation que vous souhaitez retrouver rapidement. '
          'Pour ajouter un élément en favori, appuyez sur l\'icône cœur à côté du titre. '
          'Vous pouvez organiser vos favoris par catégorie. '
          'Les favoris sont synchronisés entre vos appareils si vous avez un compte. '
          'C\'est l\'endroit idéal pour marquer les leçons que vous souhaitez revoir ou les concepts à réviser. '
          'Vous pouvez retirer un favori en appuyant à nouveau sur l\'icône cœur.',
    },
    {
      'title': 'Notes',
      'content':
          'La section Notes vous permet de prendre des notes personnelles tout au long de votre apprentissage. '
          'Vous pouvez créer, modifier et supprimer des notes. '
          'Chaque note peut être associée à une leçon spécifique ou être générale. '
          'Les notes sont enregistrées localement sur votre appareil. '
          'Utilisez les notes pour stocker des astuces, des résumés ou des snippets de code utiles. '
          'La recherche dans les notes vous permet de retrouver rapidement une information. '
          'Vous pouvez also exporter vos notes en texte brut.',
    },
    {
      'title': 'Documentation',
      'content':
          'La section Documentation est une référence complète du langage BASIC. '
          'Elle contient la liste de toutes les commandes, fonctions et instructions avec leur syntaxe, des exemples et des remarques. '
          'Utilisez la barre de recherche pour trouver rapidement une commande spécifique. '
          'Chaque entrée de la documentation inclut : la définition, la syntaxe officielle, un exemple concret, le résultat attendu, des remarques d\'utilisation, les erreurs courantes et les notes de compatibilité. '
          'La documentation couvre les commandes BASIC standards, les fonctions mathématiques, les opérations sur les chaînes, les instructions graphiques et les opérations sur les fichiers. '
          'Consultez la documentation chaque fois que vous avez un doute sur une commande.',
    },
    {
      'title': 'Paramètres',
      'content':
          'La section Paramètres vous permet de personnaliser l\'expérience d\'utilisation. '
          'Vous pouvez modifier le thème de l\'application (Clair, Sombre, Système). '
          'La taille du texte de l\'éditeur peut être ajustée (Petit, Moyen, Grand). '
          'Le mode debug affiche des informations supplémentaires lors de l\'exécution du code. '
          'Vous pouvez activer ou désactiver les notifications de rappel d\'étude. '
          'La langue de l\'application peut être changée. '
          'La réinitialisation de la progression est disponible si vous souhaitez recommencer depuis zéro. '
          'Les paramètres sont sauvegardés automatiquement.',
    },
    {
      'title': 'Thèmes',
      'content':
          'L\'application propose trois thèmes visuels pour adapter l\'apparence à vos préférences. '
          'Le thème Clair utilise un fond blanc avec du texte sombre, idéal pour une utilisation en journée. '
          'Le thème Sombre utilise un fond sombre avec du texte clair, réduisant la fatigue oculaire en soirée. '
          'Le thème Système détecte automatiquement le thème de votre appareil et s\'adapte en conséquence. '
          'Le thème affecte l\'ensemble de l\'interface : l\'accueil, les cours, l\'éditeur, la documentation et les paramètres. '
          'Le changement de thème est immédiat et n\'affecte pas vos données.',
    },
    {
      'title': 'Réinitialisation',
      'content':
          'La réinitialisation de la progression efface toutes vos données d\'apprentissage : leçons complétées, scores, badges et streaks. '
          'Cette action est irréversible. Une boîte de dialogue de confirmation s\'affiche avant la réinitialisation. '
          'Vos notes et favoris ne sont pas affectés par la réinitialisation. '
          'Vos programmes sauvegardés dans le Playground restent intacts. '
          'Pour réinitialiser, allez dans Paramètres puis "Réinitialiser la progression". '
          'Confirmez en tapant "RÉINITIALISER" dans le champ de texte. '
          'Vous pouvez annuler l\'opération tant que vous n\'avez pas confirmé.',
    },
  ];
}
