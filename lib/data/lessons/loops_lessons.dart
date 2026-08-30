import '../../models/lesson.dart';

List<Lesson> getLoopsLessons() {
  return [
    Lesson(
      id: 'loop_01',
      title: "La boucle FOR / NEXT",
      subtitle: "Répétez une action un nombre précis de fois",
      level: 3,
      order: 1,
      category: "Boucles",
      tags: const ['FOR', 'NEXT', 'boucle', 'répétition'],
      sections: [
        LessonSection(
          title: "Pourquoi les boucles sont indispensables",
          content:
              "Imaginez devoir écrire PRINT \"Bonjour\" 100 fois. Sans boucle, il faudrait "
              "écrire 100 lignes identiques. Avec une boucle, une seule ligne suffit.\n\n"
              "Les boucles permettent de répéter des instructions un nombre déterminé de fois "
              "ou jusqu'à ce qu'une condition soit remplie. C'est l'un des concepts les plus "
              "puissants de la programmation.\n\n"
              "Dans la vie quotidienne :\n"
              "- Répéter un exercice 10 fois (boucle FOR).\n"
              "- Continuer à faire quelque chose jusqu'à ce qu'il pleuve (boucle WHILE).\n"
              "- Tourner autour d'un poteau jusqu'à ce qu'on soit fatigué (boucle DO/LOOP).",
        ),
        LessonSection(
          title: "Syntaxe de FOR NEXT",
          content:
              "La boucle FOR est la plus simple. Elle répète un bloc d'instructions "
              "un nombre fixe de fois.\n\n"
              "Syntaxe :\n"
              "FOR compteur = debut TO fin\n"
              "    instructions\n"
              "NEXT compteur\n\n"
              "Exemple :\n"
              "FOR i = 1 TO 5\n"
              '    PRINT "Bonjour "; i\n'
              "NEXT i\n\n"
              "Résultat :\n"
              "Bonjour 1\n"
              "Bonjour 2\n"
              "Bonjour 3\n"
              "Bonjour 4\n"
              "Bonjour 5\n\n"
              "Le compteur commence à 1, augmente de 1 à chaque tour, et la boucle "
              "s'arrête quand le compteur dépasse 5.",
        ),
        LessonSection(
          title: "FOR avec pas (STEP)",
          content:
              "Parfois, on ne veut pas augmenter de 1. STEP permet de changer le pas :\n\n"
              "FOR i = 1 TO 10 STEP 2\n"
              "    PRINT i\n"
              "NEXT i\n"
              "→ Affiche : 1, 3, 5, 7, 9\n\n"
              "FOR i = 10 TO 1 STEP -1\n"
              "    PRINT i\n"
              "NEXT i\n"
              "→ Affiche : 10, 9, 8, 7, 6, 5, 4, 3, 2, 1 (compte à rebours)\n\n"
              "FOR i = 0 TO 1 STEP 0.1\n"
              "    PRINT i\n"
              "NEXT i\n"
              "→ Affiche : 0, 0.1, 0.2, ... 0.9, 1.0\n\n"
              "STEP est optionnel. Sans lui, le pas est 1 par défaut.",
        ),
        LessonSection(
          title: "Exemple : table de multiplication",
          content:
              'PRINT "=== TABLE DE MULTIPLICATION ==="\n'
              'INPUT "Pour quel nombre ? "; n\n'
              'PRINT ""\n'
              'FOR i = 1 TO 12\n'
              '    PRINT n; " x "; i; " = "; n * i\n'
              "NEXT i\n\n"
              "Ce programme affiche la table de multiplication de n de 1 à 12. "
              "Grâce à la boucle, on n'a pas besoin de 12 lignes PRINT séparées.\n\n"
              "Variante : toutes les tables de 1 à 10 :\n"
              "FOR n = 1 TO 10\n"
              '    PRINT "--- Table de "; n; " ---"\n'
              "    FOR i = 1 TO 10\n"
              '        PRINT n; " x "; i; " = "; n * i\n'
              "    NEXT i\n"
              '    PRINT ""\n'
              "NEXT n\n\n"
              "C'est une boucle FOR dans une boucle FOR : une boucle imbriquée !",
        ),
        LessonSection(
          title: "Erreurs courantes avec FOR NEXT",
          content:
              "1. Oublier NEXT :\n"
              "   Chaque FOR doit avoir un NEXT correspondant. Sans NEXT, la boucle ne fonctionne pas.\n\n"
              "2. Modifier le compteur à l'intérieur de la boucle :\n"
              "   FOR i = 1 TO 10\n"
              "       i = i + 5  ← DANGEREUX ! Comportement imprévisible.\n"
              "   NEXT i\n"
              "   Ne modifiez jamais le compteur d'une boucle FOR à l'intérieur de la boucle.\n\n"
              "3. Boucle infinie par oubli de NEXT.\n\n"
              "4. Confondre le compteur et la limite :\n"
              "   FOR i = 1 TO 10 → 10 itérations.\n"
              "   FOR i = 0 TO 9 → Aussi 10 itérations (de 0 à 9 = 10 valeurs).\n\n"
              "5. Utiliser FOR quand WHILE serait mieux adapté (quand le nombre de répétitions n'est pas connu à l'avance).",
          exercise:
              "Créez un programme qui :\n"
              "1. Affiche les nombres de 1 à 20.\n"
              "2. Affiche les nombres pairs de 2 à 50.\n"
              "3. Calcule la somme des nombres de 1 à 100.\n"
              "4. Affiche la table de multiplication de 1 à 10 (toutes les tables).",
        ),
      ],
    ),
    Lesson(
      id: 'loop_02',
      title: "La boucle WHILE",
      subtitle: "Répétez tant qu'une condition est vraie",
      level: 3,
      order: 2,
      category: "Boucles",
      tags: const ['WHILE', 'boucle', 'condition', 'répétition'],
      sections: [
        LessonSection(
          title: "WHEN : répéter sans connaître le nombre de fois",
          content:
              "La boucle WHILE est différente de FOR : elle répète des instructions TANT QU'UNE "
              "CONDITION EST VRAIE. On ne sait pas à l'avance combien de fois elle s'exécutera.\n\n"
              "Syntaxe :\n"
              "WHILE condition\n"
              "    instructions\n"
              "WEND\n\n"
              "Exemple :\n"
              'PRINT "Comptez jusqu\'à 10 !"\n'
              "compteur = 1\n"
              "WHILE compteur <= 10\n"
              '    PRINT compteur\n'
              "    compteur = compteur + 1\n"
              "WEND\n"
              'PRINT "Bravo !"\n\n'
              "La boucle continue tant que compteur est ≤ 10. Dès qu'il dépasse 10, "
              "la boucle s'arrête.",
        ),
        LessonSection(
          title: "WHILE vs FOR : quand utiliser quoi",
          content:
              "FOR est préférable quand vous savez combien de fois répéter :\n"
              "- Afficher les nombres de 1 à 100.\n"
              "- Faire 10 tours d'un jeu.\n"
              "- Parcourir un tableau de 20 éléments.\n\n"
              "WHILE est préférable quand le nombre de répétitions dépend d'une condition :\n"
              "- Demander un mot de passe jusqu'à ce qu'il soit correct.\n"
              "- Attendre qu'un joueur perde.\n"
              "- Lire des données jusqu'à la fin du fichier.\n\n"
              "Règle simple : si vous savez combien de fois → FOR. "
              "Si ça dépend d'une condition → WHILE.",
        ),
        LessonSection(
          title: "Exemple : devinette infinie",
          content:
              'PRINT "=== JEU DE DEVINETTE ==="\n'
              "RANDOMIZE TIMER\n"
              "secret = INT(RND * 100) + 1\n"
              "essais = 0\n"
              "trouve = 0\n\n"
              "WHILE trouve = 0\n"
              '    INPUT "Proposez un nombre (0 pour abandonner) : "; guess\n'
              "    essais = essais + 1\n\n"
              "    IF guess = 0 THEN\n"
              '        PRINT "Vous avez abandonné. C\'était "; secret\n'
              "        trouve = 1\n"
              "    ELSEIF guess = secret THEN\n"
              '        PRINT "Bravo ! Trouvé en "; essais; " essais !"\n'
              "        trouve = 1\n"
              "    ELSEIF guess < secret THEN\n"
              '        PRINT "C\'est plus !"\n'
              "    ELSE\n"
              '        PRINT "C\'est moins !"\n'
              "    END IF\n"
              "WEND\n\n"
              "La boucle continue jusqu'à ce que l'utilisateur trouve le nombre "
              "ou abandonne (en entrant 0).",
        ),
        LessonSection(
          title: "Attention : boucle infinie !",
          content:
              "Une boucle infinie se produit quand la condition ne devient jamais FAUX. "
              "L'ordinateur tourne en rond indéfiniment.\n\n"
              "Exemple de boucle infinie :\n"
              "x = 1\n"
              "WHILE x > 0\n"
              '    PRINT x\n'
              "    x = x + 1  ' x augmente toujours, ne sera jamais < 0\n"
              "WEND\n\n"
              "Pour arrêter une boucle infinie : Ctrl+C dans la fenêtre de sortie.\n\n"
              "Comment éviter les boucles infinies :\n"
              "1. Vérifiez que la condition peut devenir FAUX.\n"
              "2. Assurez-vous que la variable testée change à chaque tour.\n"
              "3. Testez avec de petites valeurs d'abord.",
        ),
        LessonSection(
          title: "Exemple : calculer une racine par Newton",
          content:
              'PRINT "=== RACINE CARRÉE PAR NEWTON ==="\n'
              'INPUT "Nombre : "; n\n'
              'guess = n / 2.0\n'
              'erreur = 1\n\n'
              "WHILE erreur > 0.0001\n"
              "    newguess = (guess + n / guess) / 2.0\n"
              "    erreur = ABS(newguess - guess)\n"
              "    guess = newguess\n"
              "WEND\n\n"
              'PRINT "Racine carrée approximative : "; guess\n'
              'PRINT "Avec SQR() : "; SQR(n)\n\n'
              "Ce programme utilise WHILE quand on ne sait pas combien d'itérations "
              "il faudra. La précision augmente à chaque tour.",
          commonMistakes:
              "- Oublier de mettre à jour la variable testée dans la boucle.\n"
              "- Écrire WHILE au lieu de WHILE...WEND.\n"
              "- Confondre WHILE (test au début) avec DO...LOOP (test au début ou à la fin).",
          exercise:
              "Créez un programme qui :\n"
              "1. Demande un mot de passe jusqu'à ce qu'il soit correct (max 3 essais).\n"
              "2. Génère des questions de multiplication jusqu'à ce que l'utilisateur se trompe.\n"
              "3. Calcule combien de fois il faut doubler 1 pour dépasser 1000.",
        ),
      ],
    ),
    Lesson(
      id: 'loop_03',
      title: "DO / LOOP et EXIT",
      subtitle: "Boucles flexibles avec contrôle avancé",
      level: 3,
      order: 3,
      category: "Boucles",
      tags: const ['DO', 'LOOP', 'EXIT', 'WHILE', 'UNTIL'],
      sections: [
        LessonSection(
          title: "DO LOOP : la boucle la plus flexible",
          content:
              "DO LOOP est la boucle la plus polyvalente de BASIC. Elle peut tester la condition "
              "au début (DO WHILE) ou à la fin (LOOP WHILE), et utiliser WHILE ou UNTIL.\n\n"
              "Syntaxe 1 : test au début\n"
              "DO WHILE condition\n"
              "    instructions\n"
              "LOOP\n\n"
              "Syntaxe 2 : test à la fin\n"
              "DO\n"
              "    instructions\n"
              "LOOP UNTIL condition\n\n"
              "La différence : avec DO WHILE, si la condition est fausse dès le départ, "
              "le bloc ne s'exécute JAMAIS. Avec LOOP UNTIL, le bloc s'exécute AU MOINS UNE FOIS.",
        ),
        LessonSection(
          title: "WHILE vs UNTIL",
          content:
              "WHILE = tant que la condition est VRAIE.\n"
              "UNTIL = jusqu'à ce que la condition soit VRAIE (tant qu'elle est FAUSSE).\n\n"
              "Exemple avec WHILE :\n"
              "x = 0\n"
              "DO WHILE x < 5\n"
              "    PRINT x\n"
              "    x = x + 1\n"
              "LOOP\n"
              "→ Affiche : 0, 1, 2, 3, 4\n\n"
              "Exemple avec UNTIL :\n"
              "x = 0\n"
              "DO\n"
              "    PRINT x\n"
              "    x = x + 1\n"
              "LOOP UNTIL x >= 5\n"
              "→ Affiche : 0, 1, 2, 3, 4\n\n"
              "Même résultat ! Choisissez la forme la plus naturelle pour votre logique.",
        ),
        LessonSection(
          title: "EXIT DO : sortir précocement d'une boucle",
          content:
              "Parfois, vous voulez quitter une boucle avant sa fin normale. "
              "EXIT DO permet de sortir immédiatement de la boucle DO la plus proche.\n\n"
              "Exemple :\n"
              "DO\n"
              '    INPUT "Entrez un nombre (0 pour arrêter) : "; n\n'
              "    IF n = 0 THEN EXIT DO\n"
              '    PRINT "Vous avez entré : "; n\n'
              "LOOP\n\n"
              "La boucle tourne indéfiniment jusqu'à ce que l'utilisateur entre 0. "
              "À ce moment, EXIT DO sort de la boucle immédiatement.\n\n"
              "On peut aussi utiliser EXIT FOR pour sortir d'une boucle FOR.\n"
              "Il n'existe pas de EXIT WHILE en BASIC standard, mais EXIT DO fonctionne.",
        ),
        LessonSection(
          title: "Exemple : menu interactif",
          content:
              "DO\n"
              '    PRINT "=== MENU ==="\n'
              '    PRINT "1. Calculer une aire"\n'
              '    PRINT "2. Convertir une température"\n'
              '    PRINT "3. Quitter"\n'
              '    INPUT "Choix : "; choix\n\n'
              "    IF choix = 1 THEN\n"
              '        INPUT "Longueur : "; l\n'
              '        INPUT "Largeur : "; L\n'
              '        PRINT "Aire : "; l * L\n'
              "    ELSEIF choix = 2 THEN\n"
              '        INPUT "Celsius : "; c\n'
              '        PRINT c; "°C = "; c * 9 / 5 + 32; "°F"\n'
              "    ELSEIF choix = 3 THEN\n"
              '        PRINT "Au revoir !"\n'
              "        EXIT DO\n"
              "    ELSE\n"
              '        PRINT "Choix invalide"\n'
              "    END IF\n"
              '    PRINT ""\n'
              "LOOP\n\n"
              "Ce menu tourne en boucle jusqu'à ce que l'utilisateur choisisse « Quitter ».",
        ),
        LessonSection(
          title: "Erreurs courantes avec DO LOOP",
          content:
              "1. Boucle infinie si la condition n'est jamais remplie :\n"
              "   DO WHILE 0 = 1\n"
              "       PRINT \"Ne s'exécute jamais\"\n"
              "   LOOP\n\n"
              "2. Oublier LOOP :\n"
              "   Chaque DO doit avoir un LOOP correspondant.\n\n"
              "3. Confondre DO WHILE (test au début) et LOOP UNTIL (test à la fin) :\n"
              "   Le premier peut ne jamais s'exécuter, le second s'exécute au moins une fois.\n\n"
              "4. Utiliser EXIT DO trop souvent :\n"
              "   Si vous utilisez EXIT DO dans la plupart des cas, repensez la logique de la boucle.",
          exercise:
              "Créez un programme qui :\n"
              "1. Affiche un menu qui tourne jusqu'à ce que l'utilisateur choisisse Quitter.\n"
              "2. Demande des nombres jusqu'à ce que l'utilisateur entre -1.\n"
              "3. Affiche un dé jusqu'à obtenir un 6, puis le nombre d'essais.",
        ),
      ],
    ),
    Lesson(
      id: 'loop_04',
      title: "Boucles imbriquées",
      subtitle: "Des boucles dans des boucles pour des tâches complexes",
      level: 3,
      order: 4,
      category: "Boucles",
      tags: const ['imbrication', 'boucles', 'tableau', 'matrice'],
      sections: [
        LessonSection(
          title: "Imbriquer des boucles FOR",
          content:
              "On peut mettre une boucle FOR à l'intérieur d'une autre. La boucle interne "
              "effectue un tour complet pour chaque tour de la boucle externe.\n\n"
              "Exemple : afficher les combinaisons de deux dés :\n"
              "FOR de1 = 1 TO 6\n"
              "    FOR de2 = 1 TO 6\n"
              '        PRINT de1; "+"; de2; "="; de1 + de2\n'
              "    NEXT de2\n"
              "NEXT de1\n\n"
              "Cela affiche 36 combinaisons (6 × 6). La boucle interne (de2) tourne "
              "6 fois pour CHAQUE tour de la boucle externe (de1).",
        ),
        LessonSection(
          title: "Imprimer une échelle",
          content:
              'PRINT "=== ÉCHELLE ==="\n'
              'INPUT "Nombre d\'étages : "; etages\n\n'
              "FOR i = 1 TO etages\n"
              "    ' Afficher les marches\n"
              "    FOR j = 1 TO i\n"
              '        PRINT "   |";\n'
              "    NEXT j\n"
              '    PRINT "_"\n'
              "NEXT i\n\n"
              "Pour chaque étage i, on affiche i marches. La boucle interne "
              "dépend de la valeur de la boucle externe : c'est le cas typique d'imbrication.",
        ),
        LessonSection(
          title: "Exemple : grille de jeu",
          content:
              'PRINT "=== GRILLE 5x5 ==="\n\n'
              "FOR ligne = 1 TO 5\n"
              "    FOR colonne = 1 TO 5\n"
              "        IF ligne = colonne OR ligne + colonne = 6 THEN\n"
              '            PRINT " X ";\n'
              "        ELSE\n"
              '            PRINT " . ";\n'
              "        END IF\n"
              "    NEXT colonne\n"
              "    PRINT\n"
              "NEXT ligne\n\n"
              "Ce programme affiche une grille 5×5 avec des X sur la diagonale "
              "principale et la diagonale secondaire. C'est un excellent exercice de boucles imbriquées.",
        ),
        LessonSection(
          title: "Boucles imbriquées avec WHILE et DO",
          content:
              "On peut mélanger les types de boucles :\n"
              "FOR i = 1 TO 3\n"
              "    j = 1\n"
              "    WHILE j <= i\n"
              '        PRINT "*";\n'
              "        j = j + 1\n"
              "    WEND\n"
              "    PRINT\n"
              "NEXT i\n\n"
              "Résultat :\n"
              "*\n"
              "**\n"
              "***\n\n"
              "C'est un triangle astérisque. La boucle WHILE dépend de la valeur de i.",
        ),
        LessonSection(
          title: "Performance des boucles imbriquées",
          content:
              "Quand on imbrique des boucles, le nombre total d'itérations est le produit "
              "des itérations de chaque boucle :\n\n"
              "2 boucles de 10 → 10 × 10 = 100 itérations.\n"
              "3 boucles de 10 → 10 × 10 × 10 = 1000 itérations.\n"
              "3 boucles de 100 → 1 000 000 itérations.\n\n"
              "Plus on imbrique, plus ça devient lent. Quelques conseils :\n"
              "1. Évitez plus de 3 niveaux d'imbrication.\n"
              "2. Sortez les calculs lourds de la boucle interne si possible.\n"
              "3. Utilisez EXIT DO/EXIT FOR si vous avez trouvé ce que vous cherchiez.\n"
              "4. Si la boucle interne ne dépend pas de l'externe, essayez de les séparer.",
          exercise:
              "Créez un programme qui :\n"
              "1. Affiche une multiplication de 1 à 5 en grille (tableau de multiplication).\n"
              "2. Affiche un triangle de nombres (1, 12, 123, 1234, 12345).\n"
              "3. Cherche les combinaisons gagnantes d'un loto simple (6 numéros sur 49).",
        ),
      ],
    ),
  ];
}
