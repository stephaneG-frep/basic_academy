import '../../models/lesson.dart';

List<Lesson> getArraysLessons() {
  return [
    Lesson(
      id: 'arr_01',
      title: "Introduction aux tableaux",
      subtitle: "Stockez plusieurs valeurs dans une seule variable",
      level: 4,
      order: 1,
      category: "Tableaux",
      tags: const ['tableau', 'DIM', 'indices', 'stockage'],
      sections: [
        LessonSection(
          title: "Pourquoi les tableaux ?",
          content:
              "Imaginez que vous voulez stocker les notes de 30 élèves. Sans tableau, il faudrait "
              "30 variables : note1, note2, note3, ... note30. C'est long et difficile à gérer.\n\n"
              "Un tableau est une collection de valeurs stockées sous un seul nom, chacune "
              "identifiée par un numéro (l'indice). C'est comme une rangée de casiers :\n"
              "- Chaque casier contient une valeur.\n"
              "- Chaque casier a un numéro.\n"
              "- On accède à une valeur par son numéro.\n\n"
              "En BASIC, on déclare un tableau avec DIM :\n"
              "DIM notes(30)\n\n"
              "Cela crée un tableau de 30 cases, nommé 'notes'.",
        ),
        LessonSection(
          title: "Déclarer et utiliser un tableau",
          content:
              "DIM crée un tableau et définit sa taille :\n"
              "DIM nom_tableau(taille)\n\n"
              "Les indices commencent à 0 (ou 1 selon la version) :\n"
              "DIM notes(5)  ' tableau de 5 éléments (indices 0 à 5)\n\n"
              "Assigner des valeurs :\n"
              "notes(0) = 15\n"
              "notes(1) = 18\n"
              "notes(2) = 12\n"
              "notes(3) = 20\n"
              "notes(4) = 14\n\n"
              "Lire des valeurs :\n"
              'PRINT notes(0)  \' affiche 15\n'
              'PRINT notes(3)  \' affiche 20\n\n'
              "Utiliser comme n'importe quelle variable :\n"
              "moyenne = (notes(0) + notes(1) + notes(2) + notes(3) + notes(4)) / 5",
        ),
        LessonSection(
          title: "Remplir un tableau avec une boucle",
          content:
              "La vraie puissance des tableaux apparaît avec les boucles :\n\n"
              "DIM notes(5)\n\n"
              "FOR i = 0 TO 4\n"
              '    PRINT "Note"; i + 1;\n'
              '    INPUT " : ", notes(i)\n'
              "NEXT i\n\n"
              "moyenne = 0\n"
              "FOR i = 0 TO 4\n"
              "    moyenne = moyenne + notes(i)\n"
              "NEXT i\n"
              "moyenne = moyenne / 5\n\n"
              'PRINT "Moyenne : "; moyenne\n\n'
              "Sans tableau, on ne pourrait pas utiliser une boucle pour lire ou calculer. "
              "Le tableau permet de traiter 5 notes avec 5 lignes de code, "
              "que ce soit 5 ou 500 notes.",
        ),
        LessonSection(
          title: "Exemple complet : gestion de notes",
          content:
              'PRINT "=== GESTION DE NOTES ==="\n'
              'INPUT "Nombre d\'élèves : "; n\n'
              'DIM notes(n)\n\n'
              "FOR i = 1 TO n\n"
              '    PRINT "Note élève"; i;\n'
              '    INPUT " : ", notes(i)\n'
              "NEXT i\n\n"
              "' Calcul de la moyenne\n"
              "somme = 0\n"
              "FOR i = 1 TO n\n"
              "    somme = somme + notes(i)\n"
              "NEXT i\n"
              "moyenne = somme / n\n\n"
              "' Trouver la note max et min\n"
              "maxi = notes(1)\n"
              "mini = notes(1)\n"
              "FOR i = 2 TO n\n"
              "    IF notes(i) > maxi THEN maxi = notes(i)\n"
              "    IF notes(i) < mini THEN mini = notes(i)\n"
              "NEXT i\n\n"
              'PRINT "Moyenne : "; moyenne\n'
              'PRINT "Note maximale : "; maxi\n'
              'PRINT "Note minimale : "; mini\n',
        ),
        LessonSection(
          title: "Erreurs courantes avec les tableaux",
          content:
              "1. Hors limites (out of bounds) :\n"
              "   DIM notes(5) → les indices valides sont 0 à 5.\n"
              "   notes(6) = 10 → ERREUR ! L'indice est trop grand.\n\n"
              "2. Oublier DIM :\n"
              "   Certaines versions de BASIC créent le tableau automatiquement, "
              "mais c'est une mauvaise pratique. Utilisez toujours DIM.\n\n"
              "3. Confondre la taille et le dernier indice :\n"
              "   DIM t(10) crée un tableau avec 11 éléments (0 à 10), pas 10.\n\n"
              "4. Mélanger types dans un tableau :\n"
              "   Un tableau numérique ne peut pas contenir de chaînes.\n"
              "   DIM noms\$(10) pour un tableau de chaînes.",
          exercise:
              "Créez un programme qui :\n"
              "1. Demande 10 nombres et affiche leur moyenne.\n"
              "2. Demande 5 prénoms et les affiche dans l'ordre alphabétique.\n"
              "3. Trouve le maximum et le minimum dans un tableau de 20 nombres aléatoires.",
        ),
      ],
    ),
    Lesson(
      id: 'arr_02',
      title: "Parcourir un tableau",
      subtitle: "Techniques pour explorer et manipuler les tableaux",
      level: 4,
      order: 2,
      category: "Tableaux",
      tags: const ['parcours', 'boucle', 'recherche', 'tri'],
      sections: [
        LessonSection(
          title: "Le parcours simple",
          content:
              "Parcourir un tableau, c'est examiner chaque élément un par un. "
              "On utilise une boucle FOR avec l'indice :\n\n"
              "DIM nombres(9)\n"
              "FOR i = 0 TO 9\n"
              "    nombres(i) = INT(RND * 100)\n"
              "NEXT i\n\n"
              "' Parcours et affichage\n"
              "FOR i = 0 TO 9\n"
              '    PRINT nombres(i);\n'
              "NEXT i\n"
              "PRINT\n\n"
              "On peut aussi parcourir dans le sens inverse :\n"
              "FOR i = 9 TO 0 STEP -1\n"
              "    PRINT nombres(i);\n"
              "NEXT i",
        ),
        LessonSection(
          title: "La recherche dans un tableau",
          content:
              "Rechercher une valeur dans un tableau est une opération courante :\n\n"
              "DIM nombres(9)\n"
              "FOR i = 0 TO 9\n"
              "    nombres(i) = INT(RND * 100)\n"
              "NEXT i\n\n"
              "cible = 42\n"
              "trouve = 0\n\n"
              "FOR i = 0 TO 9\n"
              "    IF nombres(i) = cible THEN\n"
              "        PRINT \"Trouvé à l'indice \"; i\n"
              "        trouve = 1\n"
              "        EXIT FOR\n"
              "    END IF\n"
              "NEXT i\n\n"
              "IF trouve = 0 THEN\n"
              '    PRINT "Non trouvé"\n'
              "END IF\n\n"
              "EXIT FOR sort de la boucle dès qu'on trouve la valeur, "
              "ce qui est plus efficace que de continuer à chercher.",
        ),
        LessonSection(
          title: "Le tri à bulles",
          content:
              "Trier un tableau est un classique. Le tri à bulles compare chaque paire "
              "d'éléments adjacents et les échange si nécessaire :\n\n"
              "DIM t(4)\n"
              "t(0) = 34\n"
              "t(1) = 12\n"
              "t(2) = 56\n"
              "t(3) = 8\n"
              "t(4) = 45\n\n"
              "' Tri à bulles\n"
              "FOR i = 0 TO 3\n"
              "    FOR j = 0 TO 3 - i\n"
              "        IF t(j) > t(j + 1) THEN\n"
              "            temp = t(j)\n"
              "            t(j) = t(j + 1)\n"
              "            t(j + 1) = temp\n"
              "        END IF\n"
              "    NEXT j\n"
              "NEXT i\n\n"
              "' Affichage trié\n"
              "FOR i = 0 TO 4\n"
              "    PRINT t(i);\n"
              "NEXT i\n\n"
              "Résultat : 8 12 34 45 56",
        ),
        LessonSection(
          title: "Compter et comptabiliser",
          content:
              "Deux opérations courantes sur les tableaux :\n\n"
              "' Compter les occurrences d'une valeur\n"
              "DIM t(9)\n"
              "FOR i = 0 TO 9\n"
              "    t(i) = INT(RND * 5)\n"
              "NEXT i\n\n"
              "compteur = 0\n"
              "FOR i = 0 TO 9\n"
              "    IF t(i) = 3 THEN compteur = compteur + 1\n"
              "NEXT i\n"
              'PRINT "La valeur 3 apparaît "; compteur; " fois"\n\n'
              "' Compter les valeurs supérieures à une limite\n"
              "superieures = 0\n"
              "FOR i = 0 TO 9\n"
              "    IF t(i) > 3 THEN superieures = superieures + 1\n"
              "NEXT i\n"
              'PRINT superieures; " valeurs supérieures à 3"\n',
        ),
        LessonSection(
          title: "Erreurs courantes",
          content:
              "1. Parcourir au-delà des limites :\n"
              "   FOR i = 0 TO 10 sur un tableau DIM t(9) → erreur.\n\n"
              "2. Oublier que les indices commencent à 0 :\n"
              "   DIM t(5) a les indices 0, 1, 2, 3, 4, 5 → 6 éléments, pas 5.\n\n"
              "3. Ne pas initialiser le tableau avant de le lire.\n\n"
              "4. Confondre l'indice et la valeur :\n"
              "   t(i) = i est différent de t(i) = t(i) + 1.",
          exercise:
              "Créez un programme qui :\n"
              "1. Remplit un tableau de 20 nombres aléatoires et affiche les doublons.\n"
              "2. Trie un tableau de prénoms par ordre alphabétique.\n"
              "3. Calcule la médiane d'un tableau trié.",
        ),
      ],
    ),
    Lesson(
      id: 'arr_03',
      title: "Tableaux multidimensionnels",
      subtitle: "Des tableaux à deux dimensions pour les matrices",
      level: 4,
      order: 3,
      category: "Tableaux",
      tags: const ['matrice', '2D', 'dimension', 'grille'],
      sections: [
        LessonSection(
          title: "Un tableau à deux dimensions",
          content:
              "Un tableau 2D est comme une grille ou un tableau Excel : il a des lignes "
              "et des colonnes.\n\n"
              "DIM matrice(3, 4)  ' 3 lignes, 4 colonnes\n\n"
              "On accède aux éléments avec deux indices :\n"
              "matrice(ligne, colonne)\n\n"
              "Exemple :\n"
              "matrice(0, 0) = 10  ' ligne 0, colonne 0\n"
              "matrice(0, 1) = 20  ' ligne 0, colonne 1\n"
              "matrice(1, 2) = 30  ' ligne 1, colonne 2\n\n"
              "On remplit avec des boucles imbriquées :\n"
              "FOR i = 0 TO 2\n"
              "    FOR j = 0 TO 3\n"
              "        matrice(i, j) = i * 4 + j + 1\n"
              "    NEXT j\n"
              "NEXT i",
        ),
        LessonSection(
          title: "Afficher une matrice",
          content:
              "' Affichage d'une matrice en format tableau\n"
              "DIM m(2, 3)\n\n"
              "' Remplissage\n"
              "FOR i = 0 TO 2\n"
              "    FOR j = 0 TO 3\n"
              "        m(i, j) = (i + 1) * 10 + (j + 1)\n"
              "    NEXT j\n"
              "NEXT i\n\n"
              "' Affichage\n"
              "FOR i = 0 TO 2\n"
              "    FOR j = 0 TO 3\n"
              "        PRINT TAB(j * 6); m(i, j);\n"
              "    NEXT j\n"
              "    PRINT\n"
              "NEXT i\n\n"
              "TAB(j * 6) décale le curseur pour aligner les colonnes. "
              "C'est comme remplir un tableur.",
        ),
        LessonSection(
          title: "Opérations sur les matrices",
          content:
              "' Addition de deux matrices\n"
              "DIM A(2, 2), B(2, 2), C(2, 2)\n\n"
              "' Remplir A et B\n"
              "FOR i = 0 TO 2\n"
              "    FOR j = 0 TO 2\n"
              "        A(i, j) = i + j\n"
              "        B(i, j) = i * j\n"
              "    NEXT j\n"
              "NEXT i\n\n"
              "' C = A + B\n"
              "FOR i = 0 TO 2\n"
              "    FOR j = 0 TO 2\n"
              "        C(i, j) = A(i, j) + B(i, j)\n"
              "    NEXT j\n"
              "NEXT i\n\n"
              "' Afficher C\n"
              "FOR i = 0 TO 2\n"
              "    FOR j = 0 TO 2\n"
              '        PRINT C(i, j); " ";\n'
              "    NEXT j\n"
              "    PRINT\n"
              "NEXT i",
        ),
        LessonSection(
          title: "Exemple : jeu de la vie simplifié",
          content:
              "DIM grille(4, 4), nouvelle(4, 4)\n\n"
              "' Initialisation\n"
              "FOR i = 0 TO 4\n"
              "    FOR j = 0 TO 4\n"
              "        grille(i, j) = INT(RND * 2)\n"
              "    NEXT j\n"
              "NEXT i\n\n"
              "' Afficher la grille\n"
              "FOR i = 0 TO 4\n"
              "    FOR j = 0 TO 4\n"
              "        IF grille(i, j) = 1 THEN\n"
              '            PRINT " O ";\n'
              "        ELSE\n"
              '            PRINT " . ";\n'
              "        END IF\n"
              "    NEXT j\n"
              "    PRINT\n"
              "NEXT i\n\n"
              "Ce programme simple montre comment les tableaux 2D "
              "permettent de modéliser des grilles et des espaces.",
        ),
        LessonSection(
          title: "Erreurs courantes avec les tableaux 2D",
          content:
              "1. Confondre lignes et colonnes :\n"
              "   DIM t(3, 5) → 4 lignes (0-3), 6 colonnes (0-5).\n"
              "   L'indice de ligne est le premier, colonne le second.\n\n"
              "2. Boucle inversée :\n"
              "   FOR i = 0 TO colonnes → erreur, i doit parcourir les lignes.\n\n"
              "3. Oublier une dimension dans DIM :\n"
              "   DIM t(3) crée un tableau 1D, pas 2D.\n"
              "   DIM t(3, 3) crée un tableau 2D.\n\n"
              "4. Trop de dimensions :\n"
              "   BASIC supporte généralement jusqu'à 8 dimensions. "
              "Au-delà de 3, c'est très difficile à visualiser.",
          exercise:
              "Créez un programme qui :\n"
              "1. Additionne deux matrices 3×3.\n"
              "2. Affiche la transposée d'une matrice (lignes ↔ colonnes).\n"
              "3. Trouve le plus grand élément d'une matrice.",
        ),
      ],
    ),
    Lesson(
      id: 'arr_04',
      title: 'DATA, READ et RESTORE',
      subtitle: 'Intégrer des listes de données dans un programme',
      level: 4,
      order: 4,
      category: 'Tableaux',
      tags: const ['DATA', 'READ', 'RESTORE', 'données'],
      sections: [
        LessonSection(
          title: 'Pourquoi DATA ?',
          content:
              'Pour remplir un tableau avec des valeurs connues d\'avance, on peut écrire une affectation par case. C\'est long :\n'
              '\n'
              '10 DIM J\$(7)\n'
              '20 LET J\$(1) = "Lundi"\n'
              '30 LET J\$(2) = "Mardi"\n'
              '40 LET J\$(3) = "Mercredi"\n'
              '\n'
              'DATA permet de ranger toutes les valeurs dans une liste, et READ de les lire une par une. Le programme devient plus court et les données sont faciles à modifier.',
        ),
        LessonSection(
          title: 'Lire une liste avec READ',
          content:
              'Chaque READ prend la valeur suivante de la liste DATA :\n'
              '\n'
              '10 READ A\n'
              '20 READ B\n'
              '30 PRINT A + B\n'
              '40 END\n'
              '50 DATA 12, 30\n'
              '\n'
              'Ce programme affiche 42 : A reçoit 12, puis B reçoit 30.\n'
              '\n'
              'Les lignes DATA peuvent être placées n\'importe où, souvent à la fin. BASIC ne les exécute pas : il les met bout à bout, comme une seule longue liste.',
        ),
        LessonSection(
          title: 'Remplir un tableau',
          content:
              'READ devient vraiment utile avec une boucle :\n'
              '\n'
              '10 DIM J\$(7)\n'
              '20 FOR I = 1 TO 7\n'
              '30 READ J\$(I)\n'
              '40 NEXT I\n'
              '50 INPUT "Numéro du jour (1 à 7) : ", N\n'
              '60 IF N >= 1 AND N <= 7 THEN PRINT J\$(N)\n'
              '70 END\n'
              '100 DATA "Lundi", "Mardi", "Mercredi", "Jeudi"\n'
              '110 DATA "Vendredi", "Samedi", "Dimanche"\n'
              '\n'
              'Les guillemets sont obligatoires si un texte contient une virgule ou deux-points. Les mettre partout est une bonne habitude.',
        ),
        LessonSection(
          title: 'Mélanger textes et nombres',
          content:
              'On peut alterner les types, à condition de lire dans le même ordre :\n'
              '\n'
              '10 READ NB\n'
              '20 FOR I = 1 TO NB\n'
              '30 READ P\$\n'
              '40 READ H\n'
              '50 PRINT P\$; " :"; H; " habitants"\n'
              '60 NEXT I\n'
              '70 END\n'
              '100 DATA 3\n'
              '110 DATA "Village A", 850\n'
              '120 DATA "Village B", 1200\n'
              '130 DATA "Village C", 430\n'
              '\n'
              'La première valeur indique combien d\'éléments suivent. Pour en ajouter un, il suffit d\'une ligne DATA de plus et de changer ce nombre.',
        ),
        LessonSection(
          title: 'RESTORE : recommencer la lecture',
          content:
              'Après le dernier READ, la liste est épuisée. RESTORE revient au début :\n'
              '\n'
              '10 FOR T = 1 TO 2\n'
              '20 RESTORE\n'
              '30 FOR I = 1 TO 3\n'
              '40 READ M\$\n'
              '50 PRINT M\$; " ";\n'
              '60 NEXT I\n'
              '70 PRINT\n'
              '80 NEXT T\n'
              '90 END\n'
              '100 DATA "un", "deux", "trois"\n'
              '\n'
              'Ce programme affiche deux fois : un deux trois\n'
              '\n'
              'On peut aussi écrire RESTORE 100 pour reprendre la lecture à partir de la ligne 100. C\'est pratique quand le programme contient plusieurs listes.',
        ),
        LessonSection(
          title: 'Erreurs courantes avec DATA',
          content:
              '1. Lire plus de valeurs qu\'il n\'y en a :\n'
              '   BASIC signale « Out of DATA ». Comptez vos valeurs ou utilisez RESTORE.\n'
              '\n'
              '2. Lire un texte dans une variable numérique :\n'
              '   L\'ordre des READ doit correspondre à celui des DATA.\n'
              '\n'
              '3. Oublier une virgule entre deux valeurs :\n'
              '   BASIC voit alors une seule valeur.\n'
              '\n'
              '4. Vouloir enregistrer avec DATA :\n'
              '   Ces valeurs font partie du programme et ne changent pas. Pour garder des résultats, utilisez un fichier (niveau 7).',
          exercise:
              'Créez un programme qui :\n'
              '1. Lit les 12 mois de l\'année dans un tableau et affiche celui choisi.\n'
              '2. Lit 5 notes et calcule leur moyenne.\n'
              '3. Lit des mots français avec leur traduction anglaise et interroge l\'utilisateur.',
        ),
      ],
    ),
    Lesson(
      id: 'arr_05',
      title: 'Tableaux dynamiques et SWAP',
      subtitle: 'Choisir la taille pendant le programme et échanger des valeurs',
      level: 4,
      order: 5,
      category: 'Tableaux',
      tags: const ['REDIM', 'UBOUND', 'SWAP', 'tri'],
      sections: [
        LessonSection(
          title: 'Une taille choisie pendant le programme',
          content:
              'Avec DIM, la taille est fixée à l\'avance. Si l\'on ne connaît pas encore le nombre d\'éléments, REDIM crée le tableau avec la taille voulue au moment voulu :\n'
              '\n'
              'INPUT "Combien de notes ? ", n\n'
              'REDIM notes(n)\n'
              'FOR i = 1 TO n\n'
              '    INPUT "Note : ", notes(i)\n'
              'NEXT i\n'
              'PRINT "Dernière note :"; notes(n)\n'
              '\n'
              'Un tel tableau s\'appelle un tableau dynamique.',
        ),
        LessonSection(
          title: 'Agrandir un tableau',
          content:
              'On peut utiliser REDIM plusieurs fois, mais attention : le contenu est effacé à chaque fois.\n'
              '\n'
              'REDIM t(3)\n'
              't(1) = 50\n'
              'REDIM t(10)\n'
              'PRINT t(1)\n'
              '\n'
              'Ce programme affiche 0.\n'
              '\n'
              'Avec QB64 et FreeBASIC, le mot PRESERVE garde les valeurs :\n'
              '\n'
              'REDIM t(3)\n'
              't(1) = 50\n'
              'REDIM PRESERVE t(10)\n'
              'PRINT t(1)\n'
              '\n'
              'Cette fois, le programme affiche 50. QBasic ne connaît pas PRESERVE.',
        ),
        LessonSection(
          title: 'Connaître la taille : UBOUND',
          content:
              'La fonction UBOUND donne le plus grand indice d\'un tableau. La boucle s\'adapte alors toute seule :\n'
              '\n'
              'REDIM t(5)\n'
              'FOR i = 1 TO UBOUND(t)\n'
              '    t(i) = i * i\n'
              'NEXT i\n'
              'PRINT "Dernier carré :"; t(UBOUND(t))\n'
              '\n'
              'Si vous changez la taille du tableau, vous n\'avez rien d\'autre à modifier.',
        ),
        LessonSection(
          title: 'Échanger deux valeurs : SWAP',
          content:
              'Pour échanger a et b sans SWAP, il faut une troisième variable :\n'
              '\n'
              'a = 10\n'
              'b = 20\n'
              'temp = a\n'
              'a = b\n'
              'b = temp\n'
              '\n'
              'L\'instruction SWAP fait la même chose en une ligne :\n'
              '\n'
              'a = 10\n'
              'b = 20\n'
              'SWAP a, b\n'
              'PRINT a; b\n'
              '\n'
              'Ce programme affiche 20 puis 10. Les deux variables doivent être du même type.',
        ),
        LessonSection(
          title: 'Exemple : trier avec SWAP',
          content:
              'Le tri à bulles compare chaque valeur à la suivante et les échange si elles sont dans le mauvais ordre :\n'
              '\n'
              'INPUT "Combien de nombres ? ", n\n'
              'REDIM t(n)\n'
              'FOR i = 1 TO n\n'
              '    INPUT "Nombre : ", t(i)\n'
              'NEXT i\n'
              '\n'
              'FOR i = 1 TO n - 1\n'
              '    FOR j = 1 TO n - i\n'
              '        IF t(j) > t(j + 1) THEN SWAP t(j), t(j + 1)\n'
              '    NEXT j\n'
              'NEXT i\n'
              '\n'
              'FOR i = 1 TO n\n'
              '    PRINT t(i);\n'
              'NEXT i\n'
              'PRINT\n'
              '\n'
              'On peut échanger deux cases d\'un tableau comme deux variables ordinaires.',
        ),
        LessonSection(
          title: 'Erreurs courantes',
          content:
              '1. Croire que REDIM garde les valeurs :\n'
              '   Sans PRESERVE, tout revient à zéro.\n'
              '\n'
              '2. Utiliser REDIM sur un tableau déclaré avec DIM et une taille fixe :\n'
              '   BASIC refuse. Créez le tableau directement avec REDIM.\n'
              '\n'
              '3. Échanger un texte et un nombre avec SWAP :\n'
              '   BASIC signale une erreur de type.\n'
              '\n'
              '4. Comparer avec la case suivante au dernier tour :\n'
              '   La boucle doit s\'arrêter une case avant la fin, sinon on sort du tableau.',
          exercise:
              'Créez un programme qui :\n'
              '1. Demande un nombre d\'élèves, puis leurs noms, et les affiche en ordre inverse.\n'
              '2. Trie des prénoms par ordre alphabétique.\n'
              '3. Mélange un tableau de 10 nombres en échangeant des cases au hasard.',
        ),
      ],
    ),
  ];
}
