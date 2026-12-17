import '../../models/lesson.dart';

List<Lesson> getFunctionsLessons() {
  return [
    Lesson(
      id: 'func_01',
      title: "Les SUB (sous-programmes)",
      subtitle: "Organisez votre code en blocs réutilisables",
      level: 5,
      order: 1,
      category: "Fonctions",
      tags: const ['SUB', 'sous-programme', 'modularité'],
      sections: [
        LessonSection(
          title: "Pourquoi découper son code ?",
          content:
              "Quand un programme grandit, il devient difficile à lire et à maintenir. "
              "Imaginez un programme de 500 lignes sans aucune organisation : c'est comme "
              "un livre sans chapitres.\n\n"
              "Les sous-programmes (SUB) permettent de découper le code en blocs logiques. "
              "Chaque bloc fait une tâche précise et peut être appelé quand on en a besoin.\n\n"
              "Avantages :\n"
              "- Code plus lisible : au lieu de 500 lignes, on a 10 blocs de 50 lignes.\n"
              "- Réutilisabilité : un même bloc peut être utilisé plusieurs fois.\n"
              "- Maintenance : on corrige un bloc sans toucher au reste.\n"
              "- Collaboration : chaque membre de l'équipe travaille sur un bloc.",
        ),
        LessonSection(
          title: "Déclarer un SUB",
          content:
              "Un SUB est déclaré avec SUB et terminé par END SUB :\n\n"
              "SUB Saluer\n"
              '    PRINT "Bonjour !"\n'
              '    PRINT "Bienvenue dans mon programme."\n'
              "END SUB\n\n"
              "Pour exécuter le SUB, on l'appelle avec CALL ou simplement son nom :\n"
              "CALL Saluer\n"
              "ou\n"
              "Saluer\n\n"
              "Le programme principal est le code en dehors de tout SUB. "
              "L'exécution commence toujours par le programme principal.",
        ),
        LessonSection(
          title: "SUB avec paramètres",
          content:
              "Les paramètres permettent de passer des données au SUB :\n\n"
              "SUB AfficherMessage(msg\$)\n"
              '    PRINT "=== MESSAGE ==="\n'
              '    PRINT msg\$\n'
              '    PRINT "================"\n'
              "END SUB\n\n"
              "CALL AfficherMessage(\"Bonjour le monde !\")\n"
              "CALL AfficherMessage(\"Au revoir !\")\n\n"
              "Le SUB peut avoir plusieurs paramètres :\n"
              "SUB AfficherRectangle(largeur, hauteur)\n"
              "    FOR i = 1 TO hauteur\n"
              "        FOR j = 1 TO largeur\n"
              '            PRINT "*";\n'
              "        NEXT j\n"
              "        PRINT\n"
              "    NEXT i\n"
              "END SUB\n\n"
              "CALL AfficherRectangle(5, 3)\n"
              "→ Affiche un rectangle de 5 colonnes et 3 lignes.",
        ),
        LessonSection(
          title: "Exemple complet : programme structuré",
          content:
              "' Programme principal\n"
              "CALL MenuPrincipal\n\n"
              "' === SOUS-PROGRAMMES ===\n\n"
              "SUB MenuPrincipal\n"
              "    DO\n"
              '        PRINT "1. Calculer"\n'
              '        PRINT "2. Afficher aide"\n'
              '        PRINT "3. Quitter"\n'
              '        INPUT "Choix : "; c\n'
              "        IF c = 1 THEN CALL Calculer\n"
              "        IF c = 2 THEN CALL AfficherAide\n"
              "        IF c = 3 THEN EXIT DO\n"
              "    LOOP\n"
              "END SUB\n\n"
              "SUB Calculer\n"
              '    INPUT "Nombre : "; n\n'
              '    PRINT "Carré : "; n * n\n'
              '    PRINT "Cube : "; n ^ 3\n'
              "END SUB\n\n"
              "SUB AfficherAide\n"
              '    PRINT "Ce programme fait des calculs simples."\n'
              '    PRINT "Entrez un nombre et il affichera le carré et le cube."\n'
              "END SUB",
        ),
        LessonSection(
          title: "Erreurs courantes avec les SUB",
          content:
              "1. Oublier END SUB :\n"
              "   Chaque SUB doit se terminer par END SUB.\n\n"
              "2. Appeler un SUB avant de le déclarer :\n"
              "   Les SUB peuvent être déclarés n'importe où, mais l'appel doit être valide.\n\n"
              "3. Mauvais nombre de paramètres :\n"
              "   SUB Afficher(a, b) nécessite 2 paramètres.\n"
              "   CALL Afficher(5) → erreur, il en manque un.\n\n"
              "4. Modifier un paramètre sans BYVAL :\n"
              "   En BASIC, les paramètres sont généralement passés par référence. "
              "   Si vous modifiez un paramètre, la variable d'origine change aussi.\n\n"
              "5. Créer un SUB avec le même nom qu'une fonction existante de BASIC.",
          exercise:
              "Créez un programme avec :\n"
              "1. Un SUB qui affiche un cadre autour d'un texte.\n"
              "2. Un SUB qui calcule et affiche le factoriel d'un nombre.\n"
              "3. Un SUB qui trie un tableau de nombres.",
        ),
      ],
    ),
    Lesson(
      id: 'func_02',
      title: "Les FUNCTION",
      subtitle: "Créez des fonctions qui retournent une valeur",
      level: 5,
      order: 2,
      category: "Fonctions",
      tags: const ['FUNCTION', 'valeur de retour', 'résultat'],
      sections: [
        LessonSection(
          title: "SUB vs FUNCTION",
          content:
              "La différence principale :\n"
              "- SUB : exécute des actions, ne retourne PAS de valeur.\n"
              "- FUNCTION : retourne UNE VALEUR qu'on peut utiliser dans un calcul.\n\n"
              "Exemple de FUNCTION :\n"
              "FUNCTION Carre(x)\n"
              "    Carre = x * x\n"
              "END FUNCTION\n\n"
              "On l'utilise comme une variable :\n"
              "PRINT Carre(5)     ' affiche 25\n"
              "resultat = Carre(10) → resultat vaut 100\n"
              "PRINT Carre(3) + Carre(4) ' affiche 25\n\n"
              "La valeur de retour est assignée au nom de la fonction. "
              "C'est le mécanisme de retour en BASIC.",
        ),
        LessonSection(
          title: "Créer des fonctions utiles",
          content:
              "FUNCTION Minimum(a, b)\n"
              "    IF a < b THEN\n"
              "        Minimum = a\n"
              "    ELSE\n"
              "        Minimum = b\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "FUNCTION Maximum(a, b)\n"
              "    IF a > b THEN\n"
              "        Maximum = a\n"
              "    ELSE\n"
              "        Maximum = b\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "FUNCTION Absolu(x)\n"
              "    IF x < 0 THEN\n"
              "        Absolu = -x\n"
              "    ELSE\n"
              "        Absolu = x\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "PRINT Minimum(5, 3)    ' affiche 3\n"
              "PRINT Maximum(5, 3)    ' affiche 5\n"
              "PRINT Absolu(-7)       ' affiche 7\n\n"
              "Ces fonctions sont réutilisables dans tout le programme.",
        ),
        LessonSection(
          title: "Fonctions avec chaînes",
          content:
              "FUNCTION Initial\$(prenom\$)\n"
              "    Initial\$ = LEFT\$(prenom\$, 1)\n"
              "END FUNCTION\n\n"
              "FUNCTION Majuscule\$(texte\$)\n"
              "    Majuscule\$ = UCASE\$(texte\$)\n"
              "END FUNCTION\n\n"
              'PRINT Initial\$("Jean")        \' affiche J\n'
              'PRINT Majuscule\$("bonjour")    \' affiche BONJOUR\n\n'
              "Les fonctions peuvent retourner des chaînes (avec \$ dans le nom) "
              "ou des nombres (sans \$).",
        ),
        LessonSection(
          title: "Programme utilisant des fonctions",
          content:
              "Les lignes DECLARE annoncent les fonctions avant leur utilisation. Avec FreeBASIC, "
              "c'est obligatoire si elles sont écrites après le programme principal.\n\n"
              "DECLARE FUNCTION Addition(a, b)\n"
              "DECLARE FUNCTION Soustraction(a, b)\n"
              "DECLARE FUNCTION Multiplication(a, b)\n"
              "DECLARE FUNCTION Division(a, b)\n"
              "DECLARE FUNCTION Maximum(a, b)\n"
              "DECLARE FUNCTION Minimum(a, b)\n\n"
              "' Programme principal\n"
              "PRINT \"=== CALCULATRICE AVANCÉE ===\"\n"
              'INPUT "Nombre 1 : "; a\n'
              'INPUT "Nombre 2 : "; b\n\n'
              'PRINT "Addition : "; Addition(a, b)\n'
              'PRINT "Soustraction : "; Soustraction(a, b)\n'
              'PRINT "Multiplication : "; Multiplication(a, b)\n'
              "IF b <> 0 THEN\n"
              '    PRINT "Division : "; Division(a, b)\n'
              "END IF\n"
              'PRINT "Maximum : "; Maximum(a, b)\n'
              'PRINT "Minimum : "; Minimum(a, b)\n\n'
              "' Fonctions\n"
              "FUNCTION Addition(a, b)\n"
              "    Addition = a + b\n"
              "END FUNCTION\n\n"
              "FUNCTION Soustraction(a, b)\n"
              "    Soustraction = a - b\n"
              "END FUNCTION\n\n"
              "FUNCTION Multiplication(a, b)\n"
              "    Multiplication = a * b\n"
              "END FUNCTION\n\n"
              "FUNCTION Division(a, b)\n"
              "    Division = a / b\n"
              "END FUNCTION\n\n"
              "FUNCTION Maximum(a, b)\n"
              "    IF a > b THEN Maximum = a ELSE Maximum = b\n"
              "END FUNCTION\n\n"
              "FUNCTION Minimum(a, b)\n"
              "    IF a < b THEN Minimum = a ELSE Minimum = b\n"
              "END FUNCTION",
        ),
        LessonSection(
          title: "Erreurs courantes avec les FUNCTION",
          content:
              "1. Oublier d'assigner la valeur de retour :\n"
              "   FUNCTION Carre(x)\n"
              "       x * x  ← ERREUR ! Il faut écrire Carre = x * x\n"
              "   END FUNCTION\n\n"
              "2. Confondre le nom de la fonction et une variable :\n"
              "   Le nom de la fonction DOIT être assigné pour retourner une valeur.\n\n"
              "3. Appeler une FUNCTION sans utiliser sa valeur :\n"
              "   CALL Carre(5) → n'a pas de sens pour une FUNCTION.\n"
              "   Utilisez : PRINT Carre(5) ou x = Carre(5)\n\n"
              "4. Une FUNCTION qui ne retourne jamais de valeur :\n"
              "   Assurez-vous que TOUS les chemins d'exécution assignent la valeur de retour.",
          exercise:
              "Créez des fonctions qui :\n"
              "1. Retournent le factoriel d'un nombre.\n"
              "2. Vérifient si un nombre est premier.\n"
              "3. Convertissent des Celsius en Fahrenheit.\n"
              "4. Retournent la valeur absolue d'un nombre.",
        ),
      ],
    ),
    Lesson(
      id: 'func_03',
      title: "Portée des variables",
      subtitle: "Comprenez où vos variables sont visibles",
      level: 5,
      order: 3,
      category: "Fonctions",
      tags: const ['portée', 'scope', 'locale', 'globale'],
      sections: [
        LessonSection(
          title: "Variables locales vs globales",
          content:
              "La portée (scope) définit où une variable est visible dans le programme.\n\n"
              "Variable globale : déclarée en dehors de tout SUB/FUNCTION, "
              "visible dans les SUB et FUNCTION seulement si elle est déclarée avec DIM SHARED.\n\n"
              "Variable locale : déclarée dans un SUB/FUNCTION, "
              "visible uniquement dans ce bloc.\n\n"
              "Exemple :\n"
              "x = 10  ' variable du programme principal\n\n"
              "SUB Montrer\n"
              "    x = 20  ' variable locale (une autre variable x)\n"
              '    PRINT "Dans SUB : "; x  \' affiche 20\n'
              "END SUB\n\n"
              "CALL Montrer\n"
              'PRINT "Dans main : "; x  \' affiche 10\n\n'
              "La variable x dans le SUB est DIFFÉRENTE de celle du programme principal.",
        ),
        LessonSection(
          title: "Pourquoi c'est important",
          content:
              "La portée locale évite les erreurs :\n\n"
              "SUB CalculerMoyenne\n"
              "    DIM note(5)\n"
              "    FOR i = 0 TO 4\n"
              "        INPUT note(i)\n"
              "    NEXT i\n"
              "    somme = 0\n"
              "    FOR i = 0 TO 4\n"
              "        somme = somme + note(i)\n"
              "    NEXT i\n"
              "    PRINT \"Moyenne : \"; somme / 5\n"
              "END SUB\n\n"
              "La variable 'somme' est locale : elle n'existe que dans le SUB. "
              "Si on a une variable 'somme' ailleurs, elle n'est pas affectée.",
        ),
        LessonSection(
          title: "Quand utiliser des variables globales",
          content:
              "Les variables globales sont utiles pour des données partagées :\n\n"
              "DIM SHARED score  ' SHARED : visible dans les SUB et FUNCTION\n"
              "score = 0\n\n"
              "SUB AjouterPoints(pts)\n"
              "    score = score + pts\n"
              "    PRINT \"Score : \"; score\n"
              "END SUB\n\n"
              "SUB AfficherScore\n"
              '    PRINT "Score final : "; score\n'
              "END SUB\n\n"
              "Règles pour les variables globales :\n"
              "1. Utilisez-les avec parcimonie.\n"
              "2. Ne les modifiez que dans un SUB dédié.\n"
              "3. Donnez-leur un nom explicite (g_score, g_niveau).\n"
              "4. Évitez-les quand une variable locale suffit.",
        ),
        LessonSection(
          title: "Constantes",
          content:
              "Une constante est une variable dont la valeur ne change jamais :\n\n"
              "CONST PI = 3.14159265\n"
              "CONST GRAVITE = 9.81\n"
              "CONST NOM_APPLI\$ = \"Ma Calculatrice\"\n\n"
              "Les constantes sont comme des variables, mais :\n"
              "- On les définit une seule fois.\n"
              "- On ne peut pas les modifier ensuite.\n"
              "- Elles rendent le code plus lisible.\n\n"
              "Au lieu de 3.14159 partout dans le code, on écrit PI. "
              "Si la valeur change (par exemple plus de décimales), on modifie un seul endroit.",
        ),
        LessonSection(
          title: "Erreurs courantes de portée",
          content:
              "1. Variable non déclarée :\n"
              "   Si vous utilisez une variable locale dans un SUB sans la déclarer, "
              "   BASIC la crée comme locale. Mais si elle a le même nom qu'une globale, "
              "   c'est une nouvelle variable locale qui masque la globale.\n\n"
              "2. Modifier une globale par accident :\n"
              "   Si vous avez x = 10 en global et x = 20 dans un SUB, "
              "   la globale n'est PAS modifiée (sauf si elle est déclarée avec DIM SHARED).\n\n"
              "3. Utiliser une variable locale en dehors du SUB :\n"
              "   La variable n'existe pas en dehors du bloc qui l'a créée.\n\n"
              "4. Noms de variables identiques :\n"
              "   Évitez de donner le même nom à une variable globale et locale.",
          exercise:
              "Créez un programme qui :\n"
              "1. Utilise des variables locales dans un SUB pour calculer l'IMC.\n"
              "2. Utilise une variable globale pour compter le nombre d'appels à un SUB.\n"
              "3. Utilise des constantes pour les conversions d'unités.",
        ),
      ],
    ),
  ];
}
