import '../../models/lesson.dart';

List<Lesson> getAdvancedLessons() {
  return [
    Lesson(
      id: 'adv_01',
      title: "Types de données avancés",
      subtitle: "INTEGER, LONG, SINGLE, DOUBLE et choix du bon type",
      level: 9,
      order: 1,
      category: "BASIC avancé",
      tags: const ['types', 'INTEGER', 'LONG', 'SINGLE', 'DOUBLE'],
      sections: [
        LessonSection(
          title: "Les types numériques en détail",
          content:
              "BASIC propose plusieurs types numériques pour optimiser la mémoire et la précision :\n\n"
              "INTEGER (16 bits) : -32 768 à 32 767\n"
              "  DIM age AS INTEGER\n"
              "  age = 25\n\n"
              "LONG (32 bits) : -2 147 483 648 à 2 147 483 647\n"
              "  DIM population AS LONG\n"
              "  population = 67000000\n\n"
              "SINGLE (32 bits flottant) : ~7 chiffres de précision\n"
              "  DIM prix AS SINGLE\n"
              "  prix = 19.99\n\n"
              "DOUBLE (64 bits flottant) : ~15 chiffres de précision\n"
              "  DIM distance AS DOUBLE\n"
              "  distance = 384400000.0\n\n"
              "Choisissez le type selon vos besoins : INTEGER pour les petits nombres, "
              "DOUBLE pour la haute précision.",
        ),
        LessonSection(
          title: "Types de chaînes",
          content:
              "STRING : chaîne de longueur variable.\n"
              "  DIM nom AS STRING\n"
              '  nom = "Alice"\n\n'
              "STRING * n : chaîne de longueur fixe.\n"
              "  DIM code AS STRING * 5\n"
              '  code = "ABC"  \' stocke "ABC  " (5 caractères)\n\n'
              "Les chaînes à longueur fixe sont utiles dans les enregistrements (TYPE) "
              "car elles garantissent une taille constante.\n\n"
              "ATTENTION : si vous assignez une chaîne plus longue que la taille fixe, "
              "elle est tronquée : \"ABCDE12345\" dans STRING * 5 → \"ABCDE\".",
        ),
        LessonSection(
          title: "Les ENUM : des constantes nommées",
          content:
              "ENUM permet de créer des énumérations (listes de valeurs nommées) :\n\n"
              "ENUM JourSemaine\n"
              "    Lundi = 1\n"
              "    Mardi = 2\n"
              "    Mercredi = 3\n"
              "    Jeudi = 4\n"
              "    Vendredi = 5\n"
              "    Samedi = 6\n"
              "    Dimanche = 7\n"
              "END ENUM\n\n"
              "DIM aujourd_hui AS INTEGER\n"
              "aujourd_hui = 3  ' Mercredi\n\n"
              "SELECT CASE aujourd_hui\n"
              "    CASE JourSemaine.Samedi, JourSemaine.Dimanche\n"
              '        PRINT "C\'est le week-end !"\n'
              "    CASE ELSE\n"
              '        PRINT "Jour de travail"\n'
              "END SELECT\n\n"
              "Les ENUM rendent le code plus lisible : Mercredi est plus clair que 3.\n\n"
              "Attention : ENUM est propre à FreeBASIC. Compilez cet exemple sans l'option -lang qb.",
        ),
        LessonSection(
          title: "Structures (TYPE) avancées",
          content:
              "TYPE Point\n"
              "    x AS DOUBLE\n"
              "    y AS DOUBLE\n"
              "END TYPE\n\n"
              "TYPE Rectangle\n"
              "    coin1 AS Point\n"
              "    coin2 AS Point\n"
              "END TYPE\n\n"
              "DIM r AS Rectangle\n"
              "r.coin1.x = 0\n"
              "r.coin1.y = 0\n"
              "r.coin2.x = 10\n"
              "r.coin2.y = 5\n\n"
              "FUNCTION AireRectangle(r AS Rectangle)\n"
              "    AireRectangle = ABS(r.coin2.x - r.coin1.x) * ABS(r.coin2.y - r.coin1.y)\n"
              "END FUNCTION\n\n"
              "Les structures permettent de modéliser des objets du monde réel "
              "de manière élégante et organisée.",
        ),
        LessonSection(
          title: "Erreurs avec les types",
          content:
              "1. Overflow : dépasser la plage d'un type.\n"
              "   DIM x AS INTEGER\n"
              "   x = 40000  → ERREUR (max 32767)\n"
              "   Solution : utiliser LONG.\n\n"
              "2. Perte de précision :\n"
              "   SINGLE ne garde que 7 chiffres significatifs.\n"
              "   Pour de la précision, utilisez DOUBLE.\n\n"
              "3. Mélanger types dans un calcul :\n"
              "   BASIC convertit automatiquement, mais vérifiez les résultats.\n\n"
              "4. Chaîne fixe trop courte :\n"
              "   STRING * 3 pour stocker \"Bonjour\" → tronqué à \"Bon\".",
          exercise:
              "Créez un programme qui :\n"
              "1. Utilise des TYPE pour modéliser un élève (nom, notes, moyenne).\n"
              "2. Compare les précisions SINGLE et DOUBLE avec de grands nombres.\n"
              "3. Utilise des ENUM pour un jeu de cartes.",
        ),
      ],
    ),
    Lesson(
      id: 'adv_02',
      title: "La récursion",
      subtitle: "Des fonctions qui s'appellent elles-mêmes",
      level: 9,
      order: 2,
      category: "BASIC avancé",
      tags: const ['récursion', 'fonction récursive', 'factorielle'],
      sections: [
        LessonSection(
          title: "Qu'est-ce que la récursion ?",
          content:
              "La récursion, c'est quand une fonction s'appelle elle-même. C'est comme "
              "des poupées russes : chaque poupée contient une plus petite version d'elle-même.\n\n"
              "Pour que la récursion fonctionne, il faut :\n"
              "1. Un cas de base : la condition d'arrêt (la plus petite poupée).\n"
              "2. Un cas récursif : la fonction s'appelle avec un problème plus petit.\n\n"
              "Exemple : le facteuriel.\n"
              "0! = 1 (cas de base)\n"
              "n! = n × (n-1)! (cas récursif)\n"
              "5! = 5 × 4! = 5 × 4 × 3! = 5 × 4 × 3 × 2! = 5 × 4 × 3 × 2 × 1! = 120",
        ),
        LessonSection(
          title: "Factorielle récursif",
          content:
              "FUNCTION Factoriel(n)\n"
              "    IF n <= 1 THEN\n"
              "        Factoriel = 1  ' cas de base\n"
              "    ELSE\n"
              "        Factoriel = n * Factoriel(n - 1)  ' cas récursif\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "PRINT Factoriel(5)  ' affiche 120\n"
              "PRINT Factoriel(10) ' affiche 3628800\n\n"
              "Trace d'exécution pour Factoriel(5) :\n"
              "Factoriel(5) = 5 * Factoriel(4)\n"
              "  Factoriel(4) = 4 * Factoriel(3)\n"
              "    Factoriel(3) = 3 * Factoriel(2)\n"
              "      Factoriel(2) = 2 * Factoriel(1)\n"
              "        Factoriel(1) = 1 (cas de base)\n"
              "      → 2 * 1 = 2\n"
              "    → 3 * 2 = 6\n"
              "  → 4 * 6 = 24\n"
              "→ 5 * 24 = 120",
        ),
        LessonSection(
          title: "Fibonacci récursif",
          content:
              "La suite de Fibonacci : 0, 1, 1, 2, 3, 5, 8, 13, 21, ...\n"
              "Chaque nombre est la somme des deux précédents.\n\n"
              "FUNCTION Fibonacci(n)\n"
              "    IF n <= 0 THEN\n"
              "        Fibonacci = 0\n"
              "    ELSEIF n = 1 THEN\n"
              "        Fibonacci = 1\n"
              "    ELSE\n"
              "        Fibonacci = Fibonacci(n - 1) + Fibonacci(n - 2)\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "FOR i = 0 TO 10\n"
              '    PRINT "F("; i; ") = "; Fibonacci(i)\n'
              "NEXT i\n\n"
              "⚠ Attention : cette version récursive est élégante mais LENTE "
              "pour de grands nombres (elle recalcule les mêmes valeurs). "
              "En BASIC avancé, on utilise la mémorisation (memoization) ou une boucle.",
        ),
        LessonSection(
          title: "Quand utiliser la récursion",
          content:
              "La récursion est idéale pour :\n"
              "1. Les problèmes naturellement récursifs (factoriel, Fibonacci, arbres).\n"
              "2. Le parcours de structures hiérarchiques (dossiers, arbres).\n"
              "3. Les algorithmes de tri rapide (quicksort).\n\n"
              "MAIS la récursion a des limites :\n"
              "1. Chaque appel consomme de la mémoire (pile d'appels).\n"
              "2. Trop de récursions = débordement de pile (stack overflow).\n"
              "3. Souvent plus lent qu'une boucle pour des problèmes simples.\n\n"
              "Règle : si une boucle FOR fait le travail, utilisez une boucle. "
              "Si le problème est naturellement récursif, la récursion est plus élégante.",
        ),
        LessonSection(
          title: "Récursion et boucles : comparaison",
          content:
              "' Factoriel avec boucle (plus efficace)\n"
              "FUNCTION FactorielBoucle(n)\n"
              "    resultat = 1\n"
              "    FOR i = 2 TO n\n"
              "        resultat = resultat * i\n"
              "    NEXT i\n"
              "    FactorielBoucle = resultat\n"
              "END FUNCTION\n\n"
              "' Factoriel récursif (plus élégant)\n"
              "FUNCTION FactorielRecursif(n)\n"
              "    IF n <= 1 THEN\n"
              "        FactorielRecursif = 1\n"
              "    ELSE\n"
              "        FactorielRecursif = n * FactorielRecursif(n - 1)\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "Les deux donnent le même résultat. La boucle est plus efficace en mémoire. "
              "La récursion est plus proche de la définition mathématique.",
          commonMistakes:
              "- Oublier le cas de base → boucle infinie et débordement de pile.\n"
              "- Récursion trop profonde → dépassement de la pile mémoire.\n"
              "- Utiliser la récursion pour un problème simple qui utilise une boucle.",
          exercise:
              "Créez des fonctions récursives qui :\n"
              "1. Calculent x^n (puissance).\n"
              "2. Calculent le PGCD de deux nombres.\n"
              "3. Inversent une chaîne de caractères.\n"
              "4. Vérifient si un mot est un palindrome.",
        ),
      ],
    ),
    Lesson(
      id: 'adv_03',
      title: "Concepts de POO",
      subtitle: "Découvrez la programmation orientée objet avec BASIC",
      level: 9,
      order: 3,
      category: "BASIC avancé",
      tags: const ['POO', 'objets', 'classes', 'encapsulation'],
      sections: [
        LessonSection(
          title: "Qu'est-ce que la POO ?",
          content:
              "La programmation orientée objet (POO) est un paradigme où l'on modélise "
              "le monde réel avec des objets. Chaque objet a :\n"
              "- Des propriétés (attributs) : ses caractéristiques.\n"
              "- Des méthodes (actions) : ce qu'il peut faire.\n\n"
              "Analogie : un chien.\n"
              "- Propriétés : nom, race, âge, couleur.\n"
              "- Méthodes : aboyer, manger, dormir.\n\n"
              "En BASIC, on utilise les TYPE pour créer des structures similaires "
              "aux objets, et les SUB/FUNCTION pour les méthodes.",
        ),
        LessonSection(
          title: "Simuler des objets avec TYPE",
          content:
              "TYPE Voiture\n"
              "    marque AS STRING * 20\n"
              "    modele AS STRING * 20\n"
              "    annee AS INTEGER\n"
              "    kilometrage AS LONG\n"
              "    vitesse AS INTEGER\n"
              "END TYPE\n\n"
              "SUB Accelerer(v AS Voiture, increment AS INTEGER)\n"
              "    v.vitesse = v.vitesse + increment\n"
              "    IF v.vitesse > 200 THEN v.vitesse = 200\n"
              "END SUB\n\n"
              "SUB Freiner(v AS Voiture, decrement AS INTEGER)\n"
              "    v.vitesse = v.vitesse - decrement\n"
              "    IF v.vitesse < 0 THEN v.vitesse = 0\n"
              "END SUB\n\n"
              "FUNCTION AfficherStatut\$(v AS Voiture)\n"
              '    AfficherStatut\$ = v.marque + " " + v.modele + " - " + STR\$(v.vitesse) + " km/h"\n'
              "END FUNCTION\n\n"
              "DIM maVoiture AS Voiture\n"
              "maVoiture.marque = \"Tesla\"\n"
              "maVoiture.modele = \"Model 3\"\n"
              "maVoiture.annee = 2024\n"
              "maVoiture.vitesse = 0\n\n"
              "CALL Accelerer(maVoiture, 50)\n"
              'PRINT AfficherStatut\$(maVoiture)  \' affiche "Tesla Model 3 - 50 km/h"',
        ),
        LessonSection(
          title: "Encapsulation : protéger les données",
          content:
              "L'encapsulation signifie cacher les détails internes et n'exposer "
              "que l'interface nécessaire.\n\n"
              "Au lieu de modifier directement v.vitesse, on utilise des SUB :\n"
              "CALL Accelerer(maVoiture, 30)  ' contrôle la vitesse maximale\n\n"
              "Avantages :\n"
              "1. On ne peut pas mettre une vitesse négative.\n"
              "2. La logique de contrôle est centralisée.\n"
              "3. On peut changer l'implémentation sans casser le code client.\n\n"
              "C'est le principe du « boîte noire » : l'utilisateur sait ce que "
              "le programme fait, mais pas comment.",
        ),
        LessonSection(
          title: "Héritage : étendre un objet",
          content:
              "L'héritage permet de créer un nouvel objet basé sur un existant.\n\n"
              "TYPE Vehicule\n"
              "    marque AS STRING * 20\n"
              "    vitesse AS INTEGER\n"
              "END TYPE\n\n"
              "TYPE Moto\n"
              "    vehicule AS Vehicule  ' hérite des propriétés\n"
              "    cylindree AS INTEGER\n"
              "    a_floque AS INTEGER   ' propriété spécifique\n"
              "END TYPE\n\n"
              "DIM maMoto AS Moto\n"
              "maMoto.vehicule.marque = \"Honda\"\n"
              "maMoto.vehicule.vitesse = 0\n"
              "maMoto.cylindree = 600\n"
              "maMoto.a_floque = 1\n\n"
              "En BASIC, l'héritage est simulé avec des types imbriqués. "
              "C'est moins propre qu'en langage POO natif, mais le concept est le même.",
        ),
        LessonSection(
          title: "Limites de la POO en BASIC",
          content:
              "BASIC n'est pas un langage POO natif. Il manque :\n"
              "- Les classes avec constructeurs.\n"
              "- L'héritage multiple.\n"
              "- Le polymorphisme.\n"
              "- Les interfaces.\n\n"
              "Cependant, les principes de la POO restent valables :\n"
              "1. Modéliser avec des TYPE.\n"
              "2. Encapsuler avec des SUB/FUNCTION.\n"
              "3. Documenter les relations entre les types.\n\n"
              "Pour de la POO complète, envisagez FreeBASIC qui supporte les classes.",
          commonMistakes:
              "- Modifier directement les propriétés au lieu d'utiliser des SUB.\n"
              "- Créer des types trop complexes (préférez la composition).\n"
              "- Utiliser la POO pour des problèmes simples (une boucle suffit).",
          exercise:
              "Créez un programme avec :\n"
              "1. Un TYPE Jeu avec des propriétés (score, niveau, vie) et des méthodes.\n"
              "2. Un TYPE CompteBancaire avec dépôt, retrait, et consultation.\n"
              "3. Un système d'héritage pour différents types de véhicules.",
        ),
      ],
    ),
    Lesson(
      id: 'adv_04',
      title: "Programmation avancée",
      subtitle: "Modules, bibliothèques, arguments CLI et mémoire",
      level: 9,
      order: 4,
      category: "BASIC avancé",
      tags: const ['modules', 'bibliothèques', 'CLI', 'mémoire'],
      sections: [
        LessonSection(
          title: "Organiser le code en modules",
          content:
              "Un module est un fichier contenant des SUB, FUNCTION et TYPE "
              "qui peuvent être importés dans d'autres programmes.\n\n"
              "En FreeBASIC, on utilise les instructions EXTERN et DECLARE :\n\n"
              "' Fichier : math_utils.bas\n"
              "FUNCTION Carre(x AS DOUBLE) AS DOUBLE\n"
              "    Carre = x * x\n"
              "END FUNCTION\n\n"
              "FUNCTION Cube(x AS DOUBLE) AS DOUBLE\n"
              "    Cube = x * x * x\n"
              "END FUNCTION\n\n"
              "' Fichier : programme.bas\n"
              "#INCLUDE \"math_utils.bas\"\n\n"
              'PRINT Carre(5)   \' affiche 25\n'
              'PRINT Cube(3)    \' affiche 27\n\n'
              "Les modules permettent de réutiliser du code entre plusieurs programmes.",
        ),
        LessonSection(
          title: "Créer une bibliothèque",
          content:
              "Une bibliothèque regroupe des fonctions utiles réutilisables.\n\n"
              "' Fichier : strings.bas\n"
              "FUNCTION EstVoyelle(c AS STRING) AS INTEGER\n"
              "    c = UCASE\$(c)\n"
              "    IF c = \"A\" OR c = \"E\" OR c = \"I\" OR c = \"O\" OR c = \"U\" THEN\n"
              "        EstVoyelle = 1\n"
              "    ELSE\n"
              "        EstVoyelle = 0\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "FUNCTION CompterVoyelles(texte AS STRING) AS INTEGER\n"
              "    compteur = 0\n"
              "    FOR i = 1 TO LEN(texte)\n"
              "        IF EstVoyelle(MID\$(texte, i, 1)) THEN compteur = compteur + 1\n"
              "    NEXT i\n"
              "    CompterVoyelles = compteur\n"
              "END FUNCTION\n\n"
              "On inclut cette bibliothèque dans n'importe quel programme :\n"
              "#INCLUDE \"strings.bas\"\n"
              'PRINT CompterVoyelles("Bonjour")  \' affiche 3',
        ),
        LessonSection(
          title: "Arguments de ligne de commande (CLI)",
          content:
              "On peut passer des arguments au programme lors de l'exécution :\n\n"
              "' programme.bas\n"
              "IF COMMAND\$ <> \"\" THEN\n"
              '    PRINT "Argument : "; COMMAND\$\n'
              'ELSE\n'
              '    PRINT "Aucun argument"\n'
              "END IF\n\n"
              "Exécution : programme.bas hello\n"
              "→ Argument : hello\n\n"
              "Pour plusieurs arguments, on peut les séparer :\n"
              "args\$ = COMMAND\$\n"
              "IF INSTR(args\$, \" \") > 0 THEN\n"
              "    arg1\$ = LEFT\$(args\$, INSTR(args\$, \" \") - 1)\n"
              "    arg2\$ = MID\$(args\$, INSTR(args\$, \" \") + 1)\n"
              "END IF\n\n"
              "Les arguments CLI sont utiles pour :\n"
              "- Spécifier un fichier à ouvrir.\n"
              "- Activer un mode verbose.\n"
              "- Passer des paramètres de configuration.",
        ),
        LessonSection(
          title: "Gestion de la mémoire",
          content:
              "BASIC gère la mémoire automatiquement, mais on peut avoir besoin "
              "de contrôler pour des programmes complexes.\n\n"
              "DIM pour allouer :\n"
              "DIM grand_tableau(1000000)  ' alloue beaucoup de mémoire\n\n"
              "ERASE pour libérer :\n"
              "ERASE grand_tableau  ' libère la mémoire\n\n"
              "Variables statiques (conservées entre les appels) :\n"
              "STATIC compteur\n"
              "compteur = compteur + 1\n\n"
              "Pointeurs (FREEBASIC uniquement) :\n"
              "DIM x AS INTEGER\n"
              "DIM ptr_x AS INTEGER PTR\n"
              "ptr_x = @x  ' adresse de x\n"
              "*ptr_x = 42 ' modifie x via le pointeur\n\n"
              "Compilez cet exemple sans l'option -lang qb. "
              "Les pointeurs sont avancés et dangereux. Utilisez-les avec précaution.",
        ),
        LessonSection(
          title: "Exemple : outil en ligne de commande",
          content:
              "' compteur.bas - Compte les lignes d'un fichier\n\n"
              "IF COMMAND\$ = \"\" THEN\n"
              '    PRINT "Usage : compteur <fichier>"\n'
              "    SYSTEM\n"
              "END IF\n\n"
              "fichier\$ = COMMAND\$\n\n"
              "OPEN fichier\$ FOR INPUT AS #1\n"
              "nb_lignes = 0\n"
              "WHILE NOT EOF(1)\n"
              "    LINE INPUT #1, ligne\$\n"
              "    nb_lignes = nb_lignes + 1\n"
              "WEND\n"
              "CLOSE #1\n\n"
              'PRINT "Nombre de lignes : "; nb_lignes\n\n'
              "Si le fichier n'existe pas, OPEN échoue : vérifiez son nom.\n\n"
              "Ce petit outil montre comment créer des programmes pratiques "
              "qui s'intègrent dans un environnement système.",
        ),
        LessonSection(
          title: "Erreurs courantes en BASIC avancé",
          content:
              "1. Inclure un fichier deux fois :\n"
              "   #INCLUDE peut créer des conflits de définitions.\n\n"
              "2. Pointeurs invalides :\n"
              "   Un pointeur vers une variable libérée → crash.\n\n"
              "3. Débordement de pile avec la récursion :\n"
              "   Limitez la profondeur de récursion.\n\n"
              "4. Mauvaise gestion de la mémoire :\n"
              "   Oublier ERASE pour les gros tableaux temporaires.\n\n"
              "5. Arguments CLI non vérifiés :\n"
              "   Toujours vérifier que COMMAND\$ n'est pas vide avant de l'utiliser.",
          exercise:
              "Créez :\n"
              "1. Une bibliothèque de fonctions mathématiques réutilisable.\n"
              "2. Un programme qui accepte des arguments CLI.\n"
              "3. Un système de gestion de mémoire avec de grands tableaux.",
        ),
      ],
    ),
  ];
}
