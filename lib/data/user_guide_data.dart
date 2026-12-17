import 'package:flutter/material.dart';

class GuideSection {
  final IconData icon;
  final String title;
  final String description;
  final String content;

  const GuideSection({
    required this.icon,
    required this.title,
    required this.description,
    required this.content,
  });
}

class UserGuideData {
  static const List<GuideSection> sections = [
    GuideSection(
      icon: Icons.home,
      title: 'Accueil',
      description: 'Tableau de bord et navigation',
      content:
          'L\'accueil affiche votre progression dans le cours, votre niveau actuel et vos statistiques. '
          '« Continuer » ouvre la prochaine leçon à suivre. '
          'Les raccourcis mènent aux cours, au Playground, aux exercices, aux projets et à la documentation. '
          'La loupe lance une recherche dans toute l\'application.',
    ),
    GuideSection(
      icon: Icons.school,
      title: 'Cours',
      description: 'Leçons et apprentissage',
      content:
          'Les leçons sont réparties en 10 niveaux, de la découverte au BASIC avancé, plus deux sections : l\'histoire du langage, puis le graphisme et les jeux. '
          'Chaque leçon contient des explications, des exemples de code à copier et souvent un exercice à faire vous-même. '
          'À la fin, appuyez sur « Marquer comme terminée ». '
          'Vous pouvez suivre les leçons dans l\'ordre que vous voulez et les revoir quand vous voulez.',
    ),
    GuideSection(
      icon: Icons.trending_up,
      title: 'Progression',
      description: 'Suivi et badges',
      content:
          'L\'écran Progression (menu Plus) montre les leçons terminées par niveau, les exercices réussis, les projets et challenges terminés, et vos badges. '
          'Touchez un badge pour savoir comment l\'obtenir. '
          'Tout est enregistré sur votre appareil.',
    ),
    GuideSection(
      icon: Icons.quiz,
      title: 'Exercices',
      description: 'Pratique et validation',
      content:
          'Les exercices sont des questions à choix : QCM, vrai ou faux, code à compléter, erreur à trouver ou résultat à prédire. '
          'Touchez une réponse pour voir aussitôt la correction et l\'explication. '
          'L\'application reprend au premier exercice que vous n\'avez pas encore réussi. '
          'Les challenges de 5, 10 et 30 minutes proposent des programmes à écrire, avec indices et solution.',
    ),
    GuideSection(
      icon: Icons.bug_report,
      title: 'Bug Hunter',
      description: 'Mode débogage',
      content:
          'Un programme contenant une erreur vous est présenté, parfois avec un piège. '
          'Choisissez la bonne correction parmi les réponses. '
          'L\'explication et le code corrigé s\'affichent ensuite. '
          'Trouver 5 bugs différents débloque un badge.',
    ),
    GuideSection(
      icon: Icons.code,
      title: 'Playground',
      description: 'Éditeur de code',
      content:
          'Le Playground est un éditeur pour écrire du code BASIC. '
          'Il n\'exécute pas les programmes : pour les lancer, utilisez FreeBASIC avec la commande fbc -lang qb, ou QB64. '
          'Vous pouvez partir d\'un modèle, sauvegarder vos programmes sur l\'appareil, les rouvrir depuis l\'icône dossier, les copier ou les exporter dans un fichier .bas.',
    ),
    GuideSection(
      icon: Icons.construction,
      title: 'Projets',
      description: 'Défis complets',
      content:
          'Les mini-projets et les grands projets se réalisent dans FreeBASIC ou QB64. '
          'Chacun présente un objectif, un cahier des charges, des étapes, un indice et une solution complète à consulter quand vous avez essayé. '
          'Des idées d\'amélioration permettent d\'aller plus loin. '
          'Appuyez sur « Marquer comme terminé » à la fin.',
    ),
    GuideSection(
      icon: Icons.favorite,
      title: 'Favoris',
      description: 'Éléments sauvegardés',
      content:
          'Touchez le cœur d\'une leçon ou d\'une commande de la documentation pour l\'ajouter aux favoris, et touchez-le à nouveau pour la retirer. '
          'Depuis l\'écran Favoris (menu Plus), touchez un élément pour l\'ouvrir.',
    ),
    GuideSection(
      icon: Icons.note,
      title: 'Notes',
      description: 'Notes personnelles',
      content:
          'Dans une leçon, l\'icône en forme de note permet d\'écrire une note personnelle. '
          'Il y a une note par leçon : la rouvrir permet de la compléter. '
          'Toutes vos notes sont réunies dans l\'écran Notes (menu Plus), où vous pouvez les modifier ou les supprimer. '
          'Elles restent sur votre appareil.',
    ),
    GuideSection(
      icon: Icons.menu_book,
      title: 'Documentation',
      description: 'Référence du langage',
      content:
          'La documentation présente les commandes BASIC avec leur définition, leur syntaxe, un exemple, le résultat attendu, les erreurs courantes et la compatibilité. '
          'Utilisez la barre de recherche pour trouver une commande. '
          'Tout est consultable sans connexion.',
    ),
    GuideSection(
      icon: Icons.settings,
      title: 'Paramètres',
      description: 'Configuration',
      content:
          'Les paramètres permettent de choisir le thème et de réinitialiser la progression. '
          'Vos choix sont enregistrés automatiquement.',
    ),
    GuideSection(
      icon: Icons.palette,
      title: 'Thèmes',
      description: 'Personnalisation visuelle',
      content:
          'Quatre choix sont proposés : Clair, Sombre, Système (suit le réglage de votre appareil) et Rétro CRT, qui imite un ancien terminal vert. '
          'Le changement est immédiat et ne modifie pas vos données.',
    ),
    GuideSection(
      icon: Icons.restore,
      title: 'Réinitialisation',
      description: 'Réinitialiser la progression',
      content:
          'Dans Paramètres, « Réinitialiser la progression » efface les leçons, exercices, projets et challenges terminés ainsi que les badges. '
          'Une confirmation est demandée et l\'action est irréversible. '
          'Vos notes, vos favoris et les programmes du Playground sont conservés.',
    ),
  ];
}
