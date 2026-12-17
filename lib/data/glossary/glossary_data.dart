import '../../models/glossary_term.dart';

List<GlossaryTerm> getAllGlossaryTerms() {
  return [
    GlossaryTerm(
      term: 'Algorithme',
      definition: 'Une suite finie et ordonnée d\'instructions ou d\'étapes permettant de résoudre un problème ou d\'accomplir une tâche spécifique. C\'est la base de toute programmation.',
      example: 'Un algorithme de tri : 1) Comparer deux éléments, 2) Échanger si nécessaire, 3) Répéter jusqu\'à ce que tout soit trié.',
    ),
    GlossaryTerm(
      term: 'Argument',
      definition: 'Une valeur passée à une fonction ou une procédure lors de son appel. Les arguments remplacent les paramètres définis dans la signature de la fonction.',
      example: 'Dans PRINT "Bonjour", la chaîne "Bonjour" est un argument de la fonction PRINT.',
    ),
    GlossaryTerm(
      term: 'Arithmétique',
      definition: 'Branche des mathématiques qui traite des nombres et des opérations sur eux (addition, soustraction, multiplication, division). En programmation, les opérateurs arithmétiques sont +, -, *, /, \\, MOD.',
      example: '15 MOD 4 donne 3 (le reste de la division euclidienne).',
    ),
    GlossaryTerm(
      term: 'Assembly',
      definition: 'Langage de programmation de bas niveau qui utilise des mnémoniques pour représenter les instructions machine. Chaque instruction correspond directement à une opération du processeur.',
      example: 'MOV AX, 1 — déplace la valeur 1 dans le registre AX.',
    ),
    GlossaryTerm(
      term: 'Assembleur',
      definition: 'Le programme qui convertit le code assembly (langage mnémonique) en code machine binaire exécutable. Également le nom donné au langage assembly lui-même en français.',
      example: 'L\'assembleur NASM convertit le code source .asm en fichier objet .o.',
    ),
    GlossaryTerm(
      term: 'Attribution',
      definition: 'L\'action d\'assigner une valeur à une variable. C\'est l\'une des opérations fondamentales en programmation. Utilise l\'opérateur = ou l\'instruction LET.',
      example: 'x = 42 — attribue la valeur 42 à la variable x.',
    ),
    GlossaryTerm(
      term: 'Bibliothèque',
      definition: 'Un ensemble de fonctions, procédures et données pré-écrites et réutilisables. Les bibliothèques permettent de ne pas réinventer la roue et de partager du code.',
      example: 'La bibliothèque graphique de QB64 permet de dessiner sans gérer les détails bas niveau.',
    ),
    GlossaryTerm(
      term: 'Bit',
      definition: 'La plus petite unité de données informatique. Un bit peut avoir deux valeurs : 0 ou 1. Huit bits forment un octet (byte).',
      example: 'Le nombre binaire 1010 contient 4 bits.',
    ),
    GlossaryTerm(
      term: 'Booléen',
      definition: 'Un type de données qui ne peut avoir que deux valeurs : VRAI (True) ou FAUX (False). Nommé d\'après le mathématicien George Boole.',
      example: 'IF x > 5 THEN... — l\'expression x > 5 retourne une valeur booléenne.',
    ),
    GlossaryTerm(
      term: 'Boucle',
      definition: 'Une structure de contrôle qui répète un bloc de code plusieurs fois. Les principales boucles en BASIC sont FOR...NEXT, DO...LOOP, WHILE...WEND.',
      example: 'FOR i = 1 TO 10 : PRINT i : NEXT — affiche les nombres de 1 à 10.',
    ),
    GlossaryTerm(
      term: 'Byte',
      definition: 'Une unité de données composée de 8 bits. Un octet peut représenter les valeurs de 0 à 255. C\'est l\'unité de base de la mémoire.',
      example: 'Un caractère ASCII utilise 1 byte. "Bonjour" utilise 7 bytes.',
    ),
    GlossaryTerm(
      term: 'Compilation',
      definition: 'Le processus de conversion du code source (lisible par l\'humain) en code machine (exécutable par l\'ordinateur). Le programme produit s\'appelle un exécutable.',
      example: 'fbc -o mon_programme mon_programme.bas — compile le code BASIC en exécutable.',
    ),
    GlossaryTerm(
      term: 'Compilateur',
      definition: 'Un programme qui traduit le code source écrit dans un langage de haut niveau en code machine ou en code intermédiaire. Exemples : GCC, fbc, qb64.',
      example: 'FreeBASIC (fbc) est le compilateur utilisé pour compiler le code BASIC.',
    ),
    GlossaryTerm(
      term: 'Constante',
      definition: 'Une valeur qui ne change pas au cours de l\'exécution du programme. Elle est définie une fois et reste identique. En BASIC, on utilise CONST.',
      example: 'CONST PI = 3.14159 — PI ne peut plus être modifiée après cette définition.',
    ),
    GlossaryTerm(
      term: 'Variable',
      definition: 'Un espace mémoire nommé qui stocke une valeur pouvant changer pendant l\'exécution du programme. Le nom identifie la variable, le type définit la nature des données.',
      example: 'age = 25 — age est une variable contenant la valeur 25.',
    ),
    GlossaryTerm(
      term: 'Débogage',
      definition: 'Le processus de recherche et correction des erreurs (bugs) dans un programme. Comprend l\'utilisation de points d\'arrêt, le traçage pas à pas et l\'examen des variables.',
      example: 'Utiliser TRON en BASIC pour activer le traçage et voir chaque ligne exécutée.',
    ),
    GlossaryTerm(
      term: 'Debug',
      definition: 'Terme anglais pour "débogage". Désigne à la fois le processus de recherche d\'erreurs et les outils utilisés (débogueur, points d\'arrêt, etc.).',
      example: 'Le mode debug de QB64 permet d\'exécuter le programme pas à pas.',
    ),
    GlossaryTerm(
      term: 'Debuggage',
      definition: 'Variante française du terme "débogage". Désigne le processus de recherche et élimination des erreurs dans un programme informatique.',
      example: 'Le debuggage consiste à identifier l\'origine des bugs et à les corriger.',
    ),
    GlossaryTerm(
      term: 'Éditeur',
      definition: 'Un logiciel permettant de créer et modifier du code source. Il offre des fonctionnalités comme la coloration syntaxique, l\'autocomplétion et la gestion de fichiers.',
      example: 'QB64 possède un éditeur intégré avec coloration syntaxique pour le BASIC.',
    ),
    GlossaryTerm(
      term: 'Fonction',
      definition: 'Un bloc de code réutilisable qui prend des paramètres en entrée, effectue un traitement et retourne une valeur. Les fonctions évitent la répétition de code.',
      example: 'FUNCTION Carree(x) = x * x — une fonction qui retourne le carré de x.',
    ),
    GlossaryTerm(
      term: 'IDE',
      definition: 'Environnement de Développement Intégré (Integrated Development Environment). Un logiciel combinant éditeur, compilateur, débogueur et outils de build.',
      example: 'QB64 est un IDE pour le BASIC avec éditeur, compilateur et débogueur intégrés.',
    ),
    GlossaryTerm(
      term: 'Interpréteur',
      definition: 'Un programme qui exécute le code source ligne par ligne, sans compilation préalable. Plus lent qu\'un compilateur mais permet un développement plus rapide.',
      example: 'L\'interpréteur BASIC vintage exécute chaque instruction au fur et à mesure.',
    ),
    GlossaryTerm(
      term: 'Mémoire',
      definition: 'Le composant de l\'ordinateur qui stocke temporairement les données et les instructions pendant l\'exécution du programme. Comprend la RAM (volatile) et le stockage (permanent).',
      example: 'Les variables sont stockées en mémoire RAM pendant l\'exécution du programme.',
    ),
    GlossaryTerm(
      term: 'Paramètre',
      definition: 'Une variable listed dans la définition d\'une fonction ou procédure qui reçoit une valeur lors de l\'appel. Différent de l\'argument qui est la valeur passée.',
      example: 'Dans FUNCTION addition(a, b), a et b sont des paramètres.',
    ),
    GlossaryTerm(
      term: 'Syntaxe',
      definition: 'L\'ensemble des règles qui régissent la structure et la forme correcte du code dans un langage de programmation. Une erreur de syntaxe empêche la compilation.',
      example: 'En BASIC, chaque instruction IF doit se terminer par END IF en syntaxe multi-ligne.',
    ),
    GlossaryTerm(
      term: 'Portée',
      definition: 'La zone du programme dans laquelle une variable est accessible et visible. La portée détermine où une variable peut être lue ou modifiée.',
      example: 'Une variable déclarée dans une fonction n\'est accessible que dans cette fonction.',
    ),
    GlossaryTerm(
      term: 'Portée globale',
      definition: 'La portée d\'une variable qui est accessible depuis n\'importe quelle partie du programme, y compris à l\'intérieur des fonctions et procédures.',
      example: 'Une variable déclarée en dehors de toute fonction en BASIC a une portée globale par défaut.',
    ),
    GlossaryTerm(
      term: 'Portée locale',
      definition: 'La portée d\'une variable qui n\'est accessible que dans le bloc de code où elle a été déclarée (fonction, boucle, etc.).',
      example: 'Dans SUB MaSub, la variable déclarée avec DIM locale n\'est visible que dans MaSub.',
    ),
    GlossaryTerm(
      term: 'Programme',
      definition: 'Un ensemble d\'instructions écrites dans un langage de programmation, exécutées dans un ordre précis par l\'ordinateur pour accomplir une tâche spécifique.',
      example: 'Un programme BASIC qui demande un nom et affiche "Bonjour [nom]".',
    ),
    GlossaryTerm(
      term: 'Pseudo-code',
      definition: 'Une description informelle et lisible d\'un algorithme utilisant un langage naturel structuré. Il n\'est pas exécutable mais aide à concevoir la logique du programme.',
      example: 'SI age >= 18 ALORS afficher "Majeur" SINON afficher "Mineur".',
    ),
    GlossaryTerm(
      term: 'Récursivité',
      definition: 'Une technique de programmation où une fonction s\'appelle elle-même pour résoudre un problème en le décomposant en sous-problèmes plus simples.',
      example: 'FUNCTION factorielle(n) : IF n <= 1 THEN factorielle = 1 ELSE factorielle = n * factorielle(n-1)',
    ),
    GlossaryTerm(
      term: 'Script',
      definition: 'Un programme écrit dans un langage de script (interprété) qui est exécuté ligne par ligne. Les scripts sont généralement plus simples et plus rapides à développer.',
      example: 'Un fichier .bas peut être considéré comme un script BASIC s\'il est exécuté directement.',
    ),
    GlossaryTerm(
      term: 'Token',
      definition: 'Le plus petit élément significatif du code source reconnu par le compilateur ou l\'interpréteur. Un token peut être un mot-clé, un identifiant, un littéral ou un opérateur.',
      example: 'Dans PRINT "Bonjour", les tokens sont : PRINT, "Bonjour".',
    ),
    GlossaryTerm(
      term: 'Opérateur',
      definition: 'Un symbole qui effectue une opération sur des opérandes. Les opérateurs arithmétiques (+, -, *, /), logiques (AND, OR, NOT) et de comparaison (=, <, >) sont les plus courants.',
      example: '+ est un opérateur arithmétique, AND est un opérateur logique.',
    ),
    GlossaryTerm(
      term: 'Opérande',
      definition: 'Une valeur ou une variable sur laquelle un opérateur effectue une opération. Un opérateur combine deux opérandes (binaire) ou en modifie un (unaire).',
      example: 'Dans 5 + 3, 5 et 3 sont les opérandes, + est l\'opérateur.',
    ),
    GlossaryTerm(
      term: 'Séquence',
      definition: 'Un ordre d\'exécution des instructions dans un programme. Les instructions sont généralement exécutées de haut en bas, sauf si des structures de contrôle modifient le flux.',
      example: 'Les instructions s\'exécutent séquentiellement jusqu\'à rencontrer un GOTO ou une boucle.',
    ),
    GlossaryTerm(
      term: 'Shell',
      definition: 'L\'interface en ligne de commande du système d\'exploitation. Le shell permet d\'exécuter des commandes, de naviguer dans les répertoires et de lancer des programmes.',
      example: 'En BASIC, l\'instruction SHELL permet d\'exécuter des commandes shell depuis le programme.',
    ),
    GlossaryTerm(
      term: 'Terminal',
      definition: 'Une fenêtre qui permet d\'interagir avec le système via du texte. Le terminal affiche la sortie du programme et accepte les entrées utilisateur.',
      example: 'La console QB64 simule un terminal texte pour l\'exécution des programmes.',
    ),
    GlossaryTerm(
      term: 'Console',
      definition: 'L\'interface textuelle de sortie d\'un programme. En BASIC, la console est l\'écran où s\'affichent les résultats des instructions PRINT.',
      example: 'PRINT "Bonjour" affiche "Bonjour" dans la console.',
    ),
    GlossaryTerm(
      term: 'Compile time',
      definition: 'Le moment de la compilation du programme, par opposition au moment de l\'exécution (runtime). Les erreurs de compile time sont détectées avant l\'exécution.',
      example: 'Une erreur de syntaxe est une erreur de compile time — le programme ne peut pas être compilé.',
    ),
    GlossaryTerm(
      term: 'Runtime',
      definition: 'Le moment de l\'exécution du programme. Les erreurs de runtime ne sont détectées que lorsque le programme est en cours d\'exécution.',
      example: 'La division par zéro est une erreur de runtime — elle se produit pendant l\'exécution.',
    ),
    GlossaryTerm(
      term: 'Library',
      definition: 'Un ensemble de fonctions et de procédures pré-compilées réutilisables. Les bibliothèques permettent de partager du code entre plusieurs programmes.',
      example: 'La bibliothèque standard de QB64 fournit des fonctions pour les maths, les chaînes, les fichiers, etc.',
    ),
    GlossaryTerm(
      term: 'Module',
      definition: 'Un fichier contenant du code organisé en unités logiques. Les modules permettent de structurer un programme en parties indépendantes et réutilisables.',
      example: 'En FreeBASIC, un fichier .bas peut être compilé comme module séparément.',
    ),
    GlossaryTerm(
      term: 'Package',
      definition: 'Un ensemble de modules et de ressources regroupés pour distribution. Les packages facilitent l\'installation et la gestion des dépendances.',
      example: 'En FreeBASIC, les packages sont gérés via le gestionnaire de bibliothèques fbc.',
    ),
    GlossaryTerm(
      term: 'Framework',
      definition: 'Un ensemble structuré de bibliothèques, d\'outils et de conventions qui fournit une base de développement. Les frameworks accélèrent le développement en fournissant des solutions prêtes à l\'emploi.',
      example: 'QB64 agit comme un framework pour le développement BASIC multiplateforme.',
    ),
  ];
}

List<GlossaryTerm> searchGlossary(String query) {
  final lowerQuery = query.toLowerCase();
  return getAllGlossaryTerms().where((term) {
    return term.term.toLowerCase().contains(lowerQuery) ||
        term.definition.toLowerCase().contains(lowerQuery);
  }).toList();
}

class GlossaryData {
  static List<GlossaryTerm> get terms => getAllGlossaryTerms();
  static List<GlossaryTerm> search(String query) => searchGlossary(query);
}
