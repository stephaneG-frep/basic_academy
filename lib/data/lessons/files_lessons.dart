import '../../models/lesson.dart';

List<Lesson> getFilesLessons() {
  return [
    Lesson(
      id: 'file_01',
      title: "Lire et écrire des fichiers",
      subtitle: "Stockez les données de vos programmes dans des fichiers",
      level: 7,
      order: 1,
      category: "Fichiers",
      tags: const ['fichiers', 'OPEN', 'PRINT #', 'INPUT #', 'CLOSE'],
      sections: [
        LessonSection(
          title: "Pourquoi les fichiers ?",
          content:
              "Quand un programme s'arrête, toutes les variables et données sont perdues. "
              "Les fichiers permettent de sauvegarder les données sur le disque dur "
              "pour les retrouver plus tard.\n\n"
              "Exemples d'utilisation :\n"
              "- Sauvegarder les scores d'un jeu.\n"
              "- Enregistrer les contacts d'un répertoire.\n"
              "- Stocker les résultats d'un calcul.\n"
              "- Créer des rapports.\n\n"
              "Un fichier est comme un carnet : on peut y écrire, le relire, "
              "et le conserver indéfiniment.",
        ),
        LessonSection(
          title: "Ouvrir un fichier : OPEN",
          content:
              "Avant de lire ou écrire, il faut ouvrir le fichier avec OPEN :\n\n"
              "OPEN \"fichier.txt\" FOR OUTPUT AS #1\n"
              "→ Ouvre le fichier pour l'écriture (crée le fichier s'il n'existe pas).\n\n"
              "OPEN \"fichier.txt\" FOR INPUT AS #1\n"
              "→ Ouvre le fichier pour la lecture (le fichier doit exister).\n\n"
              "OPEN \"fichier.txt\" FOR APPEND AS #1\n"
              "→ Ouvre pour ajouter du contenu à la fin.\n\n"
              "Le #1 est le numéro de fichier (1 à 255). On peut avoir plusieurs fichiers ouverts "
              "simultanément avec des numéros différents.",
        ),
        LessonSection(
          title: "Écrire dans un fichier : PRINT #",
          content:
              "PRINT # écrit dans le fichier comme PRINT écrit à l'écran :\n\n"
              "OPEN \"donnees.txt\" FOR OUTPUT AS #1\n"
              'PRINT #1, "Bonjour le monde !"\n'
              'PRINT #1, "Deuxième ligne"\n'
              'PRINT #1, "Nombre : "; 42\n'
              "CLOSE #1\n\n"
              "Le contenu du fichier \"donnees.txt\" sera :\n"
              "Bonjour le monde !\n"
              "Deuxième ligne\n"
              "Nombre :  42\n\n"
              "WRITE # écrit avec des guillemets autour des chaînes :\n"
              'WRITE #1, "Alice", 25, "Paris"\n'
              '→ "Alice",25,"Paris"\n'
              "C'est utile pour les données structurées.",
        ),
        LessonSection(
          title: "Lire un fichier : INPUT # et LINE INPUT #",
          content:
              "INPUT # lit une valeur depuis le fichier :\n"
              "OPEN \"donnees.txt\" FOR INPUT AS #1\n"
              'INPUT #1, texte\$\n'
              'PRINT texte\$\n'
              "CLOSE #1\n\n"
              "LINE INPUT # lit une ligne entière (y compris les virgules) :\n"
              "OPEN \"donnees.txt\" FOR INPUT AS #1\n"
              "LINE INPUT #1, ligne\$\n"
              'PRINT ligne\$\n'
              "CLOSE #1\n\n"
              "Pour lire tout un fichier :\n"
              "OPEN \"donnees.txt\" FOR INPUT AS #1\n"
              "WHILE NOT EOF(1)\n"
              "    LINE INPUT #1, ligne\$\n"
              "    PRINT ligne\$\n"
              "WEND\n"
              "CLOSE #1\n\n"
              "EOF(1) retourne VRAI quand on est à la fin du fichier.",
        ),
        LessonSection(
          title: "Fermer un fichier : CLOSE",
          content:
              "CLOSE ferme un fichier et libère les ressources :\n"
              "CLOSE #1\n\n"
              "Fermer un fichier est OBLIGATOIRE après l'avoir ouvert. "
              "Si vous ne le fermez pas :\n"
              "- Les données peuvent ne pas être sauvegardées.\n"
              "- Le fichier reste « verrouillé » par le programme.\n"
              "- D'autres programmes ne peuvent pas y accéder.\n\n"
              "Bonne pratique : fermez toujours vos fichiers dès que vous avez fini.\n\n"
              "CLOSE #1           ' ferme le fichier 1\n"
              "CLOSE              ' ferme TOUS les fichiers ouverts\n\n"
              "Fermer tous les fichiers est utile en cas d'erreur imprévue.",
        ),
        LessonSection(
          title: "Exemple : cahier de notes persistant",
          content:
              'PRINT "=== CAHIER DE NOTES ==="\n'
              'PRINT "1. Ajouter une note"\n'
              'PRINT "2. Afficher les notes"\n'
              'PRINT "3. Calculer la moyenne"\n'
              'INPUT "Choix : "; choix\n\n'
              'IF choix = 1 THEN\n'
              '    INPUT "Matière : "; matiere\$\n'
              '    INPUT "Note : "; note\n'
              '    OPEN "notes.txt" FOR APPEND AS #1\n'
              '    WRITE #1, matiere\$, note\n'
              "    CLOSE #1\n"
              '    PRINT "Note enregistrée !"\n'
              'ELSEIF choix = 2 THEN\n'
              '    OPEN "notes.txt" FOR INPUT AS #1\n'
              '    PRINT "--- Liste des notes ---"\n'
              "    WHILE NOT EOF(1)\n"
              "        LINE INPUT #1, ligne\$\n"
              "        PRINT ligne\$\n"
              "    WEND\n"
              "    CLOSE #1\n"
              'ELSEIF choix = 3 THEN\n'
              '    OPEN "notes.txt" FOR INPUT AS #1\n'
              "    somme = 0\n"
              "    nb = 0\n"
              "    WHILE NOT EOF(1)\n"
              "        INPUT #1, m\$, n\n"
              "        somme = somme + n\n"
              "        nb = nb + 1\n"
              "    WEND\n"
              "    CLOSE #1\n"
              "    IF nb > 0 THEN\n"
              '        PRINT "Moyenne : "; somme / nb\n'
              "    ELSE\n"
              '        PRINT "Aucune note"\n'
              "    END IF\n"
              "END IF",
        ),
        LessonSection(
          title: "Erreurs courantes avec les fichiers",
          content:
              "1. Ouvrir pour INPUT un fichier qui n'existe pas :\n"
              "   → Erreur. Vérifiez avec DIR ou créez le fichier d'abord.\n\n"
              "2. Oublier CLOSE :\n"
              "   Les données peuvent être perdues. Fermez toujours.\n\n"
              "3. Lire après la fin du fichier :\n"
              "   Utilisez WHILE NOT EOF(1) pour éviter cette erreur.\n\n"
              "4. Mélanger les numéros de fichiers :\n"
              "   #1 et #2 sont différents. Ne les confondez pas.\n\n"
              "5. Ne pas vérifier les erreurs :\n"
              "   En BASIC moderne, on peut utiliser ON ERROR pour gérer les erreurs.",
          exercise:
              "Créez un programme qui :\n"
              "1. Sauvegarde les scores d'un jeu dans un fichier.\n"
              "2. Lit un fichier texte et affiche son contenu ligne par ligne.\n"
              "3. Copie le contenu d'un fichier dans un autre.",
        ),
      ],
    ),
    Lesson(
      id: 'file_02',
      title: "Fichiers binaires",
      subtitle: "Manipulez des données brutes pour des performances optimales",
      level: 7,
      order: 2,
      category: "Fichiers",
      tags: const ['binaire', 'GET', 'PUT', 'données brutes'],
      sections: [
        LessonSection(
          title: "Texte vs binaire",
          content:
              "Un fichier texte stocke tout sous forme de caractères lisibles. "
              "Un fichier binaire stocke les données en bytes bruts, comme elles sont "
              "stockées en mémoire.\n\n"
              "Avantages du binaire :\n"
              "- Plus compact (pas de conversion texte).\n"
              "- Plus rapide à lire/écrire.\n"
              "- Permet de stocker des types complexes (tableaux, enregistrements).\n\n"
              "Inconvénients :\n"
              "- Non lisible par un éditeur de texte.\n"
              "- Plus difficile à déboguer.\n"
              "- Pas portable entre différentes architectures.",
        ),
        LessonSection(
          title: "Lire et écrire en binaire : GET et PUT",
          content:
              "OPEN \"data.bin\" FOR BINARY AS #1\n\n"
              "' Écrire un nombre entier\n"
              "n = 42\n"
              "PUT #1, , n\n\n"
              "' Écrire une chaîne\n"
              "message\$ = \"Bonjour\"\n"
              "PUT #1, , message\$\n\n"
              "' Revenir au début et relire le nombre\n"
              "SEEK #1, 1\n"
              "GET #1, , x\n"
              "PRINT x\n"
              "CLOSE #1\n\n"
              "Les opérations GET et PUT travaillent avec des variables. "
              "La position est gérée automatiquement ou peut être spécifiée.\n\n"
              "Exemple :\n"
              "OPEN \"scores.bin\" FOR BINARY AS #1\n"
              "score = 100\n"
              "PUT #1, , score\n"
              "CLOSE #1\n\n"
              "Ce programme écrit la valeur 100 en binaire dans le fichier.",
        ),
        LessonSection(
          title: "Enregistrements (TYPE)",
          content:
              "Les enregistrements permettent de regrouper plusieurs valeurs :\n\n"
              "TYPE Eleve\n"
              "    nom AS STRING * 20\n"
              "    age AS INTEGER\n"
              "    moyenne AS SINGLE\n"
              "END TYPE\n\n"
              "DIM e1 AS Eleve\n"
              "e1.nom = \"Alice\"\n"
              "e1.age = 25\n"
              "e1.moyenne = 15.5\n\n"
              "' Sauvegarder l'enregistrement\n"
              "OPEN \"eleves.bin\" FOR BINARY AS #1\n"
              "PUT #1, , e1\n"
              "CLOSE #1\n\n"
              "Les enregistrements sont comme des structures de données. "
              "Ils sont très utiles pour les bases de données simples.",
        ),
        LessonSection(
          title: "Exemple : base de données simple",
          content:
              "TYPE Contact\n"
              "    nom AS STRING * 30\n"
              "    telephone AS STRING * 15\n"
              "    email AS STRING * 40\n"
              "END TYPE\n\n"
              "SUB AjouterContact()\n"
              "    DIM c AS Contact\n"
              '    INPUT "Nom : "; c.nom\n'
              '    INPUT "Téléphone : "; c.telephone\n'
              '    INPUT "Email : "; c.email\n\n'
              "    OPEN \"contacts.dat\" FOR BINARY AS #1\n"
              "    SEEK #1, LOF(1) + 1\n"
              "    PUT #1, , c\n"
              "    CLOSE #1\n"
              '    PRINT "Contact ajouté !"\n'
              "END SUB\n\n"
              "LOF(1) retourne la longueur du fichier. "
              "SEEK positionne le curseur à la fin pour ajouter.",
        ),
        LessonSection(
          title: "Erreurs courantes avec les fichiers binaires",
          content:
              "1. Taille incorrecte des données :\n"
              "   GET/PUT travaillent avec des octets. Assurez-vous que la taille "
              "correspond au type de variable.\n\n"
              "2. Position incorrecte :\n"
              "   Utilisez SEEK pour vous positionner avant GET/PUT.\n\n"
              "3. Mélanger texte et binaire :\n"
              "   Un fichier binaire ne doit pas être lu avec LINE INPUT.\n\n"
              "4. Oublier la taille fixe des chaînes dans les enregistrements :\n"
              "   STRING * 20 alloue exactement 20 octets, pas moins, pas plus.",
          exercise:
              "Créez un programme qui :\n"
              "1. Sauvegarde des scores de jeu en binaire.\n"
              "2. Lit une base de contacts depuis un fichier binaire.\n"
              "3. Compare les performances entre fichiers texte et binaire.",
        ),
      ],
    ),
  ];
}
