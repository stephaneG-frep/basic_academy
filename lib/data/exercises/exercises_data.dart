import '../../models/exercise.dart';

class ExercisesData {
  static final List<Exercise> all = getAllExercises();
  static List<Exercise> getByLevel(int level) => getExercisesByLevel(level);
}

List<Exercise> getAllExercises() {
  return [
    // ===== NIVEAU 1 - Introduction =====
    Exercise(
      id: 'ex_1_1',
      title: 'Que fait PRINT ?',
      type: 'qcm',
      difficulty: 'facile',
      level: 1,
      question: 'Quelle est la fonction de la commande PRINT en BASIC ?',
      options: [
        'Lire une entrée utilisateur',
        'Afficher du texte à l\'écran',
        'Supprimer un fichier',
        'Arrêter le programme',
      ],
      correctIndex: 1,
      explanation:
          'La commande PRINT permet d\'afficher du texte ou des valeurs à l\'écran. C\'est l\'une des premières commandes à apprendre.',
    ),
    Exercise(
      id: 'ex_1_2',
      title: 'Programme Hello World',
      type: 'complete_code',
      difficulty: 'facile',
      level: 1,
      question: 'Complétez le programme pour afficher "Bonjour le monde !"',
      codeSnippet: '_____ "Bonjour le monde !"',
      options: ['PRINT', 'INPUT', 'GOTO', 'END'],
      correctIndex: 0,
      explanation:
          'PRINT est la commande utilisée pour afficher du texte. Sans elle, le programme ne produit aucune sortie visible.',
      hint: 'C\'est la commande la plus basique pour afficher quelque chose.',
    ),
    Exercise(
      id: 'ex_1_3',
      title: 'Variable simple',
      type: 'qcm',
      difficulty: 'facile',
      level: 1,
      question:
          'Que contiendra la variable X après exécution de : LET X = 5 + 3 ?',
      options: ['5', '3', '8', 'Erreur'],
      correctIndex: 2,
      explanation:
          'L\'instruction LET X = 5 + 3 calcule la somme 5 + 3 et stocke le résultat 8 dans la variable X.',
    ),
    Exercise(
      id: 'ex_1_4',
      title: 'Vrai ou Faux : PRINT',
      type: 'true_false',
      difficulty: 'facile',
      level: 1,
      question: 'En BASIC, PRINT "A" et PRINT "a" produisent le même résultat.',
      options: ['Vrai', 'Faux'],
      correctIndex: 1,
      explanation:
          'Les majuscules et minuscules sont différentes. "A" n\'est pas la même chose que "a". BASIC est sensible à la casse pour les chaînes de caractères.',
    ),
    Exercise(
      id: 'ex_1_5',
      title: 'Ordre des instructions',
      type: 'order_lines',
      difficulty: 'facile',
      level: 1,
      question: 'Dans quel ordre faut-il exécuter ces lignes pour afficher "Salut" puis "Au revoir" ?',
      codeSnippet: 'A :  END\nB :  PRINT "Salut"\nC :  PRINT "Au revoir"',
      options: [
        'B, puis C, puis A',
        'A, puis B, puis C',
        'C, puis B, puis A',
        'B, puis A, puis C',
      ],
      correctIndex: 0,
      explanation:
          'Les lignes s\'exécutent l\'une après l\'autre. On commence par afficher "Salut", puis "Au revoir", et on termine par END.',
    ),

    // ===== NIVEAU 2 - Variables et calculs =====
    Exercise(
      id: 'ex_2_1',
      title: 'Type de variable',
      type: 'qcm',
      difficulty: 'facile',
      level: 2,
      question: 'En BASIC, quelle est la différence principale entre une variable numérique et une variable chaîne ?',
      options: [
        'Il n\'y a aucune différence',
        'Les variables chaînes se terminent par \$',
        'Les variables chaînes sont en majuscules',
        'Les variables numériques sont interdites',
      ],
      correctIndex: 1,
      explanation:
          'En BASIC, les variables chaînes de caractères sont généralement suffixées avec \$ (ex: NOM\$, PRENOM\$). Les variables numériques n\'ont pas de suffixe.',
    ),
    Exercise(
      id: 'ex_2_2',
      title: 'Calcul arithmétique',
      type: 'complete_code',
      difficulty: 'facile',
      level: 2,
      question: 'Complétez pour calculer l\'aire d\'un rectangle de longueur 10 et hauteur 5 :',
      codeSnippet: 'LET A = _____\nPRINT A',
      options: ['10 + 5', '10 * 5', '10 / 5', '10 - 5'],
      correctIndex: 1,
      explanation:
          'L\'aire d\'un rectangle se calcule avec longueur × hauteur. Ici : 10 * 5 = 50.',
      hint: 'L\'aire = longueur multipliée par la hauteur.',
    ),
    Exercise(
      id: 'ex_2_3',
      title: 'Vrai ou Faux : Priorité',
      type: 'true_false',
      difficulty: 'moyen',
      level: 2,
      question: 'Dans l\'expression 2 + 3 * 4, BASIC calcule d\'abord 2 + 3.',
      options: ['Vrai', 'Faux'],
      correctIndex: 1,
      explanation:
          'BASIC suit les règles de priorité mathématique : la multiplication est effectuée avant l\'addition. Donc 3 * 4 = 12, puis 2 + 12 = 14.',
    ),
    Exercise(
      id: 'ex_2_4',
      title: 'Trouver l\'erreur',
      type: 'find_error',
      difficulty: 'moyen',
      level: 2,
      question: 'Ce programme contient une erreur. Laquelle ?',
      codeSnippet: '10 LET X\$ = "Bonjour"\n20 PRINT X\$ + 5\n30 END',
      options: [
        'Il manque END',
        'On ne peut pas additionner une chaîne et un nombre',
        'PRINT ne peut pas afficher de variables',
        'Il manque un numéro de ligne',
      ],
      correctIndex: 1,
      explanation:
          'On ne peut pas additionner directement une chaîne de caractères ("Bonjour") avec un nombre (5). Il faut d\'abord convertir ou concaténer correctement.',
      correction: '10 LET X\$ = "Bonjour"\n20 PRINT X\$\n30 END',
    ),
    Exercise(
      id: 'ex_2_5',
      title: 'Prédire le résultat',
      type: 'predict',
      difficulty: 'moyen',
      level: 2,
      question: 'Que sera affiché par ce programme ?',
      codeSnippet: '10 LET A = 10\n20 LET B = 3\n30 LET C = A / B\n40 PRINT C\n50 END',
      options: ['3', '3.33', '3.333333', '3,33'],
      correctIndex: 2,
      explanation:
          'La division 10 / 3 donne 3.333333 : en simple précision, BASIC affiche environ 7 chiffres, avec un point et non une virgule.',
    ),

    // ===== NIVEAU 3 - Structures conditionnelles =====
    Exercise(
      id: 'ex_3_1',
      title: 'Condition IF THEN',
      type: 'qcm',
      difficulty: 'moyen',
      level: 3,
      question: 'Dans une condition IF...THEN, que se passe-t-il si la condition est vraie ?',
      options: [
        'Le programme s\'arrête',
        'L\'instruction après THEN est exécutée',
        'L\'instruction avant IF est exécutée',
        'Le programme saute à la ligne suivante',
      ],
      correctIndex: 1,
      explanation:
          'Si la condition est vraie, l\'instruction située après THEN est exécutée. Sinon, le programme continue normalement après la ligne IF.',
    ),
    Exercise(
      id: 'ex_3_2',
      title: 'Test de pair ou impair',
      type: 'complete_code',
      difficulty: 'moyen',
      level: 3,
      question: 'Complétez pour tester si un nombre est pair :',
      codeSnippet: '10 LET N = 7\n20 IF N _____ 2 = 0 THEN PRINT "Pair"\n30 END',
      options: ['+', '/', '*', 'MOD'],
      correctIndex: 3,
      explanation:
          'L\'opérateur MOD (modulo) donne le reste de la division. On utilise N MOD 2 pour tester la parité. Si le reste est 0, le nombre est pair.',
      hint: 'Quel opérateur donne le reste de la division entière ?',
      correction: '20 IF N MOD 2 = 0 THEN PRINT "Pair"',
    ),
    Exercise(
      id: 'ex_3_3',
      title: 'IF THEN ELSE',
      type: 'predict',
      difficulty: 'moyen',
      level: 3,
      question: 'Que sera affiché si X vaut 15 ?',
      codeSnippet: '10 LET X = 15\n20 IF X > 10 THEN PRINT "Grand"\n30 IF X < 10 THEN PRINT "Petit"\n40 END',
      options: [
        '"Grand" et "Petit"',
        '"Grand"',
        '"Petit"',
        'Rien',
      ],
      correctIndex: 1,
      explanation:
        'X = 15 est bien supérieur à 10, donc "Grand" est affiché. X n\'est pas inférieur à 10, donc "Petit" n\'est pas affiché.',
    ),
    Exercise(
      id: 'ex_3_4',
      title: 'Comparaison',
      type: 'true_false',
      difficulty: 'moyen',
      level: 3,
      question: 'L\'expression "A" > "B" est vraie en BASIC.',
      options: ['Vrai', 'Faux'],
      correctIndex: 1,
      explanation:
          'En BASIC, les comparaisons de chaînes se font alphabétiquement. "A" vient avant "B", donc "A" > "B" est faux.',
    ),
    Exercise(
      id: 'ex_3_5',
      title: 'Trouver l\'erreur : condition',
      type: 'find_error',
      difficulty: 'moyen',
      level: 3,
      question: 'Ce programme ne fonctionne pas correctement. Pourquoi ?',
      codeSnippet: '10 LET AGE = 20\n20 IF AGE = "20" THEN PRINT "Majeur"\n30 END',
      options: [
        'PRINT ne marche pas',
        'AGE est un nombre mais on compare avec une chaîne',
        'Il manque END',
        'La syntaxe IF THEN est incorrecte',
      ],
      correctIndex: 1,
      explanation:
          'AGE contient un nombre (20) mais on le compare avec une chaîne de caractères ("20"). En BASIC, comparer deux types différents provoque l\'erreur « Type mismatch ».',
      correction: '20 IF AGE = 20 THEN PRINT "Majeur"',
    ),

    // ===== NIVEAU 4 - Boucles =====
    Exercise(
      id: 'ex_4_1',
      title: 'Boucle FOR...NEXT',
      type: 'qcm',
      difficulty: 'moyen',
      level: 4,
      question: 'Combien de fois la boucle suivante s\'exécute-t-elle ?\n10 FOR I = 1 TO 5\n20 PRINT I\n30 NEXT I',
      options: ['4 fois', '5 fois', '6 fois', 'Infiniment'],
      correctIndex: 1,
      explanation:
          'La boucle FOR I = 1 TO 5 s\'exécute pour I = 1, 2, 3, 4, 5. C\'est donc 5 exécutions au total.',
    ),
    Exercise(
      id: 'ex_4_2',
      title: 'Compléter une boucle',
      type: 'complete_code',
      difficulty: 'moyen',
      level: 4,
      question: 'Complétez pour afficher les nombres de 1 à 10 :',
      codeSnippet: '_____ I = 1 TO 10\nPRINT I\n_____ I\nEND',
      options: [
        'FOR...NEXT',
        'WHILE...WEND',
        'DO...LOOP',
        'REPEAT...UNTIL',
      ],
      correctIndex: 0,
      explanation:
          'La boucle FOR...NEXT est la plus adaptée pour parcourir une séquence de nombres connue à l\'avance.',
    ),
    Exercise(
      id: 'ex_4_3',
      title: 'Boucle WHILE',
      type: 'predict',
      difficulty: 'moyen',
      level: 4,
      question: 'Combien de fois "Bonjour" sera-t-il affiché ?',
      codeSnippet: '10 LET N = 0\n20 WHILE N < 3\n30 PRINT "Bonjour"\n40 LET N = N + 1\n50 WEND\n60 END',
      options: ['2 fois', '3 fois', '4 fois', 'Infiniment'],
      correctIndex: 1,
      explanation:
          'N commence à 0. La boucle s\'exécute pour N=0, N=1, N=2 (3 fois). Quand N=3, la condition N < 3 est fausse et la boucle s\'arrête.',
    ),
    Exercise(
      id: 'ex_4_4',
      title: 'Boucle infinie',
      type: 'true_false',
      difficulty: 'moyen',
      level: 4,
      question: 'Ce programme crée une boucle infinie :\n10 WHILE 1 = 1\n20 PRINT "Boucle"\n30 WEND',
      options: ['Vrai', 'Faux'],
      correctIndex: 0,
      explanation:
          'La condition 1 = 1 est toujours vraie. Sans modification de la variable de contrôle, la boucle ne s\'arrête jamais.',
    ),
    Exercise(
      id: 'ex_4_5',
      title: 'Trouver l\'erreur : boucle',
      type: 'find_error',
      difficulty: 'moyen',
      level: 4,
      question: 'Ce programme ne fonctionne pas. Pourquoi ?',
      codeSnippet: '10 FOR I = 1 TO 5\n20 PRINT I\n30 END',
      options: [
        'PRINT ne fonctionne pas',
        'Il manque le NEXT I',
        'FOR est mal orthographié',
        'La boucle est infinie',
      ],
      correctIndex: 1,
      explanation:
          'Chaque boucle FOR doit être fermée par un NEXT correspondant. Sans NEXT, BASIC signale l\'erreur « FOR without NEXT ».',
    ),

    // ===== NIVEAU 5 - Tableaux =====
    Exercise(
      id: 'ex_5_1',
      title: 'Déclarer un tableau',
      type: 'qcm',
      difficulty: 'moyen',
      level: 5,
      question: 'Comment déclarer un tableau de 10 éléments en BASIC ?',
      options: [
        'DIM T(10)',
        'ARRAY T[10]',
        'T = NEW[10]',
        'CREATE T(10)',
      ],
      correctIndex: 0,
      explanation:
          'L\'instruction DIM permet de déclarer un tableau. DIM T(10) crée un tableau T avec 10 éléments (indices 0 à 9 ou 1 à 10 selon le dialecte).',
    ),
    Exercise(
      id: 'ex_5_2',
      title: 'Accès aux éléments',
      type: 'predict',
      difficulty: 'moyen',
      level: 5,
      question: 'Que sera affiché ?',
      codeSnippet: '10 DIM T(3)\n20 FOR I = 1 TO 3\n30 LET T(I) = I * 10\n40 NEXT I\n50 PRINT T(2)\n60 END',
      options: ['10', '20', '30', 'Erreur'],
      correctIndex: 1,
      explanation:
          'T(1) = 10, T(2) = 20, T(3) = 30. PRINT T(2) affiche donc 20.',
    ),
    Exercise(
      id: 'ex_5_3',
      title: 'Parcourir un tableau',
      type: 'complete_code',
      difficulty: 'moyen',
      level: 5,
      question: 'Complétez pour afficher tous les éléments du tableau N :',
      codeSnippet: '10 DIM N(5)\n20 FOR I = 1 TO 5\n30 LET N(I) = I * 2\n40 NEXT I\n50 FOR I = 1 TO _____\n60 PRINT N(I)\n70 NEXT I\n80 END',
      options: ['3', '4', '5', '6'],
      correctIndex: 2,
      explanation:
          'Le tableau a été rempli avec 5 éléments, donc la boucle d\'affichage doit parcourir de 1 à 5.',
    ),
    Exercise(
      id: 'ex_5_4',
      title: 'Index de tableau',
      type: 'true_false',
      difficulty: 'moyen',
      level: 5,
      question: 'En BASIC avec DIM T(5), T(0) est un accès valide.',
      options: ['Vrai', 'Faux'],
      correctIndex: 0,
      explanation:
          'En BASIC, les tableaux déclarés avec DIM T(5) ont généralement des indices de 0 à 5 (6 éléments au total). T(0) est donc valide.',
    ),
    Exercise(
      id: 'ex_5_5',
      title: 'Erreur de débordement',
      type: 'find_error',
      difficulty: 'moyen',
      level: 5,
      question: 'Ce programme provoque une erreur. Pourquoi ?',
      codeSnippet: '10 DIM T(3)\n20 FOR I = 1 TO 4\n30 LET T(I) = I\n40 NEXT I\n50 END',
      options: [
        'FOR est incorrect',
        'On essaie d\'accéder à T(4) alors que le tableau a 3 éléments',
        'PRINT manquant',
        'Il n\'y a pas d\'erreur',
      ],
      correctIndex: 1,
      explanation:
          'Le tableau T a 3 éléments (indices 0 à 3). La boucle va de 1 à 4, donc T(4) est en dehors des limites du tableau.',
      correction: '20 FOR I = 1 TO 3',
    ),

    // ===== NIVEAU 6 - Fonctions =====
    Exercise(
      id: 'ex_6_1',
      title: 'Fonction INT',
      type: 'qcm',
      difficulty: 'moyen',
      level: 6,
      question: 'Que retourne la fonction INT(7.8) ?',
      options: ['7', '8', '7.8', 'Erreur'],
      correctIndex: 0,
      explanation:
          'La fonction INT retourne la partie entière d\'un nombre. INT(7.8) tronque la partie décimale et retourne 7.',
    ),
    Exercise(
      id: 'ex_6_2',
      title: 'Fonction RND',
      type: 'qcm',
      difficulty: 'moyen',
      level: 6,
      question: 'Que fait la fonction RND(1) en BASIC ?',
      options: [
        'Retourne toujours 1',
        'Retourne un nombre aléatoire entre 0 et 1',
        'Retourne un nombre aléatoire entier',
        'Réinitialise le générateur',
      ],
      correctIndex: 1,
      explanation:
          'RND(1) retourne un nombre aléatoire compris entre 0 (inclus) et 1 (exclus). C\'est utile pour générer de l\'aléatoire.',
    ),
    Exercise(
      id: 'ex_6_3',
      title: 'Fonction SQR',
      type: 'complete_code',
      difficulty: 'moyen',
      level: 6,
      question: 'Complétez pour calculer la racine carrée de 25 :',
      codeSnippet: 'PRINT _____(25)',
      options: ['SQR', 'SQRT', 'ROOT', 'RACINE'],
      correctIndex: 0,
      explanation:
          'En BASIC, la fonction SQR calcule la racine carrée d\'un nombre. SQR(25) retourne 5.',
    ),
    Exercise(
      id: 'ex_6_4',
      title: 'Fonction ABS',
      type: 'predict',
      difficulty: 'moyen',
      level: 6,
      question: 'Que sera affiché ?',
      codeSnippet: '10 LET X = -7\n20 PRINT ABS(X)\n30 END',
      options: ['-7', '7', '0', 'Erreur'],
      correctIndex: 1,
      explanation:
          'La fonction ABS retourne la valeur absolue d\'un nombre. ABS(-7) = 7. Elle supprime le signe négatif.',
    ),
    Exercise(
      id: 'ex_6_5',
      title: 'Utiliser LEN',
      type: 'complete_code',
      difficulty: 'moyen',
      level: 6,
      question: 'Complétez pour afficher la longueur du mot "Bonjour" :',
      codeSnippet: 'PRINT _____("Bonjour")',
      options: ['LEN', 'LENGTH', 'SIZE', 'LONG'],
      correctIndex: 0,
      explanation:
          'La fonction LEN retourne le nombre de caractères d\'une chaîne. LEN("Bonjour") retourne 7.',
    ),

    // ===== NIVEAU 7 - Chaînes =====
    Exercise(
      id: 'ex_7_1',
      title: 'Concaténation',
      type: 'qcm',
      difficulty: 'moyen',
      level: 7,
      question: 'Que retourne "Bonjour" + " " + "le monde" ?',
      options: [
        '"Bonjourle monde"',
        '"Bonjour le monde"',
        '"Bonjour+le monde"',
        'Erreur',
      ],
      correctIndex: 1,
      explanation:
          'L\'opérateur + concatène les chaînes de caractères. "Bonjour" + " " + "le monde" forme "Bonjour le monde".',
    ),
    Exercise(
      id: 'ex_7_2',
      title: 'LEFT\$ et RIGHT\$',
      type: 'predict',
      difficulty: 'moyen',
      level: 7,
      question: 'Que retourne LEFT\$("Bonjour", 3) ?',
      options: ['"Bon"', '"Bonj"', '"our"', '"Bonjour"'],
      correctIndex: 0,
      explanation:
          'LEFT\$ retourne les N premiers caractères d\'une chaîne. LEFT\$("Bonjour", 3) retourne les 3 premiers caractères : "Bon".',
    ),
    Exercise(
      id: 'ex_7_3',
      title: 'MID\$',
      type: 'complete_code',
      difficulty: 'moyen',
      level: 7,
      question: 'Complétez pour extraire "jour" de "Bonjour" (à partir de la position 4) :',
      codeSnippet: 'PRINT MID\$("Bonjour", 4, _____)',
      options: ['3', '4', '5', '6'],
      correctIndex: 1,
      explanation:
          'MID\$(chaine, position, longueur) extrait une sous-chaîne. À partir de la position 4 ("j"), on veut 4 caractères : "jour".',
    ),
    Exercise(
      id: 'ex_7_4',
      title: 'Conversion de chaîne',
      type: 'qcm',
      difficulty: 'moyen',
      level: 7,
      question: 'Que retourne VAL("123") ?',
      options: [
        'Le nombre 123',
        'La chaîne "123"',
        'Erreur',
        'Le caractère "1"',
      ],
      correctIndex: 0,
      explanation:
          'VAL convertit une chaîne de caractères en nombre. VAL("123") retourne le nombre 123, utilisable dans des calculs.',
    ),
    Exercise(
      id: 'ex_7_5',
      title: 'STR\$',
      type: 'predict',
      difficulty: 'moyen',
      level: 7,
      question: 'Que retourne STR\$(456) ?',
      options: [
        'Le nombre 456',
        'La chaîne " 456", avec un espace devant',
        '"4+5+6"',
        'Erreur',
      ],
      correctIndex: 1,
      explanation:
          'STR\$ convertit un nombre en chaîne de caractères. STR\$(456) retourne " 456" : l\'espace est la place réservée au signe. Utilisez LTRIM\$ pour l\'enlever.',
    ),

    // ===== NIVEAU 8 - Fichiers =====
    Exercise(
      id: 'ex_8_1',
      title: 'Ouvrir un fichier',
      type: 'qcm',
      difficulty: 'difficile',
      level: 8,
      question: 'Comment ouvrir un fichier nommé "donnees.txt" en écriture ?',
      options: [
        'OPEN "donnees.txt" FOR OUTPUT AS #1',
        'FILE OPEN "donnees.txt"',
        'WRITE "donnees.txt"',
        'CREATE "donnees.txt"',
      ],
      correctIndex: 0,
      explanation:
          'En BASIC, on utilise l\'instruction OPEN avec le mot-clé FOR OUTPUT pour ouvrir un fichier en mode écriture, et AS #1 pour lui donner un numéro.',
    ),
    Exercise(
      id: 'ex_8_2',
      title: 'Écrire dans un fichier',
      type: 'complete_code',
      difficulty: 'difficile',
      level: 8,
      question: 'Complétez pour écrire "Hello" dans le fichier déjà ouvert #1 :',
      codeSnippet: 'PRINT _____1, "Hello"',
      options: ['#', 'FILE', 'TO', 'HANDLE'],
      correctIndex: 0,
      explanation:
          'PRINT #numéro_fichier, contenu écrit le contenu dans le fichier correspondant. Le # indique qu\'on écrit dans un fichier.',
    ),
    Exercise(
      id: 'ex_8_3',
      title: 'Fermer un fichier',
      type: 'true_false',
      difficulty: 'difficile',
      level: 8,
      question: 'Il est important de fermer un fichier après l\'avoir utilisé.',
      options: ['Vrai', 'Faux'],
      correctIndex: 0,
      explanation:
          'Fermer un fichier avec CLOSE libère les ressources système et s\'assure que toutes les données sont correctement écrites sur le disque.',
    ),
    Exercise(
      id: 'ex_8_4',
      title: 'Lire un fichier',
      type: 'predict',
      difficulty: 'difficile',
      level: 8,
      question: 'Que fait INPUT #1, A\$ ?',
      options: [
        'Écrit la valeur de A\$ dans le fichier 1',
        'Lit une ligne du fichier 1 et la stocke dans A\$',
        'Ouvre le fichier 1',
        'Supprime le fichier 1',
      ],
      correctIndex: 1,
      explanation:
          'INPUT #1, A\$ lit une ligne depuis le fichier numéro 1 et stocke le résultat dans la variable chaîne A\$.',
    ),

    // ===== NIVEAU 9 - Graphisme =====
    Exercise(
      id: 'ex_9_1',
      title: 'Mode graphique',
      type: 'qcm',
      difficulty: 'difficile',
      level: 9,
      question: 'En BASIC, quelle instruction active le mode graphique ?',
      options: [
        'SCREEN',
        'GRAPHIC',
        'DRAW',
        'DISPLAY',
      ],
      correctIndex: 0,
      explanation:
          'L\'instruction SCREEN permet de définir le mode d\'affichage, y compris les modes graphiques avec résolution spécifiée.',
    ),
    Exercise(
      id: 'ex_9_2',
      title: 'Dessiner un point',
      type: 'complete_code',
      difficulty: 'difficile',
      level: 9,
      question: 'Complétez pour dessiner un point aux coordonnées (100, 200) :',
      codeSnippet: 'PSET _____',
      options: ['(100, 200)', '[100, 200]', '{100, 200}', '100, 200'],
      correctIndex: 0,
      explanation:
          'PSET (x, y) allume le pixel aux coordonnées spécifiées. Les parenthèses sont la syntaxe standard.',
    ),
    Exercise(
      id: 'ex_9_3',
      title: 'Couleurs',
      type: 'qcm',
      difficulty: 'difficile',
      level: 9,
      question: 'Quelle instruction change la couleur de dessin en BASIC ?',
      options: [
        'COLOR',
        'INK',
        'PAINT',
        'BRUSH',
      ],
      correctIndex: 0,
      explanation:
          'L\'instruction COLOR définit la couleur courante pour les opérations de dessin suivantes.',
    ),
    Exercise(
      id: 'ex_9_4',
      title: 'Dessiner une ligne',
      type: 'predict',
      difficulty: 'difficile',
      level: 9,
      question: 'Que fait LINE (0,0)-(100,100) ?',
      options: [
        'Dessine un point en (0,0)',
        'Dessine une ligne du coin supérieur gauche à (100,100)',
        'Dessine un rectangle',
        'Remplit tout l\'écran',
      ],
      correctIndex: 1,
      explanation:
          'L\'instruction LINE dessine une ligne droite entre deux points. Ici, de (0,0) à (100,100).',
    ),
    Exercise(
      id: 'ex_9_5',
      title: 'Dessiner un cercle',
      type: 'complete_code',
      difficulty: 'difficile',
      level: 9,
      question: 'Complétez pour dessiner un cercle centré en (300,200) avec un rayon de 50 :',
      codeSnippet: 'CIRCLE _____',
      options: [
        '(300,200), 50',
        '(50), 300, 200',
        '300, 200, 50',
        'CENTER 300, 200 RADIUS 50',
      ],
      correctIndex: 0,
      explanation:
          'CIRCLE (centre_x, centre_y), rayon dessine un cercle. Les coordonnées du centre viennent en premier, puis le rayon.',
    ),

    // ===== NIVEAU 10 - Avancé =====
    Exercise(
      id: 'ex_10_1',
      title: 'Sous-programme',
      type: 'qcm',
      difficulty: 'difficile',
      level: 10,
      question: 'Comment appelle-t-on une fonction définie avec DEF FN ?',
      options: [
        'On l\'appelle directement par son nom',
        'CALL FN nom_fonction',
        'EXEC nom_fonction',
        'RUN nom_fonction',
      ],
      correctIndex: 0,
      explanation:
          'Une fonction définie avec DEF FN est appelée simplement en utilisant son nom avec les parenthèses si elle a des paramètres.',
    ),
    Exercise(
      id: 'ex_10_2',
      title: 'GOSUB et RETURN',
      type: 'predict',
      difficulty: 'difficile',
      level: 10,
      question: 'Que fait GOSUB dans un programme BASIC ?',
      options: [
        'Termine le programme',
        'Sauter à un sous-programme puis revenir',
        'Déclarer une variable globale',
        'Ouvrir un sous-programme en parallèle',
      ],
      correctIndex: 1,
      explanation:
          'GOSUB effectue un saut vers une sous-routine (ligne spécifiée). Après RETURN, l\'exécution reprend à la ligne suivante du GOSUB.',
    ),
    Exercise(
      id: 'ex_10_3',
      title: 'Récursivité',
      type: 'predict',
      difficulty: 'difficile',
      level: 10,
      question: 'Qu\'affiche ce programme ?',
      codeSnippet:
          'FUNCTION Fib(N)\n    IF N <= 1 THEN\n        Fib = N\n    ELSE\n        Fib = Fib(N - 1) + Fib(N - 2)\n    END IF\nEND FUNCTION\n\nPRINT Fib(5)',
      options: [
        '5', '8', '13', 'Erreur',
      ],
      correctIndex: 0,
      explanation:
          'C\'est la suite de Fibonacci : Fib(5) = Fib(4) + Fib(3) = 3 + 2 = 5. La récursion calcule chaque terme.',
    ),
    Exercise(
      id: 'ex_10_4',
      title: 'Programmation modulaire',
      type: 'qcm',
      difficulty: 'difficile',
      level: 10,
      question: 'Quel est l\'avantage principal des sous-programmes en BASIC ?',
      options: [
        'Le programme est plus rapide',
        'Le code est réutilisable et mieux organisé',
        'Moins de mémoire utilisée',
        'Pas besoin de numéros de ligne',
      ],
      correctIndex: 1,
      explanation:
          'Les sous-programmes permettent de structurer le code, de le rendre réutilisable et de faciliter la maintenance.',
    ),
    Exercise(
      id: 'ex_10_5',
      title: 'Optimisation',
      type: 'find_error',
      difficulty: 'difficile',
      level: 10,
      question: 'Ce code est inefficace. Pourquoi ?',
      codeSnippet: '10 FOR I = 1 TO 1000\n20 LET T = 0\n30 FOR J = 1 TO 1000\n40 LET T = T + 1\n50 NEXT J\n60 PRINT T\n70 NEXT I',
      options: [
        'PRINT est lent',
        'La boucle interne refait 1000 fois le même calcul : T vaut toujours 1000',
        'Les boucles sont correctes',
        'Il manque des variables',
      ],
      correctIndex: 1,
      explanation:
          'La boucle interne calcule toujours T = 1000. Il suffit de calculer T une seule fois, avant la boucle I.',
    ),
  ];
}

List<Exercise> getExercisesByLevel(int level) {
  return getAllExercises().where((e) => e.level == level).toList();
}

List<Exercise> getExercisesByType(String type) {
  return getAllExercises().where((e) => e.type == type).toList();
}
