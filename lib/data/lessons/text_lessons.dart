import '../../models/lesson.dart';

List<Lesson> getTextLessons() {
  return [
    Lesson(
      id: 'text_01',
      title: "Manipuler les chaînes de caractères",
      subtitle: "Créez, découpez, recherchez et transformez du texte",
      level: 6,
      order: 1,
      category: "Texte",
      tags: const ['chaînes', 'strings', 'LEN', 'LEFT\$', 'RIGHT\$'],
      sections: [
        LessonSection(
          title: "Les chaînes de caractères en BASIC",
          content:
              "Une chaîne de caractères (string) est du texte. En BASIC, on la reconnaît "
              "au suffixe \$ du nom de variable et aux guillemets.\n\n"
              'prenom\$ = "Alice"\n'
              'nom\$ = "Dupont"\n'
              'adresse\$ = "123 Rue de Paris"\n\n'
              "Les chaînes peuvent contenir des lettres, chiffres, espaces "
              "et caractères spéciaux. « 123 » entre guillemets est du texte, pas un nombre.\n\n"
              "On peut concaténer (joindre) des chaînes avec & ou + :\n"
              'nom_complet\$ = prenom\$ + " " + nom\$\n'
              'PRINT nom_complet\$  \' affiche "Alice Dupont"',
        ),
        LessonSection(
          title: "La longueur d'une chaîne : LEN",
          content:
              "LEN retourne le nombre de caractères dans une chaîne :\n\n"
              'PRINT LEN("Bonjour")     \' affiche 7\n'
              'PRINT LEN("")            \' affiche 0\n'
              'PRINT LEN("ABC 123")     \' affiche 7 (l\'espace compte)\n\n'
              "Exemple pratique :\n"
              'INPUT "Entrez un mot : "; mot\$\n'
              'longueur = LEN(mot\$)\n'
              'PRINT "Le mot a "; longueur; " caractères"\n\n'
              "LEN est essentiel pour :\n"
              "- Valider la longueur d'un mot de passe.\n"
              "- Parcourir une chaîne caractère par caractère.\n"
              "- Vérifier qu'un champ n'est pas vide.",
        ),
        LessonSection(
          title: "Extraire du texte : LEFT\$, RIGHT\$, MID\$",
          content:
              "Ces fonctions extraient une partie d'une chaîne :\n\n"
              "LEFT\$(texte\$, n) : les n premiers caractères.\n"
              'PRINT LEFT\$("Bonjour", 4)  \' affiche "Bonj"\n\n'
              "RIGHT\$(texte\$, n) : les n derniers caractères.\n"
              'PRINT RIGHT\$("Bonjour", 3)  \' affiche "our"\n\n'
              "MID\$(texte\$, position, longueur) : extraire au milieu.\n"
              'PRINT MID\$("Bonjour", 2, 3)  \' affiche "onj"\n'
              "(commence à la position 2, prend 3 caractères)\n\n"
              "Exemple : extraire les initiales.\n"
              'INPUT "Prénom : "; prenom\$\n'
              'INPUT "Nom : "; nom\$\n'
              'initiale\$ = LEFT\$(prenom\$, 1) + ". " + LEFT\$(nom\$, 1) + "."\n'
              'PRINT "Vos initiales : "; initiale\$',
        ),
        LessonSection(
          title: "Rechercher dans une chaîne : INSTR",
          content:
              "INSTR cherche la position d'une sous-chaîne dans une chaîne :\n\n"
              "INSTR(texte\$, recherche\$) → position de la première occurrence.\n"
              "Si non trouvé, retourne 0.\n\n"
              'PRINT INSTR("Bonjour le monde", "monde")  \' affiche 12\n'
              'PRINT INSTR("Bonjour", "xyz")  \' affiche 0\n\n'
              "Exemple : vérifier si un email contient @ :\n"
              'INPUT "Entrez votre email : "; email\$\n'
              'IF INSTR(email\$, "@") > 0 THEN\n'
              '    PRINT "Email valide (contient @)"\n'
              'ELSE\n'
              '    PRINT "Email invalide (pas de @)"\n'
              "END IF\n\n"
              "INSTR est aussi utile pour extraire des données structurées :\n"
              'texte\$ = "Nom: Dupont"\n'
              'position = INSTR(texte\$, ":")\n'
              'nom\$ = MID\$(texte\$, position + 2)',
        ),
        LessonSection(
          title: "Modifier du texte : UCASE\$, LCASE\$ et remplacement",
          content:
              "UCASE\$ met tout en majuscules :\n"
              'PRINT UCASE\$("bonjour")  \' affiche "BONJOUR"\n\n'
              "LCASE\$ met tout en minuscules :\n"
              'PRINT LCASE\$("BONJOUR")  \' affiche "bonjour"\n\n'
              "Pour remplacer une partie du texte, il n'y a pas de fonction toute faite : "
              "on combine INSTR, LEFT\$ et MID\$ :\n"
              'phrase\$ = "Bonjour le monde"\n'
              'position = INSTR(phrase\$, "monde")\n'
              'phrase\$ = LEFT\$(phrase\$, position - 1) + "village" + MID\$(phrase\$, position + LEN("monde"))\n'
              'PRINT phrase\$\n'
              '→ "Bonjour le village"\n\n'
              "Exemple : normaliser une saisie :\n"
              'INPUT "Réponse (oui/non) : "; reponse\$\n'
              'reponse\$ = UCASE\$(reponse\$)\n'
              'IF reponse\$ = "OUI" OR reponse\$ = "O" THEN\n'
              '    PRINT "Vous avez dit oui"\n'
              'ELSEIF reponse\$ = "NON" OR reponse\$ = "N" THEN\n'
              '    PRINT "Vous avez dit non"\n'
              'ELSE\n'
              '    PRINT "Réponse invalide"\n'
              "END IF",
        ),
        LessonSection(
          title: "Erreurs courantes avec les chaînes",
          content:
              "1. Confondre texte et nombre :\n"
              '   "123" n\'est PAS le nombre 123.\n'
              '   Pour convertir : val = VAL("123") → 123\n'
              '   Pour afficher : PRINT STR\$(123) → "123"\n\n'
              "2. Indexation à partir de 1 :\n"
              '   LEFT\$ commence au début, MID\$ commence à la position 1.\n'
              '   MID\$("Bonjour", 1, 3) → "Bon"\n\n'
              "3. Oublier \$ pour les fonctions de chaînes :\n"
              '   Écrire LEN\$ au lieu de LEN → erreur : LEN renvoie un nombre, pas du texte.\n'
              '   Vérifiez la syntaxe de votre version de BASIC.\n\n'
              "4. Chaîne vide vs espace :\n"
              '   "" est une chaîne vide (0 caractères).\n'
              '   " " est un espace (1 caractère).',
          exercise:
              "Créez un programme qui :\n"
              "1. Demande un mot et dit s'il est un palindrome.\n"
              "2. Compte le nombre de voyelles dans une phrase.\n"
              "3. Chiffre un message avec un décalage (chiffre de César).",
        ),
      ],
    ),
    Lesson(
      id: 'text_02',
      title: "Conversion de types",
      subtitle: "Convertissez entre texte et nombres facilement",
      level: 6,
      order: 2,
      category: "Texte",
      tags: const ['conversion', 'VAL', 'STR\$', 'INT', 'types'],
      sections: [
        LessonSection(
          title: "Convertir du texte en nombre : VAL",
          content:
              "VAL convertit une chaîne de caractères en nombre :\n\n"
              'PRINT VAL("123")      \' affiche 123 (nombre)\n'
              'PRINT VAL("3.14")     \' affiche 3.14\n'
              'PRINT VAL("12abc")    \' affiche 12 (ignore les lettres après)\n'
              'PRINT VAL("abc")      \' affiche 0 (pas de chiffre au début)\n\n'
              "Exemple :\n"
              'INPUT "Entrez un nombre : "; saisie\$\n'
              'nombre = VAL(saisie\$)\n'
              'PRINT "Le double est : "; nombre * 2\n\n'
              "VAL est utile quand INPUT lit une chaîne et qu'on veut faire des calculs.",
        ),
        LessonSection(
          title: "Convertir un nombre en texte : STR\$",
          content:
              "STR\$ convertit un nombre en chaîne de caractères :\n\n"
              'PRINT STR\$(123)      \' affiche " 123" (espace réservé au signe)\n'
              'PRINT STR\$(-45.6)    \' affiche "-45.6"\n'
              'PRINT STR\$(0)        \' affiche " 0"\n\n'
              "Exemple :\n"
              "score = 85\n"
              'message\$ = "Votre score est de " + STR\$(score) + " points"\n'
              'PRINT message\$\n'
              '→ "Votre score est de 85 points"\n\n'
              "STR\$ est nécessaire quand on veut concaténer un nombre avec du texte.",
        ),
        LessonSection(
          title: "Convertir en entier : INT, FIX, CINT",
          content:
              "INT(x) : partie entière vers le bas (floor).\n"
              "  INT(3.7) = 3\n"
              "  INT(-2.3) = -3\n\n"
              "FIX(x) : partie entière vers zéro (troncation).\n"
              "  FIX(3.7) = 3\n"
              "  FIX(-2.3) = -2\n\n"
              "CINT(x) : arrondi au nombre entier le plus proche.\n"
              "  CINT(3.5) = 4\n"
              "  CINT(3.4) = 3\n\n"
              "Exemple : arrondir à 2 décimales :\n"
              "x = 3.14159\n"
              "arrondi = INT(x * 100 + 0.5) / 100\n"
              'PRINT arrondi  \' affiche 3.14\n\n'
              "Attention : INT n'est PAS un arrondi. C'est une troncation vers le bas.",
        ),
        LessonSection(
          title: "CHR\$ et ASC : caractères et codes",
          content:
              "CHR\$(code) retourne le caractère correspondant au code ASCII.\n"
              "ASC(caractère\$) retourne le code ASCII d'un caractère.\n\n"
              'PRINT CHR\$(65)   \' affiche "A"\n'
              'PRINT CHR\$(97)   \' affiche "a"\n'
              'PRINT CHR\$(10)   → retour à la ligne\n'
              'PRINT ASC("A")   \' affiche 65\n'
              'PRINT ASC("a")   \' affiche 97\n\n'
              "Exemple : vérifier si c'est une lettre majuscule :\n"
              'INPUT "Caractère : "; c\$\n'
              'code = ASC(c\$)\n'
              'IF code >= 65 AND code <= 90 THEN\n'
              '    PRINT "C\'est une majuscule"\n'
              'ELSEIF code >= 97 AND code <= 122 THEN\n'
              '    PRINT "C\'est une minuscule"\n'
              'ELSE\n'
              '    PRINT "Ce n\'est pas une lettre"\n'
              "END IF",
        ),
        LessonSection(
          title: "Programme : analyseur de texte",
          content:
              'PRINT "=== ANALYSEUR DE TEXTE ==="\n'
              'INPUT "Entrez une phrase : "; texte\$\n\n'
              "' Longueur\n"
              'PRINT "Longueur : "; LEN(texte\$); " caractères"\n\n'
              "' Compter les voyelles\n"
              'voyelles = 0\n'
              'texte_maj\$ = UCASE\$(texte\$)\n'
              'FOR i = 1 TO LEN(texte\$)\n'
              '    c\$ = MID\$(texte_maj\$, i, 1)\n'
              '    IF c\$ = "A" OR c\$ = "E" OR c\$ = "I" OR c\$ = "O" OR c\$ = "U" THEN\n'
              '        voyelles = voyelles + 1\n'
              "    END IF\n"
              "NEXT i\n"
              'PRINT "Voyelles : "; voyelles\n\n'
              "' Compter les mots (espaces + 1)\n"
              'espaces = 0\n'
              'FOR i = 1 TO LEN(texte\$)\n'
              '    IF MID\$(texte\$, i, 1) = " " THEN espaces = espaces + 1\n'
              "NEXT i\n"
              'PRINT "Mots (approx) : "; espaces + 1\n\n'
              "' Premier et dernier caractère\n"
              'PRINT "Premier : "; LEFT\$(texte\$, 1)\n'
              'PRINT "Dernier : "; RIGHT\$(texte\$, 1)',
          commonMistakes:
              "- Oublier que MID\$ commence à la position 1, pas 0.\n"
              "- Confondre STR\$ (nombre→texte) et VAL (texte→nombre).\n"
              "- Utiliser + au lieu de & pour concaténer (selon la version de BASIC).",
          exercise:
              "Créez un programme qui :\n"
              "1. Vérifie si un mot est un palindrome.\n"
              "2. Chiffre un message avec la méthode de César.\n"
              "3. Extrait l'extension d'un nom de fichier.",
        ),
      ],
    ),
    Lesson(
      id: 'text_03',
      title: "Formatage du texte",
      subtitle: "Alignez, formatez et présentez du texte proprement",
      level: 6,
      order: 3,
      category: "Texte",
      tags: const ['formatage', 'TAB', 'SPACE\$', 'alignement'],
      sections: [
        LessonSection(
          title: "TAB et SPACE\$ pour l'alignement",
          content:
              "TAB(n) déplace le curseur à la colonne n.\n"
              "SPACE\$(n) retourne n espaces.\n\n"
              "' Alignement avec TAB\n"
              'PRINT TAB(5); "Bonjour"\n'
              'PRINT TAB(5); "Monde"\n'
              "→ Les deux mots sont alignés à la colonne 5.\n\n"
              "' Tableau aligné\n"
              'PRINT TAB(1); "Nom"; TAB(15); "Age"; TAB(25); "Ville"\n'
              'PRINT TAB(1); "Alice"; TAB(15); "25"; TAB(25); "Paris"\n'
              'PRINT TAB(1); "Bob"; TAB(15); "30"; TAB(25); "Lyon"\n\n'
              "SPACE\$ est utile pour l'indentation :\n"
              "FOR i = 1 TO 5\n"
              '    PRINT SPACE\$(i * 2); "*"\n'
              "NEXT i\n"
              "→ Crée un triangle.",
        ),
        LessonSection(
          title: "Formatage des nombres",
          content:
              "BASIC peut formater les nombres avec PRINT USING.\n\n"
              "' Nombre avec 2 décimales\n"
              'PRINT USING "##.##"; 3.14159\n'
              "→ 3.14\n\n"
              "' Nombre entier sur 5 chiffres\n"
              'PRINT USING "#####"; 42\n'
              "→    42 (avec espaces)\n\n"
              "' Monnaie\n"
              'PRINT USING "###.## €"; 123.45\n'
              "→ 123.45 €\n\n"
              "' Séparateur de milliers\n"
              'PRINT USING "###,###.##"; 1234567.89\n'
              "→ 1,234,567.89\n\n"
              "PRINT USING est très puissant pour l'affichage de rapports et de tableaux.",
        ),
        LessonSection(
          title: "Les bordures et cadres",
          content:
              "' Cadre simple autour d'un message\n"
              'msg\$ = "Bonjour le monde !"\n'
              'largeur = LEN(msg\$) + 4\n'
              'PRINT "+";\n'
              'FOR i = 1 TO largeur - 2\n'
              '    PRINT "-";\n'
              "NEXT i\n"
              'PRINT "+"\n'
              'PRINT "| "; msg\$; " |"\n'
              'PRINT "+";\n'
              'FOR i = 1 TO largeur - 2\n'
              '    PRINT "-";\n'
              "NEXT i\n"
              'PRINT "+"\n\n'
              "Ce programme crée un cadre automatique qui s'adapte "
              "à la longueur du message.",
        ),
        LessonSection(
          title: "Programme : bulletin de notes",
          content:
              'PRINT "========================================"\n'
              'PRINT "         BULLETIN DE NOTES"\n'
              'PRINT "========================================"\n'
              'PRINT ""\n'
              'PRINT TAB(1); "Matière"; TAB(20); "Note"; TAB(30); "Moyenne"\n'
              'PRINT STRING\$(38, "-")\n\n'
              "DIM notes(5), noms\$(5)\n"
              "notes(1) = 15 : noms\$(1) = \"Maths\"\n"
              "notes(2) = 12 : noms\$(2) = \"Français\"\n"
              "notes(3) = 18 : noms\$(3) = \"Histoire\"\n"
              "notes(4) = 14 : noms\$(4) = \"Anglais\"\n"
              "notes(5) = 16 : noms\$(5) = \"SVT\"\n\n"
              "somme = 0\n"
              "FOR i = 1 TO 5\n"
              '    PRINT TAB(1); noms\$(i); TAB(20); notes(i)\n'
              "    somme = somme + notes(i)\n"
              "NEXT i\n\n"
              'PRINT STRING\$(38, "=")\n'
              'PRINT TAB(1); "MOYENNE GÉNÉRALE"; TAB(20); somme / 5\n'
              'PRINT "========================================"\n',
        ),
        LessonSection(
          title: "Erreurs courantes avec le formatage",
          content:
              "1. TAB ne fonctionne qu'avec PRINT :\n"
              "   TAB est un argument de PRINT, pas une fonction autonome.\n\n"
              "2. SPACE\$ retourne une chaîne, pas un affichage :\n"
              "   PRINT SPACE\$(5) affiche 5 espaces.\n"
              "   Mais SPACE\$(5) à lui seul ne fait rien sans PRINT.\n\n"
              "3. PRINT USING peut être absent de certaines versions de BASIC.\n"
              "   Vérifiez que votre version le supporte.\n\n"
              "4. Dépassement de colonne :\n"
              "   Si TAB(50) est utilisé sur un écran de 40 colonnes, "
              "   le texte peut être coupé ou retourner à la ligne.",
          exercise:
              "Créez un programme qui :\n"
              "1. Affiche un menu bien aligné avec des bordures.\n"
              "2. Affiche une table de multiplication formatée en colonnes.\n"
              "3. Crée un bulletin de notes avec mentions et moyenne.",
        ),
      ],
    ),
  ];
}
