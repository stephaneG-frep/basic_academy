import '../../models/lesson.dart';

List<Lesson> getHistoryLessons() {
  return [
    Lesson(
      id: 'hist_01',
      title: "Les origines : Dartmouth BASIC",
      subtitle: "Comment tout a commencé en 1964",
      level: 10,
      order: 1,
      category: "Histoire de BASIC",
      tags: const ['histoire', 'Dartmouth', 'origines', 'Kemeny'],
      sections: [
        LessonSection(
          title: "Le contexte historique",
          content:
              "Dans les années 1960, les ordinateurs occupaient des pièces entières. "
              "Ils coûtaient des millions de dollars et n'étaient accessibles qu'à une "
              "élite de scientifiques et d'ingénieurs. Pour utiliser un ordinateur, "
              "il fallait être un expert en mathématiques.\n\n"
              "John Kemeny, mathématicien d'origine hongroise, et Thomas Kurtz, "
              "informaticien à l'Université de Dartmouth (New Hampshire, États-Unis), "
              "ont eu une vision révolutionnaire : rendre l'ordinateur accessible "
              "à TOUS les étudiants, quel que soit leur domaine d'étude.\n\n"
              "C'est dans ce contexte qu'est né BASIC.",
        ),
        LessonSection(
          title: "La naissance de BASIC (1964)",
          content:
              "Le 1er mai 1964, à 4 heures du matin, le premier programme BASIC "
              "a été exécuté sur un ordinateur GE-225 au Dartmouth College.\n\n"
              "BASIC signifie : Beginner's All-purpose Symbolic Instruction Code "
              "(Code d'instructions symboliques polyvalent pour débutants).\n\n"
              "Les caractéristiques révolutionnaires de Dartmouth BASIC :\n"
              "- Syntaxe proche de l'anglais naturel.\n"
              "- Exécution en mode temps partagé : plusieurs étudiants utilisaient "
              "l'ordinateur simultanément.\n"
              "- Messages d'erreur clairs et compréhensibles.\n"
              "- Mode interactif : on voyait les résultats instantanément.\n"
              "- Graphe intégré : Dartmouth BASIC incluait des commandes graphiques.",
        ),
        LessonSection(
          title: "L'impact sur l'éducation",
          content:
              "Dartmouth BASIC a transformé l'enseignement supérieur :\n"
              "- Des étudiants en lettres, sciences politiques et économies "
              "ont pu utiliser des ordinateurs pour la première fois.\n"
              "- Des programmes de simulation ont été créés dans de nombreuses disciplines.\n"
              "- L'idée que « l'informatique n'est pas que pour les maths » a émergé.\n\n"
              "En 1975, Kemeny a déclaré :\n"
              "« Nous voulions que chaque étudiant puisse utiliser un ordinateur. "
              "Pas juste les mathématiciens et les ingénieurs. Tous les étudiants. »\n\n"
              "Cette philosophie a influencé toute l'informatique éducative qui a suivi.",
        ),
        LessonSection(
          title: "Caractéristiques techniques de Dartmouth BASIC",
          content:
              "- Numérotation automatique des lignes (contrairement aux BASIC ultérieurs).\n"
              "- 14 caractères réservés (mots-clés) au départ.\n"
              "- Mode batch et mode interactif.\n"
              "- Compilation, pas interprétation (contrairement à la plupart des BASIC ultérieurs).\n"
              "- Support du graphique dès le départ.\n"
              "- Système de fichiers intégré.\n\n"
              "Dartmouth BASIC n'a jamais été commercialisé. C'était un système "
              "universitaire. Mais son influence a été énorme sur toutes les versions suivantes.",
        ),
        LessonSection(
          title: "Pourquoi Dartmouth BASIC est important",
          content:
              "Dartmouth BASIC a posé les fondations de l'informatique grand public :\n"
              "1. Il a prouvé que les ordinateurs pouvaient être accessibles à tous.\n"
              "2. Il a établi la syntaxe BASIC qui sera reprise partout.\n"
              "3. Il a introduit l'idée de programmes interactifs.\n"
              "4. Il a influencé les créateurs de micro-ordinateurs.\n"
              "5. Il a lancé la carrière de Bill Gates et Paul Allen.\n\n"
              "Sans Dartmouth BASIC, l'histoire de l'informatique personnelle "
              "aurait probablement été très différente.",
          exercise:
              "Recherchez et découvrez :\n"
              "1. Les dates clés de l'histoire de Dartmouth BASIC.\n"
              "2. Les autres langages créés à la même époque (COBOL, FORTRAN).\n"
              "3. Le fonctionnement d'un ordinateur en 1964 (GE-225).",
        ),
      ],
    ),
    Lesson(
      id: 'hist_02',
      title: "L'ère Microsoft BASIC",
      subtitle: "Bill Gates, Paul Allen et la révolution des micro-ordinateurs",
      level: 10,
      order: 2,
      category: "Histoire de BASIC",
      tags: const ['Microsoft', 'Bill Gates', 'MITS', 'Altair'],
      sections: [
        LessonSection(
          title: "L'Altair 8800 et la naissance de Microsoft",
          content:
              "En décembre 1974, le magazine Electronics Presentait l'Altair 8800, "
              "un kit de micro-ordinateur à 397 dollars. C'était le premier micro-ordinateur "
              "accessible au grand public.\n\n"
              "Bill Gates et Paul Allen, deux étudiants de 19 et 22 ans, ont vu une opportunité. "
              "Ils ont contacté la société MITS (fabriquant de l'Altair) et leur ont proposé "
              "un interpréteur BASIC pour la machine.\n\n"
              "Problème : ils n'avaient pas d'Altair. Ils ont écrit le BASIC sur un mini-ordinateur "
              "PDP-10 et l'ont testé avec un simulateur. En janvier 1975, ils ont présenté "
              "leur BASIC à MITS. Il fonctionnait du premier coup.\n\n"
              "C'est le moment où Microsoft est né.",
        ),
        LessonSection(
          title: "Microsoft BASIC : le standard",
          content:
              "Microsoft BASIC est devenu le BASIC le plus répandu au monde :\n\n"
              "- 1975 : Altair BASIC (le premier)\n"
              "- 1977 : Commodore BASIC (intégré dans le PET)\n"
              "- 1977 : Apple II BASIC (AppleSoft BASIC)\n"
              "- 1978 : TRS-80 Level II BASIC\n"
              "- 1981 : IBM PC BASIC (BASICA/BASIC Compaq)\n"
              "- 1982 : GW-BASIC (inclus dans MS-DOS)\n"
              "- 1985 : QuickBASIC (compilateur rapide)\n"
              "- 1991 : QBasic (inclus dans MS-DOS 5)\n"
              "- 1991 : Visual Basic\n\n"
              "Grâce à Microsoft, BASIC est devenu le langage de programmation "
              "le plus utilisé au monde dans les années 1980.",
        ),
        LessonSection(
          title: "L'impact commercial de Microsoft BASIC",
          content:
              "Microsoft BASIC a généré d'énormes revenus :\n"
              "- La licence d'Altair BASIC a rapporté 50 000 dollars dès le premier mois.\n"
              "- Chaque fabricant de micro-ordinateur payait une licence pour inclure BASIC.\n"
              "- En 1980, Microsoft gagnait plus de 1 million de dollars par an avec BASIC.\n\n"
              "C'est Microsoft BASIC qui a permis à Bill Gates de devenir milliardaire. "
              "La phrase attribuée à Gates en 1981 est célèbre : « Plus de 640 Ko devrait "
              "suffire à quiconque » (en référence à la mémoire du PC).\n\n"
              "Microsoft BASIC a permis à des millions de personnes de créer leurs premiers "
              "programmes : jeux, utilitaires, outils de productivité.",
        ),
        LessonSection(
          title: "GW-BASIC : le BASIC des années 1980",
          content:
              "GW-BASIC (GWBASIC) était inclus dans MS-DOS et était le BASIC le plus utilisé "
              "dans les années 1980.\n\n"
              "Caractéristiques :\n"
              "- Numérotation de lignes obligatoire.\n"
              "- Exécution interprété (plus lent).\n"
              "- Support du BASIC Compaq étendu.\n"
              "- Commandes BASIC du BASIC Compaq.\n"
              "- Intégration avec MS-DOS.\n\n"
              "Exemple de code GW-BASIC :\n"
              "10 REM Programme GW-BASIC\n"
              "20 INPUT \"Votre nom : \"; N\$\n"
              "30 PRINT \"Bonjour, \"; N\$\n"
              "40 FOR I = 1 TO 10\n"
              "50 PRINT I; \" \";\n"
              "60 NEXT I\n"
              "70 END\n\n"
              "LeGW-BASIC utilisait des numéros de lignes (10, 20, 30...). "
              "C'est devenu un标准 pour une génération entière.",
        ),
        LessonSection(
          title: "L'héritage de Microsoft BASIC",
          content:
              "L'héritage de Microsoft BASIC est immense :\n"
              "1. Il a démocratisé la programmation.\n"
              "2. Il a lancé Microsoft, la plus grande entreprise informatique du monde.\n"
              "3. Il a formé des millions de programmeurs.\n"
              "4. Il a inspiré Visual Basic, puis VBA, puis VB.NET.\n"
              "5. Il a prouvé qu'un langage simple pouvait être rentable.\n\n"
              "Aujourd'hui, Microsoft continue d'utiliser Visual Basic pour les applications "
              "d'entreprise. L'esprit de BASIC est vivant dans de nombreux outils.",
          exercise:
              "Découvrez :\n"
              "1. Les premiers jeux créés avec GW-BASIC.\n"
              "2. La rivalité Microsoft/Apple dans les années 1980.\n"
              "3. Comment Bill Gates est devenu milliardaire grâce à BASIC.",
        ),
      ],
    ),
    Lesson(
      id: 'hist_03',
      title: "L'âge d'or des micro-ordinateurs",
      subtitle: "Commodore 64, ZX Spectrum et la révolution du jeu vidéo",
      level: 10,
      order: 3,
      category: "Histoire de BASIC",
      tags: const ['Commodore', 'ZX Spectrum', 'jeux', 'micro-ordinateurs'],
      sections: [
        LessonSection(
          title: "Le Commodore PET (1977)",
          content:
              "Le Commodore PET (Personal Electronic Transactor) était l'un des trois "
              "micro-ordinateurs emblématiques de 1977 (avec l'Apple II et le TRS-80).\n\n"
              "Caractéristiques :\n"
              "- Processeur MOS 6502 à 1 MHz.\n"
              "- 4 Ko de RAM (extensible à 32 Ko).\n"
              "- Clavier mécanique intégré.\n"
              "- Cassette pour le stockage.\n"
              "- BASIC intégré en ROM.\n\n"
              "Le Commodore PET incluait un interpréteur BASIC directement accessible "
              "à l'allumage. L'utilisateur voyait un écran vide et pouvait taper du code. "
              "C'était la promesse de BASIC réalisée : un ordinateur personnel avec BASIC intégré.",
        ),
        LessonSection(
          title: "Le Commodore 64 (1982)",
          content:
              "Le Commodore 64 (C64) est l'ordinateur personnel le plus vendu de tous les temps "
              "avec environ 17 millions d'unités.\n\n"
              "Caractéristiques révolutionnaires :\n"
              "- Processeur MOS 6510 à 1 MHz.\n"
              "- 64 Ko de RAM (d'où le nom !).\n"
              "- Puce graphique VIC-II avec 320×200 pixels.\n"
              "- Puce sonore SID avec 3 voies.\n"
              "- BASIC 2.0 intégré.\n"
              "- Prix : 595 dollars (très abordable).\n\n"
              "Le C64 a permis à des millions de personnes de créer leurs premiers programmes "
              "et jeux. De nombreux programmeurs professionnels ont commencé avec un C64.",
        ),
        LessonSection(
          title: "Le ZX Spectrum (1982)",
          content:
              "Le ZX Spectrum de Sinclair Research (Royaume-Uni) a démocratisé l'informatique "
              "en Europe.\n\n"
              "Caractéristiques :\n"
              "- Processeur Zilog Z80 à 3.5 MHz.\n"
              "- 48 Ko de RAM (16 Ko au départ).\n"
              "- Affichage en couleur (256×192 pixels).\n"
              "- BASIC Sinclair intégré.\n"
              "- Prix : 125 livres sterling (très abordable).\n\n"
              "Le ZX Spectrum est devenu extrêmement populaire au Royaume-Uni, en Espagne "
              "et dans d'autres pays européens. Des milliers de jeux et programmes ont été "
              "créés pour cette machine, souvent en BASIC.\n\n"
              "Le Sinclair BASIC avait une particularité : on pouvait dessiner des graphismes "
              "avec la commande PLOT et utiliser des sprites.",
        ),
        LessonSection(
          title: "L'époque des revues de BASIC",
          content:
              "Dans les années 1980, des dizaines de magazines publiaient du code BASIC :\n"
              "- Creative Computing (États-Unis)\n"
              "- BASIC Magazine (États-Unis)\n"
              "- Micro User (Royaume-Uni)\n"
              "- Jeux & Stratégie (France)\n"
              "- Micro Hebdo (France)\n\n"
              "Les lecteurs recopiaient les listings de BASIC page par page. "
              "C'était un rituel : passer des heures à taper du code, puis le corriger "
              "quand ça ne marchait pas.\n\n"
              "Beaucoup de programmeurs professionnels d'aujourd'hui ont commencé "
              "en recopiant des listings de magazines dans les années 1980.",
        ),
        LessonSection(
          title: "L'héritage des micro-ordinateurs",
          content:
              "Les micro-ordinateurs des années 1980 ont eu un impact culturel majeur :\n"
              "1. Ils ont démocratisé l'informatique.\n"
              "2. Ils ont créé une génération de programmeurs autodidactes.\n"
              "3. Ils ont lancé l'industrie du jeu vidéo.\n"
              "4. Ils ont montré que l'informatique pouvait être amusante.\n"
              "5. Ils ont inspiré des entreprises comme Apple, Microsoft et Google.\n\n"
              "Aujourd'hui, la rétrogaming et les demoscènes perpétuent cet héritage. "
              "Des émulateurs permettent de redécouvrir ces machines historiques.",
          exercise:
              "Explorez :\n"
              "1. Les différences entre le C64 et le ZX Spectrum.\n"
              "2. Les jeux emblématiques créés en BASIC.\n"
              "3. Les émulateurs disponibles pour revivre ces machines.",
        ),
      ],
    ),
    Lesson(
      id: 'hist_04',
      title: "QuickBASIC, QBasic et Visual Basic",
      subtitle: "L'évolution de BASIC vers la modernité",
      level: 10,
      order: 4,
      category: "Histoire de BASIC",
      tags: const ['QuickBASIC', 'QBasic', 'Visual Basic', 'compilateur'],
      sections: [
        LessonSection(
          title: "QuickBASIC (1985)",
          content:
              "QuickBASIC a été le premier vrai compilateur BASIC de Microsoft. "
              "Contrairement à GW-BASIC (interprété, lent), QuickBASIC compilait "
              "le code en exécutable natif, ce qui le rendait beaucoup plus rapide.\n\n"
              "Avantages révolutionnaires :\n"
              "- Compilation rapide.\n"
              "- Pas besoin de numéros de lignes.\n"
              "- Éditeur intégré avec coloration syntaxique.\n"
              "- Débogueur avec points d'arrêt.\n"
              "- Support des procédures (SUB, FUNCTION).\n"
              "- Création d'exécutables autonomes (.EXE).\n\n"
              "Les versions majeures : 1.0 (1985), 2.0 (1988), 4.0 (1988), 4.5 (1989).\n"
              "QuickBASIC 4.5 est encore utilisé par des nostalgiques aujourd'hui.",
        ),
        LessonSection(
          title: "QBasic (1991)",
          content:
              "QBasic est une version gratuite de QuickBASIC incluse dans MS-DOS 5.0 (1991). "
              "Il ne pouvait pas créer d'exécutables, mais il était idéal pour apprendre.\n\n"
              "Ce qui rendait QBasic spécial :\n"
              "1. Gratuit et inclus dans MS-DOS.\n"
              "2. Pas de numéros de lignes (contrairement à GW-BASIC).\n"
              "3. Coloration syntaxique.\n"
              "4. Aide en ligne intégrée.\n"
              "5. Exemple de jeu : NIBBLES.BAS (jeu de serpent).\n\n"
              "Beaucoup de programmeurs ont commencé avec QBasic dans les années 1990. "
              "C'était le BASIC parfait pour débuter : assez puissant pour apprendre, "
              "assez simple pour ne pas décourager.",
        ),
        LessonSection(
          title: "Visual Basic (1991)",
          content:
              "Visual Basic a révolutionné la programmation en introduisant la programmation "
              "visuelle (drag-and-drop) avec le langage BASIC.\n\n"
              "Concept révolutionnaire :\n"
              "1. Vous dessinez l'interface (formulaires, boutons, champs).\n"
              "2. Vous écrivez le code BASIC pour le comportement.\n"
              "3. Le compilateur crée un exécutable Windows.\n\n"
              "Exemple :\n"
              "Private Sub Button1_Click()\n"
              '    MsgBox "Bonjour " & TextBox1.Text\n'
              "End Sub\n\n"
              "VB a permis à des millions de personnes de créer des applications Windows "
              "professionnelles sans être des experts. C'était la promesse de BASIC "
              "étendue à l'interface graphique.",
        ),
        LessonSection(
          title: "L'impact de Visual Basic",
          content:
              "Visual Basic a eu un impact énorme :\n"
              "- Des millions d'applications Windows ont été créées avec VB.\n"
              "- Il est devenu le langage le plus utilisé pour les applications d'entreprise.\n"
              "- Il a inspiré VBA (Visual Basic for Applications) dans Excel, Word, Access.\n"
              "- Il a lancé la mode de la programmation RAD (Rapid Application Development).\n"
              "- Il a prouvé qu'un langage « simple » pouvait être professionnel.\n\n"
              "Microsoft a continué avec VB.NET (2001), qui est devenu un vrai langage "
              "orienté objet, perdant un peu de la simplicité originale mais gagnant "
              "en puissance.",
        ),
        LessonSection(
          title: "L'héritage de ces versions",
          content:
              "QuickBASIC/QBasic/Visual Basic ont laissé un héritage durable :\n"
              "1. La coloration syntaxique est devenue un standard.\n"
              "2. Les débogueurs intégrés sont dans tous les éditeurs modernes.\n"
              "3. La programmation visuelle a inspiré des outils comme Delphi et Lazarus.\n"
              "4. VBA est encore utilisé aujourd'hui dans les entreprises.\n"
              "5. QBasic reste un excellent outil d'apprentissage.\n\n"
              "FreeBASIC, créé en 2004, perpétue cet héritage en offrant un BASIC moderne, "
              "gratuit et open source, compatible avec la syntaxe QuickBASIC.",
          exercise:
              "Découvrez :\n"
              "1. Les différences entre GW-BASIC et QBasic.\n"
              "2. Les jeux créés avec QBasic (NIBBLES.BAS, GORILLA.BAS).\n"
              "3. Comment créer une application simple avec Visual Basic.",
        ),
      ],
    ),
    Lesson(
      id: 'hist_05',
      title: "FreeBASIC et BASIC moderne",
      subtitle: "Le BASIC open source qui perpétue la tradition",
      level: 10,
      order: 5,
      category: "Histoire de BASIC",
      tags: const ['FreeBASIC', 'open source', 'moderne', 'QBasic'],
      sections: [
        LessonSection(
          title: "FreeBASIC : un BASIC pour le 21e siècle",
          content:
              "FreeBASIC est un compilateur BASIC gratuit et open source, créé en 2004 "
              "par Andre Vicent. Il est inspiré de QuickBASIC mais ajoute de nombreuses "
              "fonctionnalités modernes.\n\n"
              "Caractéristiques :\n"
              "- Syntaxe compatible avec QuickBASIC.\n"
              "- Compilation en exécutable natif rapide.\n"
              "- Support de la POO (classes, héritage).\n"
              "- Pointeurs et manipulation mémoire avancée.\n"
              "- Graphique (SDL, OpenGL).\n"
              "- Multiplateforme (Windows, Linux, DOS).\n"
              "- Complètement gratuit et open source.\n\n"
              "FreeBASIC est idéal pour ceux qui veulent un BASIC moderne "
              "tout en gardant la simplicité de QuickBASIC.",
        ),
        LessonSection(
          title: "Comparaison avec d'autres BASIC modernes",
          content:
              "FreeBASIC vs QBasic :\n"
              "- FreeBASIC compile (rapide), QBasic interprète (lent).\n"
              "- FreeBASIC a plus de fonctionnalités.\n"
              "- QBasic est plus simple pour débuter.\n\n"
              "FreeBASIC vs Visual Basic .NET :\n"
              "- FreeBASIC est gratuit et open source.\n"
              "- VB.NET est orienté objet complet.\n"
              "- FreeBASIC est plus proche de QuickBASIC.\n\n"
              "FreeBASIC vs Gambas (BASIC pour Linux) :\n"
              "- FreeBASIC compile en natif.\n"
              "- Gambas est interprété et concentré sur Linux.\n"
              "- Les deux sont gratuits.\n\n"
              "Le choix dépend de vos besoins et de votre plateforme.",
        ),
        LessonSection(
          title: "Exemples de code FreeBASIC moderne",
          content:
              "' Programme FreeBASIC moderne\n"
              "#INCLUDE \"fbgfx.bi\"\n\n"
              "TYPE Point\n"
              "    x AS SINGLE\n"
              "    y AS SINGLE\n"
              "END TYPE\n\n"
              "FUNCTION Distance(a AS Point, b AS Point) AS SINGLE\n"
              "    Distance = SQR((b.x - a.x) ^ 2 + (b.y - a.y) ^ 2)\n"
              "END FUNCTION\n\n"
              "DIM p1 AS Point\n"
              "DIM p2 AS Point\n"
              "p1.x = 0 : p1.y = 0\n"
              "p2.x = 3 : p2.y = 4\n\n"
              'PRINT "Distance : "; Distance(p1, p2)  \' affiche 5\n\n'
              "Ce code est du BASIC moderne avec TYPE, FUNCTION, et des types personnalisés.",
        ),
        LessonSection(
          title: "La communauté FreeBASIC",
          content:
              "FreeBASIC possède une communauté active :\n"
              "- Forum officiel : fbcommunity.net\n"
              "- Documentation complète.\n"
              "- De nombreux exemples et tutoriels.\n"
              "- Projets open source.\n"
              "- Compétitions de programmation.\n\n"
              "La communauté a créé des bibliothèques pour :\n"
              "- Le graphisme 2D et 3D.\n"
              "- Le son et la musique.\n"
              "- Les réseaux.\n"
              "- Les bases de données.\n"
              "- L'interface graphique.\n\n"
              "FreeBASIC est vivant et continue à évoluer.",
        ),
        LessonSection(
          title: "L'avenir de BASIC",
          content:
              "BASIC a traversé les décennies et reste pertinent :\n"
              "1. Il est encore enseigné dans des milliers d'écoles.\n"
              "2. VBA est utilisé quotidiennement dans les entreprises.\n"
              "3. FreeBASIC continue à se développer.\n"
              "4. La rétroprogrammation maintient l'intérêt pour les BASIC historiques.\n"
              "5. L'intelligence artificielle génère du code BASIC.\n\n"
              "BASIC n'est pas mort. Il a évolué et trouvé sa place dans différents domaines. "
              "Sa philosophie originale — rendre la programmation accessible — reste "
              "d'une actualité brûlante à l'ère du code et de l'IA.\n\n"
              "Comme le disait John Kemeny : « Un ordinateur sans BASIC, "
              "c'est comme une voiture sans volant. »",
          exercise:
              "Explorez :\n"
              "1. Téléchargez et installez FreeBASIC.\n"
              "2. Rejoignez la communauté FreeBASIC.\n"
              "3. Créez un projet avec FreeBASIC en utilisant les fonctionnalités modernes.",
        ),
      ],
    ),
  ];
}
