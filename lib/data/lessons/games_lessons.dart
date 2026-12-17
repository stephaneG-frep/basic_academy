import '../../models/lesson.dart';

List<Lesson> getGamesLessons() {
  return [
    Lesson(
      id: 'jeu_01',
      title: 'L\'écran et le clavier',
      subtitle: 'Placer du texte, le colorer et lire une touche',
      level: 11,
      order: 1,
      category: 'Graphisme et jeux',
      tags: const ['CLS', 'LOCATE', 'COLOR', 'INKEY\$', 'SLEEP'],
      sections: [
        LessonSection(
          title: 'Placer du texte : CLS et LOCATE',
          content:
              'L\'écran texte est une grille, en général de 80 colonnes sur 25 lignes. On l\'efface avec CLS, puis on choisit l\'endroit où écrire avec LOCATE, en donnant la ligne puis la colonne :\n'
              '\n'
              'CLS\n'
              'LOCATE 5, 10\n'
              'PRINT "Ligne 5, colonne 10"\n'
              'LOCATE 12, 36\n'
              'PRINT "Au centre"\n'
              '\n'
              'La numérotation commence à 1, en haut à gauche.',
        ),
        LessonSection(
          title: 'Mettre de la couleur : COLOR',
          content:
              'L\'instruction COLOR choisit la couleur du texte qui sera écrit ensuite. Un second nombre choisit le fond.\n'
              '\n'
              'CLS\n'
              'FOR c = 1 TO 15\n'
              '    COLOR c\n'
              '    PRINT "Couleur"; c\n'
              'NEXT c\n'
              'COLOR 14, 1\n'
              'PRINT "Jaune sur bleu"\n'
              'COLOR 7, 0\n'
              '\n'
              'Quelques couleurs utiles : 0 noir, 1 bleu, 2 vert, 4 rouge, 7 gris clair, 14 jaune, 15 blanc.\n'
              'La dernière ligne remet les couleurs habituelles.',
        ),
        LessonSection(
          title: 'Lire une touche : INKEY\$',
          content:
              'Avec INPUT, le programme s\'arrête et attend Entrée. Dans un jeu, il doit continuer. La fonction INKEY\$ regarde si une touche a été pressée, sans attendre. Si ce n\'est pas le cas, elle renvoie un texte vide.\n'
              '\n'
              'PRINT "Appuyez sur une touche"\n'
              'DO\n'
              '    t\$ = INKEY\$\n'
              'LOOP WHILE t\$ = ""\n'
              'PRINT "Vous avez pressé "; t\$\n'
              '\n'
              'Il faut toujours garder le résultat dans une variable : chaque appel à INKEY\$ retire la touche de la file d\'attente.',
        ),
        LessonSection(
          title: 'Reconnaître les flèches',
          content:
              'Les flèches renvoient deux caractères. Le second est une lettre : H pour haut, P pour bas, K pour gauche et M pour droite.\n'
              '\n'
              'PRINT "Flèches pour tester, Échap pour quitter"\n'
              'DO\n'
              '    t\$ = INKEY\$\n'
              '    IF LEN(t\$) = 2 THEN\n'
              '        SELECT CASE RIGHT\$(t\$, 1)\n'
              '            CASE "H"\n'
              '                PRINT "Haut"\n'
              '            CASE "P"\n'
              '                PRINT "Bas"\n'
              '            CASE "K"\n'
              '                PRINT "Gauche"\n'
              '            CASE "M"\n'
              '                PRINT "Droite"\n'
              '        END SELECT\n'
              '    END IF\n'
              'LOOP UNTIL t\$ = CHR\$(27)\n'
              '\n'
              'Le code 27 correspond à la touche Échap.',
        ),
        LessonSection(
          title: 'Faire une pause : SLEEP',
          content:
              'L\'instruction SLEEP suspend le programme pendant un nombre de secondes :\n'
              '\n'
              'FOR i = 3 TO 1 STEP -1\n'
              '    CLS\n'
              '    LOCATE 12, 40\n'
              '    PRINT i\n'
              '    SLEEP 1\n'
              'NEXT i\n'
              'PRINT "Partez !"\n'
              '\n'
              'Une touche pressée peut interrompre la pause. Pour un jeu, on préfère TIMER, plus précis : voir la leçon sur l\'animation.',
        ),
        LessonSection(
          title: 'Erreurs courantes',
          content:
              '1. Inverser ligne et colonne :\n'
              '   L\'instruction LOCATE attend d\'abord la ligne, puis la colonne.\n'
              '\n'
              '2. Appeler INKEY\$ deux fois de suite :\n'
              '   Le second appel ne voit plus la touche. Utilisez une variable.\n'
              '\n'
              '3. Tester INKEY\$ sans boucle :\n'
              '   Le programme est bien trop rapide pour laisser le temps d\'appuyer.\n'
              '\n'
              '4. Oublier le point-virgule après PRINT en bas de l\'écran :\n'
              '   Le retour à la ligne fait défiler tout l\'affichage.',
          exercise:
              'Créez un programme qui :\n'
              '1. Affiche votre prénom au centre de l\'écran, en jaune.\n'
              '2. Affiche le nom de chaque touche pressée jusqu\'à Échap.\n'
              '3. Dessine un cadre d\'étoiles autour de l\'écran avec LOCATE.',
        ),
      ],
    ),
    Lesson(
      id: 'jeu_02',
      title: 'Dessiner à l\'écran',
      subtitle: 'Points, lignes, rectangles et cercles',
      level: 11,
      order: 2,
      category: 'Graphisme et jeux',
      tags: const ['SCREEN', 'PSET', 'LINE', 'CIRCLE'],
      sections: [
        LessonSection(
          title: 'Passer en mode graphique : SCREEN',
          content:
              'Pour dessiner, il faut d\'abord choisir un mode graphique. Le mode 12 offre 640 pixels sur 480 et 16 couleurs :\n'
              '\n'
              'SCREEN 12\n'
              'PSET (320, 240), 15\n'
              '\n'
              'Ce programme allume un point blanc au milieu de l\'écran.\n'
              '\n'
              'Le point (0, 0) est en haut à gauche. Le premier nombre, x, augmente vers la droite. Le second, y, augmente vers le bas, à l\'inverse des graphiques de mathématiques.',
        ),
        LessonSection(
          title: 'Tracer des lignes et des rectangles : LINE',
          content:
              'On donne les deux extrémités, puis la couleur :\n'
              '\n'
              'SCREEN 12\n'
              'LINE (50, 50)-(300, 50), 14\n'
              'LINE (50, 100)-(300, 200), 10, B\n'
              'LINE (50, 250)-(300, 350), 4, BF\n'
              '\n'
              'La première instruction trace une ligne jaune. Avec B, on obtient un rectangle vide dont les deux points sont des coins opposés. Avec BF, le rectangle est plein.',
        ),
        LessonSection(
          title: 'Tracer des cercles : CIRCLE',
          content:
              'On indique le centre, le rayon et la couleur :\n'
              '\n'
              'SCREEN 12\n'
              'FOR r = 20 TO 200 STEP 20\n'
              '    CIRCLE (320, 240), r, 11\n'
              'NEXT r\n'
              '\n'
              'La boucle dessine dix cercles de même centre, comme une cible.',
        ),
        LessonSection(
          title: 'Exemple : une maison',
          content:
              'Une image se construit forme par forme, de l\'arrière vers l\'avant :\n'
              '\n'
              'SCREEN 12\n'
              '\' Les murs\n'
              'LINE (200, 220)-(440, 400), 6, BF\n'
              '\' Le toit\n'
              'LINE (180, 220)-(320, 120), 4\n'
              'LINE (320, 120)-(460, 220), 4\n'
              'LINE (180, 220)-(460, 220), 4\n'
              '\' La porte\n'
              'LINE (295, 310)-(345, 400), 8, BF\n'
              '\' La fenêtre\n'
              'LINE (225, 260)-(275, 300), 11, BF\n'
              '\' Le soleil\n'
              'CIRCLE (540, 80), 40, 14\n'
              '\n'
              'La porte est dessinée après les murs, sinon elle serait cachée.',
        ),
        LessonSection(
          title: 'Dessiner une courbe point par point',
          content:
              'Avec PSET et une boucle, on peut tracer une fonction. Voici une sinusoïde :\n'
              '\n'
              'SCREEN 12\n'
              'LINE (0, 240)-(639, 240), 8\n'
              'FOR x = 0 TO 639\n'
              '    y = 240 - 100 * SIN(x / 50)\n'
              '    PSET (x, y), 10\n'
              'NEXT x\n'
              '\n'
              'On soustrait le résultat de 240 parce que y augmente vers le bas : sans cela, la courbe serait à l\'envers.',
        ),
        LessonSection(
          title: 'Erreurs courantes en graphisme',
          content:
              '1. Oublier SCREEN :\n'
              '   En mode texte, les instructions de dessin provoquent une erreur.\n'
              '\n'
              '2. Oublier le tiret dans LINE :\n'
              '   Il se place entre les deux points, sans virgule.\n'
              '\n'
              '3. Dessiner en noir sur fond noir :\n'
              '   La couleur 0 est invisible. Vérifiez le dernier nombre.\n'
              '\n'
              '4. Voir la fenêtre se fermer aussitôt :\n'
              '   Ajoutez SLEEP à la fin du programme pour attendre une touche.',
          exercise:
              'Créez un programme qui :\n'
              '1. Dessine un drapeau français avec trois rectangles pleins.\n'
              '2. Dessine 50 cercles de position, taille et couleur aléatoires.\n'
              '3. Trace la parabole y = x * x en l\'adaptant à la taille de l\'écran.',
        ),
      ],
    ),
    Lesson(
      id: 'jeu_03',
      title: 'Animation et boucle de jeu',
      subtitle: 'Faire bouger un objet et le contrôler au clavier',
      level: 11,
      order: 3,
      category: 'Graphisme et jeux',
      tags: const ['TIMER', 'INKEY\$', 'boucle de jeu', 'animation'],
      sections: [
        LessonSection(
          title: 'Le principe : effacer, déplacer, redessiner',
          content:
              'Une animation est une suite d\'images. À chaque étape, on efface l\'objet, on change sa position, puis on le redessine :\n'
              '\n'
              'DIM debut AS DOUBLE\n'
              'CLS\n'
              'FOR x = 1 TO 40\n'
              '    LOCATE 10, x\n'
              '    PRINT " O";\n'
              '    debut = TIMER\n'
              '    DO\n'
              '    LOOP UNTIL TIMER - debut >= .05 OR TIMER < debut\n'
              'NEXT x\n'
              '\n'
              'L\'espace placé devant le O efface sa position précédente.',
        ),
        LessonSection(
          title: 'Régler la vitesse avec TIMER',
          content:
              'Sans pause, tout irait trop vite. La fonction TIMER donne le nombre de secondes depuis minuit : il suffit d\'attendre qu\'elle ait assez avancé.\n'
              '\n'
              'PRINT "Début"\n'
              'DIM debut AS DOUBLE\n'
              'debut = TIMER\n'
              'DO\n'
              'LOOP UNTIL TIMER - debut >= .5 OR TIMER < debut\n'
              'PRINT "Une demi-seconde plus tard"\n'
              '\n'
              'Le type DOUBLE garde la précision nécessaire. Le second test évite de rester bloqué à minuit, quand TIMER revient à zéro.',
        ),
        LessonSection(
          title: 'Rebondir sur les bords',
          content:
              'La variable dx contient le déplacement. Au bord, on change son signe et l\'objet repart dans l\'autre sens :\n'
              '\n'
              'DIM debut AS DOUBLE\n'
              'CLS\n'
              'x = 20\n'
              'dx = 1\n'
              'FOR etape = 1 TO 200\n'
              '    LOCATE 10, x\n'
              '    PRINT " ";\n'
              '    x = x + dx\n'
              '    IF x <= 1 OR x >= 60 THEN dx = -dx\n'
              '    LOCATE 10, x\n'
              '    PRINT "O";\n'
              '    debut = TIMER\n'
              '    DO\n'
              '    LOOP UNTIL TIMER - debut >= .03 OR TIMER < debut\n'
              'NEXT etape\n'
              '\n'
              'Avec une seconde variable dy, l\'objet rebondirait aussi en haut et en bas.',
        ),
        LessonSection(
          title: 'La boucle de jeu',
          content:
              'Presque tous les jeux répètent les mêmes étapes : lire le clavier, mettre à jour, dessiner, attendre. Ici, on déplace un personnage avec Q et D :\n'
              '\n'
              'DIM debut AS DOUBLE\n'
              'CLS\n'
              'x = 40\n'
              'DO\n'
              '    \' 1. Lire le clavier\n'
              '    t\$ = UCASE\$(INKEY\$)\n'
              '    \' 2. Mettre à jour\n'
              '    ancien = x\n'
              '    IF t\$ = "Q" AND x > 1 THEN x = x - 1\n'
              '    IF t\$ = "D" AND x < 79 THEN x = x + 1\n'
              '    \' 3. Dessiner\n'
              '    LOCATE 20, ancien\n'
              '    PRINT " ";\n'
              '    LOCATE 20, x\n'
              '    PRINT "@";\n'
              '    \' 4. Attendre\n'
              '    debut = TIMER\n'
              '    DO\n'
              '    LOOP UNTIL TIMER - debut >= .03 OR TIMER < debut\n'
              'LOOP UNTIL t\$ = CHR\$(27)\n'
              '\n'
              'La touche Échap termine le jeu.',
        ),
        LessonSection(
          title: 'Détecter une collision',
          content:
              'Deux objets se touchent quand leurs positions sont identiques. On compare les colonnes et les lignes :\n'
              '\n'
              'IF joueurx = pommex AND joueury = pommey THEN\n'
              '    score = score + 10\n'
              'END IF\n'
              '\n'
              'En mode graphique, on compare plutôt des distances, car les objets occupent plusieurs pixels :\n'
              '\n'
              'IF ABS(x1 - x2) < 20 AND ABS(y1 - y2) < 20 THEN\n'
              '    PRINT "Touché !"\n'
              'END IF\n'
              '\n'
              'Vous avez maintenant tout ce qu\'il faut pour réaliser le grand projet Snake.',
        ),
        LessonSection(
          title: 'Erreurs courantes en animation',
          content:
              '1. Oublier d\'effacer l\'ancienne position :\n'
              '   L\'objet laisse une trace derrière lui.\n'
              '\n'
              '2. Utiliser CLS à chaque image :\n'
              '   L\'écran scintille. Effacez seulement ce qui a bougé.\n'
              '\n'
              '3. Utiliser INPUT dans la boucle de jeu :\n'
              '   Tout s\'arrête en attendant Entrée. Utilisez INKEY\$.\n'
              '\n'
              '4. Sortir de l\'écran :\n'
              '   L\'instruction LOCATE provoque une erreur si la position n\'existe pas. Vérifiez les limites avant de dessiner.',
          exercise:
              'Créez un programme qui :\n'
              '1. Fait rebondir une balle sur les quatre bords de l\'écran.\n'
              '2. Déplace un personnage dans les quatre directions avec ZQSD.\n'
              '3. Fait tomber des étoiles que le joueur doit éviter.',
        ),
      ],
    ),
  ];
}
