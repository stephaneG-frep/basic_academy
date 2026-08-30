import '../../models/lesson.dart';

List<Lesson> getIntroLessons() {
  return [
    Lesson(
      id: 'intro_01',
      title: "Qu'est-ce qu'un ordinateur ?",
      subtitle: "Comprendre la machine qui exécute vos programmes",
      level: 0,
      order: 1,
      category: "Découverte",
      tags: const ['ordinateur', 'matériel', 'logiciel', 'débutant'],
      sections: [
        LessonSection(
          title: "L'ordinateur, votre nouvel outil",
          content:
              "Un ordinateur est une machine capable d'effectuer des calculs et des traitements "
              "automatiquement, à une vitesse extraordinaire. Imaginez une calculatrice qui peut non seulement "
              "additionner, mais aussi stocker des informations, prendre des décisions et répéter des "
              "tâches des millions de fois en quelques secondes.\n\n"
              "Un ordinateur se compose de deux parties principales :\n"
              "- Le matériel (hardware) : les composants physiques que vous pouvez toucher.\n"
              "- Le logiciel (software) : les programmes et instructions qui donnent des ordres au matériel.\n\n"
              "Sans logiciel, un ordinateur est comme une voiture sans moteur : impressionnant, mais inutile. "
              "C'est précisément ce que nous allons apprendre à créer : des logiciels !",
        ),
        LessonSection(
          title: "Les composants essentiels",
          content:
              "Voici les principaux composants d'un ordinateur :\n\n"
              "- Le processeur (CPU) : le cerveau de l'ordinateur. Il exécute les instructions une par une, "
              "très rapidement.\n"
              "- La mémoire vive (RAM) : le bureau de travail. Elle stocke temporairement les données "
              "dont le processeur a besoin en ce moment.\n"
              "- Le disque dur ou SSD : l'armoire à documents. Il stocke définitivement vos fichiers "
              "et programmes.\n"
              "- L'écran : permet de voir les résultats.\n"
              "- Le clavier et la souris : permettent de communiquer avec l'ordinateur.\n\n"
              "Pour un programmeur, le plus important est de comprendre que les programmes sont stockés "
              "sur le disque dur, puis chargés en mémoire vive pour être exécutés par le processeur.",
        ),
        LessonSection(
          title: "Comment l'ordinateur comprend-il les ordres ?",
          content:
              "L'ordinateur ne comprend qu'un seul langage : le langage machine, qui est une suite de "
              "0 et de 1 (le binaire). Par exemple, 01001000 01100101 01101100 01101100 01101111 "
              "signifie « Hello » en anglais.\n\n"
              "Écrire directement en binaire serait extrêmement fastidieux. C'est pourquoi on utilise "
              "des langages de programmation de haut niveau, comme BASIC, qui ressemblent davantage "
              "à du français. Un programme spécial appelé « compilateur » ou « interpréteur » se charge "
              "de traduire votre code en langage machine.\n\n"
              "Avec BASIC, l'interpréteur traduit et exécute vos instructions ligne par ligne, "
              "ce qui rend le débogage très facile pour les débutants.",
        ),
        LessonSection(
          title: "Quiz rapide",
          content:
              "Testez vos connaissances :\n"
              "1. Quelle partie de l'ordinateur stocke les données de manière permanente ?\n"
              "2. Quel est le rôle du processeur ?\n"
              "3. Pourquoi a-t-on besoin de langages de programmation ?\n\n"
              "Réponses :\n"
              "1. Le disque dur ou SSD.\n"
              "2. Le processeur exécute les instructions du programme.\n"
              "3. Parce qu'écrire en binaire (0 et 1) serait trop difficile et lent pour les humains.",
        ),
        LessonSection(
          title: "Exercice pratique",
          content:
              "Avant de passer à la programmation, prenez un moment pour identifier sur votre "
              "propre ordinateur :\n"
              "- Où se trouve le processeur (dans la tour ou sous l'écran pour un portable) ?\n"
              "- Combien de mémoire vive avez-vous (tapez « systeminfo » dans un terminal Windows ou "
              "« free -h » sur Linux/Mac) ?\n"
              "- Combien d'espace disque est disponible ?\n\n"
              "Ce petit exercice vous aide à comprendre que vous manipulez déjà un ordinateur complexe. "
              "La prochaine étape est de lui donner des ordres !",
          commonMistakes:
              "- Confondre mémoire vive (RAM) et espace de stockage (disque dur). "
              "La RAM est temporaire et s'efface à l'arrêt. Le disque dur conserve les données.",
        ),
      ],
    ),
    Lesson(
      id: 'intro_02',
      title: "Qu'est-ce que la programmation ?",
      subtitle: "Apprenez à donner des ordres précis à un ordinateur",
      level: 0,
      order: 2,
      category: "Découverte",
      tags: const ['programmation', 'algorithmes', 'logique', 'débutant'],
      sections: [
        LessonSection(
          title: "La programmation, c'est écrire des recettes",
          content:
              "La programmation, c'est l'art de donner des instructions précises à un ordinateur "
              "pour qu'il réalise une tâche. C'est exactement comme écrire une recette de cuisine :\n\n"
              "- Vous donnez des étapes dans un ordre précis.\n"
              "- Chaque étape doit être claire et non ambiguë.\n"
              "- L'ordinateur suit les étapes exactement, sans rien ajouter ni retirer.\n\n"
              "Si vous écrivez « coupe les carottes » à une personne, elle comprendra. "
              "Mais un ordinateur a besoin de précision : « Coupe la carotte en morceaux de 2 cm de long, "
              "en utilisant un couteau, sur une planche à découper ».\n\n"
              "Un programme est donc une suite d'instructions ordonnées que l'ordinateur exécute "
              "les unes après les autres.",
        ),
        LessonSection(
          title: "Un algorithme, c'est quoi ?",
          content:
              "Un algorithme est une méthode de résolution d'un problème, décrite étape par étape. "
              "Avant même d'écrire du code, vous devez réfléchir à la logique de votre programme.\n\n"
              "Exemple d'algorithme pour calculer la moyenne de trois notes :\n"
              "1. Demander la première note.\n"
              "2. Demander la deuxième note.\n"
              "3. Demander la troisième note.\n"
              "4. Additionner les trois notes.\n"
              "5. Diviser le total par 3.\n"
              "6. Afficher le résultat.\n\n"
              "Cet algorithme est simple, logique et peut être traduit directement en code BASIC. "
              "La programmation, c'est simplement la traduction d'algorithmes en langage informatique.",
        ),
        LessonSection(
          title: "Les étapes du processus de programmation",
          content:
              "Voici les étapes typiques qu'un programmeur suit :\n\n"
              "1. Analyser le problème : Que doit faire le programme ?\n"
              "2. Concevoir la solution : Quelles étapes suivre ? (algorithme)\n"
              "3. Coder : Écrire le programme dans un langage comme BASIC.\n"
              "4. Tester : Exécuter le programme et vérifier les résultats.\n"
              "5. Corriger : Si des erreurs existent, les trouver et les réparer.\n"
              "6. Améliorer : Rendre le code plus efficace ou plus lisible.\n\n"
              "Ce cycle se répète souvent. Les programmeurs professionnels passent beaucoup de temps "
              "à tester et à corriger leur code. Ce n'est pas un échec, c'est le processus normal !",
        ),
        LessonSection(
          title: "Types de programmes",
          content:
              "Il existe plusieurs types de programmes :\n\n"
              "- Programme en ligne : on entre les commandes une par une et l'ordinateur les exécute "
              "immédiatement. Idéal pour apprendre.\n"
              "- Script : un fichier contenant des instructions à exécuter en séquence.\n"
              "- Application : un programme complet avec une interface graphique (boutons, menus).\n"
              "- Jeu vidéo : un programme interactif avec des règles et des graphismes.\n\n"
              "Nous commencerons par des programmes en ligne, puis nous créerons de vrais fichiers "
              "de programmes. BASIC est parfait pour ça car il permet les deux modes.",
        ),
        LessonSection(
          title: "Exercice",
          content:
              "Avant de toucher à un ordinateur, écrivez sur papier un algorithme pour :\n"
              "a) Se préparer le matin (réveil, habillage, petit-déjeuner, sortie).\n"
              "b) Calculer le prix total de vos achats au supermarché.\n"
              "c) Déterminer si un nombre est pair ou impair (indice : le reste de la division par 2).\n\n"
              "Ces exercices vous entraînent à penser de manière logique et structurée, "
              "ce qui est la compétence fondamentale du programmeur.",
        ),
      ],
    ),
    Lesson(
      id: 'intro_03',
      title: "Qu'est-ce que BASIC ?",
      subtitle: "Découvrez le langage qui a rendu la programmation accessible à tous",
      level: 0,
      order: 3,
      category: "Découverte",
      tags: const ['basic', 'histoire', 'langage', 'débutant'],
      sections: [
        LessonSection(
          title: "L'histoire de BASIC",
          content:
              "BASIC a été créé en 1964 par John Kemeny et Thomas Kurtz à l'Université de Dartmouth, "
              "aux États-Unis. À cette époque, la programmation était réservée aux spécialistes en "
              "mathématiques et en ingénierie. Kemeny et Kurtz voulaient que TOUS les étudiants, "
              "peu importe leur domaine d'étude, puissent utiliser un ordinateur.\n\n"
              "Le nom BASIC signifie « Beginner's All-purpose Symbolic Instruction Code », "
              "ce qui se traduit par « Code d'instructions symboliques polyvalent pour débutants ». "
              "Le mot « débutant » est essentiel : BASIC a été conçu pour être simple et accessible.\n\n"
              "BASIC a connu un succès énorme dans les années 1980 avec les micro-ordinateurs comme "
              "le Commodore 64, le ZX Spectrum et l'IBM PC. C'est avec BASIC que des millions de "
              "personnes ont programmé pour la première fois.",
        ),
        LessonSection(
          title: "Pourquoi apprendre BASIC aujourd'hui ?",
          content:
              "Vous pourriez vous demander pourquoi apprendre BASIC alors qu'il existe Python, Java, "
              "et tant d'autres langages modernes. Voici pourquoi :\n\n"
              "1. Simplicité : BASIC a une syntaxe proche du langage naturel. Vous pouvez lire "
              "un programme BASIC et comprendre ce qu'il fait presque comme du français.\n"
              "2. Fondamentaux : BASIC enseigne les concepts universels de la programmation "
              "(variables, conditions, boucles, fonctions) sans la complexité syntaxique.\n"
              "3. Résultats immédiats : BASIC affiche les résultats directement à l'écran, "
              "ce qui est très motivant pour un débutant.\n"
              "4. Héritage : De nombreux concepts de BASIC se retrouvent dans d'autres langages. "
              "En apprenant BASIC, vous préparez l'apprentissage de n'importe quel autre langage.\n"
              "5. Fun : BASIC permet de créer des programmes, des jeux et des calculs très rapidement.",
        ),
        LessonSection(
          title: "Les versions de BASIC",
          content:
              "Il existe plusieurs versions de BASIC au fil du temps :\n\n"
              "- Dartmouth BASIC (1964) : la version originale, sur des ordinateurs centraux.\n"
              "- Microsoft BASIC (1975) : créé par Bill Gates et Paul Allen, devenu le standard.\n"
              "- Commodore BASIC (1977) : intégré dans le Commodore PET, puis le C64.\n"
              "- GW-BASIC (1983) : inclus dans MS-DOS, très répandu sur IBM PC.\n"
              "- QBasic (1991) : version moderne de GW-BASIC, sans numéros de lignes.\n"
              "- QuickBASIC (1985) : compilateur rapide, très puissant.\n"
              "- Visual Basic (1991) : programmation graphique avec des formulaires.\n"
              "- FreeBASIC (2004) : version gratuite et open source, très complète.\n\n"
              "Dans cet cours, nous utiliserons une syntaxe proche de QBasic/FreeBASIC, "
              "qui est moderne et facile à comprendre.",
        ),
        LessonSection(
          title: "Structure d'un programme BASIC",
          content:
              "Un programme BASIC est composé d'instructions, chacune sur une ligne séparée. "
              "Voici les caractéristiques principales :\n\n"
              "- Chaque ligne contient une instruction.\n"
              "- Les instructions sont exécutées de haut en bas.\n"
              "- On peut utiliser des mots-clés en majuscules ou minuscules (BASIC les accepte).\n"
              "- Les commentaires commencent par l'apostrophe (') et sont ignorés par l'ordinateur.\n"
              "- BASIC utilise des mots anglais simples : PRINT, INPUT, IF, THEN, etc.\n\n"
              "Exemple minimal :\n"
              'PRINT "Bonjour le monde!"\n\n'
              "Cette seule ligne affiche du texte à l'écran. C'est votre premier programme !",
        ),
        LessonSection(
          title: "Exercice",
          content:
              "Pour bien comprendre l'importance des instructions précises, essayez cet exercice : "
              "demandez à un ami de suivre ces instructions littéralement :\n\n"
              "1. Marche vers la porte.\n"
              "2. Tourne à gauche.\n"
              "3. Marche 10 pas.\n"
              "4. Ouvre la première porte à droite.\n"
              "5. Allume la lumière.\n\n"
              "Si votre ami se perd, c'est que les instructions manquaient de précision. "
              "C'est exactement le défi de la programmation : être suffisamment clair pour que "
              "l'ordinateur n'ait aucune ambiguïté. En programmation, chaque détail compte !",
        ),
      ],
    ),
    Lesson(
      id: 'intro_04',
      title: "Mon premier programme",
      subtitle: "Exécutez votre premier code BASIC et voyez la magie opérer",
      level: 0,
      order: 4,
      category: "Découverte",
      tags: const ['premier programme', 'PRINT', 'exécution', 'débutant'],
      sections: [
        LessonSection(
          title: "L'instruction PRINT : votre voix dans l'ordinateur",
          content:
              "L'instruction PRINT est la première chose que vous apprendrez. Elle affiche du texte "
              "ou des résultats à l'écran. C'est votre moyen de communication avec l'utilisateur.\n\n"
              "La syntaxe est simple :\n"
              'PRINT "texte à afficher"\n\n'
              "Les guillemets délimitent le texte à afficher. L'ordinateur affichera exactement "
              "ce qui est entre les guillemets, sans les guillemets eux-mêmes.\n\n"
              "Vous pouvez aussi afficher des nombres sans guillemets :\n"
              "PRINT 42\n"
              "PRINT 3.14\n\n"
              "Et combiner texte et nombres avec le point-virgule ou la virgule :\n"
              'PRINT "La réponse est "; 42',
        ),
        LessonSection(
          title: "Votre premier programme pas à pas",
          content:
              "Créez un nouveau fichier nommé « premier.bas » et tapez ces lignes :\n\n"
              'PRINT "==========================="\n'
              'PRINT "  BIENVENUE DANS BASIC !"\n'
              'PRINT "==========================="\n'
              'PRINT ""\n'
              'PRINT "Je suis votre premier programme."\n'
              'PRINT "J\'ai été écrit par vous !"\n'
              'PRINT ""\n'
              'PRINT "Prêt à devenir programmeur ?"\n\n'
              "Sauvegardez le fichier et exécutez-le. Vous verrez le texte s'afficher à l'écran "
              "ligne par ligne, exactement comme vous l'avez écrit.\n\n"
              "Félicitations ! Vous venez d'écrire votre premier programme. Il est simple, "
              "mais il contient toutes les bases : des instructions PRINT qui affichent du texte.",
        ),
        LessonSection(
          title: "Les messages de bienvenue personnalisés",
          content:
              "Modifions le programme pour qu'il soit plus interactif :\n\n"
              'PRINT "Salut ! Comment tu t\'appelles ?"\n'
              'PRINT "Moi, je m\'appelle BASIC Bot !"\n'
              'PRINT ""\n'
              'PRINT "Je peux faire des calculs pour toi."\n'
              'PRINT ""\n'
              'PRINT "2 + 2 = "; 2 + 2\n'
              'PRINT "10 * 5 = "; 10 * 5\n'
              'PRINT "100 / 3 = "; 100 / 3\n\n'
              "Remarquez que BASIC peut calculer directement dans PRINT. "
              "L'expression mathématique est évaluée avant d'être affichée. "
              "Le point-virgule (;) après le texte permet d'afficher le résultat juste après, "
              "sur la même ligne.",
        ),
        LessonSection(
          title: "Erreurs courantes pour les débutants",
          content:
              "Voici les erreurs les plus fréquentes lors des premiers pas :\n\n"
              '1. Oublier les guillemets : PRINT Bonjour → Erreur !\n'
              '   CORRECT : PRINT "Bonjour"\n\n'
              '2. Utiliser des guillemets doubles (") au lieu des apostrophes pour les commentaires :\n'
              '   ERREUR : " Ceci est un commentaire\n'
              "   CORRECT : ' Ceci est un commentaire\n\n"
              "3. Confondre le point-virgule et la virgule dans PRINT :\n"
              "   - Le point-virgule (;) colle le suivant.\n"
              "   - La virgule (,) décale à la prochaine zone de 14 caractères.\n\n"
              "4. Écrire les mots-clés en français : BASIC est en anglais !\n"
              '   ERREUR : AFFICHER "Bonjour"\n'
              '   CORRECT : PRINT "Bonjour"',
        ),
        LessonSection(
          title: "Exercices",
          content:
              "Maintenant, à vous de pratiquer ! Créez un programme qui :\n\n"
              "1. Affiche votre prénom en gros caractères (avec des * autour).\n"
              "2. Affiche la table de multiplication de 7.\n"
              "3. Affiche une lettre d'amour à BASIC (oui, sérieusement !).\n"
              "4. Affiche uneascii art simple (une maison, un cœur, une étoile).\n\n"
              "Astuce pour la table de multiplication :\n"
              'PRINT "7 x 1 = "; 7 * 1\n'
              'PRINT "7 x 2 = "; 7 * 2\n'
              'PRINT "7 x 3 = "; 7 * 3\n'
              "... et ainsi de suite.\n\n"
              "L'important est de pratiquer, de faire des erreurs et de les corriger. "
              "C'est ainsi qu'on apprend !",
        ),
      ],
    ),
    Lesson(
      id: 'intro_05',
      title: "L'environnement de développement",
      subtitle: "Apprenez à utiliser votre éditeur et à exécuter vos programmes",
      level: 0,
      order: 5,
      category: "Découverte",
      tags: const ['éditeur', 'exécution', 'débogage', 'environnement'],
      sections: [
        LessonSection(
          title: "Choisir un éditeur pour BASIC",
          content:
              "Pour écrire du code BASIC, vous avez besoin d'un éditeur de texte. Voici "
              "les options les plus courantes :\n\n"
              "- QB64 : un compilateur gratuit qui imite QBasic, disponible sur Windows, Mac et Linux. "
              "C'est notre recommandation pour débuter.\n"
              "- FreeBASIC : un compilateur open source très puissant, avec un éditeur intégré.\n"
              "- JEDI Knight Basic (JKB) : un éditeur simple pour Windows.\n"
              "- Un simple éditeur de texte (comme Notepad) + un compilateur en ligne de commande.\n\n"
              "Pour les débutants, QB64 est idéal car il offre un environnement complet "
              "avec éditeur, compilateur et débogueur dans un seul logiciel.",
        ),
        LessonSection(
          title: "Interface de QB64",
          content:
              "Quand vous ouvrez QB64, vous voyez une fenêtre bleue avec une zone de texte. "
              "C'est ici que vous écrirez votre code.\n\n"
              "Les fonctionnalités principales :\n"
              "- Zone d'édition : tapez votre code ici.\n"
              "- Menu Fichier : pour ouvrir, sauvegarder et créer de nouveaux fichiers.\n"
              "- Menu Exécuter : pour lancer votre programme (ou appuyez sur F5).\n"
              "- Fenêtre de sortie : s'ouvre quand le programme s'exécute, affichant les résultats.\n"
              "- Ligne de statut : en bas, indique la position du curseur et les messages.\n\n"
              "Conseil : sauvegardez souvent (Ctrl+S). Il n'y rien de pire que de perdre "
              "un travail de plusieurs heures !",
        ),
        LessonSection(
          title: "Exécuter un programme",
          content:
              "Voici le processus étape par étape :\n\n"
              "1. Ouvrez QB64 (ou votre éditeur).\n"
              "2. Tapez votre code.\n"
              "3. Sauvegardez le fichier (Ctrl+S) avec l'extension .bas.\n"
              "4. Appuyez sur F5 ou allez dans Exécuter > Démarrer.\n"
              "5. Une fenêtre noire s'ouvre et affiche le résultat.\n"
              "6. Appuyez sur une touche pour fermer la fenêtre de sortie.\n\n"
              "Si le programme contient une erreur, QB64 affichera un message d'erreur "
              "et surlignera la ligne problématique. Ne paniquez pas : les erreurs sont normales "
              "et font partie de l'apprentissage !",
        ),
        LessonSection(
          title: "Comprendre les messages d'erreur",
          content:
              "Voici les erreurs les plus courantes et comment les résoudre :\n\n"
              '1. "Syntax error" (Erreur de syntaxe) :\n'
              "   Vous avez fait une faute dans le code. Vérifiez l'orthographe des mots-clés "
              "et les guillemets.\n\n"
              '2. "Expected variable" (Variable attendue) :\n'
              "   BASIC s'attend à un nom de variable mais a trouvé autre chose.\n\n"
              '3. "Cannot continue" :\n'
              "   Le programme ne peut pas reprendre. Relancez-le depuis le début.\n\n"
              "Astuce : quand vous voyez une erreur, regardez la ligne indiquée et aussi "
              "la ligne précédente, car l'erreur est parfois là !",
        ),
        LessonSection(
          title: "Conseils pour bien démarrer",
          content:
              "Voici nos conseils pour réussir votre apprentissage :\n\n"
              "1. Pratiquez tous les jours, même 15 minutes suffisent.\n"
              "2. Tapez le code vous-même, ne copiez-collez pas. La mémoire musculaire aide !\n"
              "3. Testez chaque modification. Ne faites pas 50 changements avant de tester.\n"
              "4. Lisez les messages d'erreur attentivement, ils contiennent des indices.\n"
              "5. N'ayez pas peur des erreurs : même les meilleurs programmeurs en font.\n"
              "6. Expérimentez : changez les valeurs, voyez ce qui se passe.\n"
              "7. Posez des questions et cherchez de l'aide quand vous êtes bloqué.\n\n"
              "La programmation est comme apprendre un instrument : la pratique régulière "
              "est la clé du succès. Vous allez y arriver !",
        ),
      ],
    ),
  ];
}
