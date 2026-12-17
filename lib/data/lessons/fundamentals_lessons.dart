import '../../models/lesson.dart';

List<Lesson> getFundamentalsLessons() {
  return [
    Lesson(
      id: 'fund_01',
      title: "L'instruction PRINT en profondeur",
      subtitle: "Maîtrisez l'affichage de texte, de nombres et de formats",
      level: 1,
      order: 1,
      category: "Fondamentaux",
      tags: const ['PRINT', 'affichage', 'texte', 'formatage'],
      sections: [
        LessonSection(
          title: "Afficher du texte avec PRINT",
          content:
              "PRINT est l'instruction la plus utilisée en BASIC. Elle affiche du texte à l'écran.\n\n"
              'La syntaxe de base :\n'
              'PRINT "Bonjour le monde !"\n\n'
              "Les guillemets délimitent le texte. L'ordinateur affiche tout ce qui est entre "
              "les guillemets, sans les guillemets eux-mêmes.\n\n"
              "Vous pouvez afficher plusieurs choses sur la même ligne avec le point-virgule :\n"
              'PRINT "Bonjour "; "mon ami !"\n'
              "Résultat : Bonjour mon ami !\n\n"
              "Sans point-virgule ni virgule, BASIC ajoute un retour à la ligne automatiquement.",
        ),
        LessonSection(
          title: "Afficher des nombres",
          content:
              "On peut afficher des nombres sans guillemets :\n"
              "PRINT 42\n"
              "PRINT -7\n"
              "PRINT 3.14159\n\n"
              "Et on peut faire des calculs directement dans PRINT :\n"
              'PRINT "La somme est : "; 15 + 27\n'
              'PRINT "Le produit est : "; 8 * 6\n'
              'PRINT "Le reste est : "; 17 / 3\n\n'
              "BASIC calcule d'abord l'expression mathématique, puis affiche le résultat.\n\n"
              "Attention à la différence entre :\n"
              'PRINT "2+2"   \' affiche 2+2 (le texte tel quel)\n'
              "PRINT 2+2    ' affiche 4 (le résultat du calcul)",
        ),
        LessonSection(
          title: "Le point-virgule et la virgule dans PRINT",
          content:
              "BASIC utilise deux séparateurs dans PRINT, et ils ont des comportements différents :\n\n"
              "1. Le point-virgule (;) : colle le prochain affichage juste après.\n"
              'PRINT "Note : "; 15\n'
              "Résultat : Note : 15\n\n"
              "2. La virgule (,) : décale à la prochaine zone de 14 caractères.\n"
              'PRINT "Nom", "Age", "Ville"\n'
              'PRINT "Alice", 25, "Paris"\n'
              "Résultat : Alice se trouve à 14 caractères, Age à 28, etc.\n\n"
              "3. Sans rien après PRINT : retour à la ligne.\n"
              "PRINT \"\" → affiche une ligne vide.\n\n"
              "4. Avec un point-virgule à la fin : pas de retour à la ligne.\n"
              'PRINT "Hello ";  → le curseur reste sur la même ligne.',
        ),
        LessonSection(
          title: "Exemple complet : afficher un menu",
          content:
              'PRINT "============================"\n'
              'PRINT "    PROGRAMME DE CALCUL"\n'
              'PRINT "============================"\n'
              'PRINT ""\n'
              'PRINT "1. Addition"\n'
              'PRINT "2. Soustraction"\n'
              'PRINT "3. Multiplication"\n'
              'PRINT "4. Division"\n'
              'PRINT ""\n'
              'PRINT "Choisissez une option (1-4)"\n'
              'PRINT ""\n\n'
              "Ce programme affiche un menu structuré. Notez comment nous utilisons : "
              "des lignes vides pour l'espacement, des guillemets pour le texte, "
              "et des * pour créer des bordures visuelles.",
        ),
        LessonSection(
          title: "Erreurs courantes avec PRINT",
          content:
              '1. Oublier les guillemets :\n'
              '   PRINT Bonjour → Erreur de syntaxe\n'
              '   CORRECT : PRINT "Bonjour"\n\n'
              '2. Utiliser des guillemets non fermés :\n'
              '   PRINT "Bonjour le monde → Erreur\n'
              '   CORRECT : PRINT "Bonjour le monde"\n\n'
              '3. Confondre PRINT et print (BASIC accepte les deux cas) :\n'
              '   Les deux fonctionnent, mais l\'habitude est PRINT en majuscules.\n\n'
              '4. Oublier le point-virgule quand on veut coller :\n'
              '   PRINT "Total: " PRINT 100 → Deux PRINTs = deux lignes\n'
              '   CORRECT : PRINT "Total: "; 100\n',
          exercise:
              "Créez un programme qui affiche :\n"
              "1. Votre carte de visite (nom, âge, ville, métier).\n"
              "2. Un menu de restaurant avec 5 plats et leurs prix.\n"
              "3. Les tables de multiplication de 1 à 5.",
        ),
      ],
    ),
    Lesson(
      id: 'fund_02',
      title: "L'instruction INPUT",
      subtitle: "Faites interagir l'utilisateur avec votre programme",
      level: 1,
      order: 2,
      category: "Fondamentaux",
      tags: const ['INPUT', 'saisie', 'interaction', 'variables'],
      sections: [
        LessonSection(
          title: "Demander une saisie à l'utilisateur",
          content:
              "INPUT permet de demander à l'utilisateur d'entrer une valeur. C'est ce qui rend "
              "un programme interactif !\n\n"
              'Syntaxe de base :\n'
              'INPUT "Entrez votre nom : "; nom\$\n\n'
              "L'ordinateur affiche le message entre guillemets, puis attend que l'utilisateur "
              "tape quelque chose et appuie sur Entrée. La valeur saisie est stockée dans la variable "
              "nom\$.\n\n"
              "Exemple complet :\n"
              'INPUT "Comment tu t\'appelles ? "; nom\$\n'
              'PRINT "Bonjour, "; nom\$; " !"\n\n'
              "Quand on exécute ce programme :\n"
              "L'ordinateur affiche : Comment tu t'appelles ?\n"
              "L'utilisateur tape : Alice\n"
              "L'ordinateur affiche : Bonjour, Alice !",
        ),
        LessonSection(
          title: "Demander des nombres",
          content:
              "INPUT peut aussi demander des nombres. Pas besoin de guillemets autour "
              "de la variable :\n\n"
              'INPUT "Entrez votre âge : "; age\n'
              'PRINT "Vous avez "; age; " ans."\n\n'
              "Quand l'utilisateur entre un nombre (par exemple 25), BASIC le stocke "
              "comme une valeur numérique dans la variable 'age'. On peut ensuite l'utiliser "
              "dans des calculs :\n\n"
              'INPUT "Entrez la note 1 : "; n1\n'
              'INPUT "Entrez la note 2 : "; n2\n'
              'INPUT "Entrez la note 3 : "; n3\n'
              'moyenne = (n1 + n2 + n3) / 3\n'
              'PRINT "La moyenne est : "; moyenne\n\n'
              "Remarquez que BASIC calculera la moyenne automatiquement.",
        ),
        LessonSection(
          title: "INPUT sans message",
          content:
              "On peut aussi utiliser INPUT sans message :\n"
              "INPUT valeur\n\n"
              "Dans ce cas, BASIC affiche simplement un point d'interrogation (?) "
              "et attend la saisie. C'est utile quand on veut un affichage plus minimaliste.\n\n"
              "Exemple :\n"
              'PRINT "Entrez un nombre entre 1 et 10 :" \n'
              "INPUT reponse\n"
              'IF reponse < 1 OR reponse > 10 THEN\n'
              '    PRINT "Hors limites !"\n'
              "END IF\n\n"
              "Notez que nous utilisons une variable sans guillemets car INPUT attend un nombre. "
              "Si l'utilisateur tape du texte, BASIC affichera une erreur de type.",
        ),
        LessonSection(
          title: "Programme interactif complet",
          content:
              'PRINT "=== CALCULATRICE SIMPLE ==="\n'
              'PRINT ""\n'
              'INPUT "Entrez le premier nombre : "; a\n'
              'INPUT "Entrez le deuxième nombre : "; b\n'
              'PRINT ""\n'
              'PRINT "Résultats :"\n'
              'PRINT "Addition :       "; a + b\n'
              'PRINT "Soustraction :   "; a - b\n'
              'PRINT "Multiplication : "; a * b\n'
              'IF b <> 0 THEN\n'
              '    PRINT "Division :       "; a / b\n'
              'ELSE\n'
              '    PRINT "Division :       Impossible (division par zéro)"\n'
              "END IF\n\n"
              "Ce programme demande deux nombres et affiche tous les résultats possibles. "
              "Il démontre l'utilisation de INPUT avec des calculs.",
        ),
        LessonSection(
          title: "Erreurs courantes avec INPUT",
          content:
              '1. Confondre variable numérique et chaîne :\n'
              '   INPUT "Nom : "; nom → Fonctionne (variable numérique par défaut)\n'
              '   INPUT "Nom : "; nom\$ → Fonctionne (chaîne de caractères)\n'
              '   La différence : nom\$ stocke du texte, nom stocke un nombre.\n\n'
              '2. Oublier de déclarer la variable :\n'
              '   INPUT a  → Fonctionne, mais pas de message pour l\'utilisateur.\n'
              '   Mieux : INPUT "Valeur : "; a\n\n'
              '3. Ne pas gérer les erreurs de saisie :\n'
              '   Si INPUT attend un nombre et que l\'utilisateur tape du texte, '
              "l'ordinateur affiche une erreur.\n"
              '   Solution avancée : utiliser INPUT avec une chaîne et valider ensuite.\n\n'
              '4. Oublier le point-virgule dans INPUT :\n'
              '   INPUT "Nom : ", nom\$ → Avec une virgule, BASIC n\'affiche pas le « ? » après le message.\n'
              '   Préférez le point-virgule pour un affichage plus propre.',
          exercise:
              "Créez un programme qui :\n"
              "1. Demande le prénom et l'âge de l'utilisateur, puis lui souhaite un bon anniversaire.\n"
              "2. Demande la longueur et la largeur d'un rectangle, puis calcule l'aire et le périmètre.\n"
              "3. Demande trois notes et calcule la moyenne avec une mention (Passable, Bien, Très bien).",
        ),
      ],
    ),
    Lesson(
      id: 'fund_03',
      title: "Commentaires et bonnes pratiques",
      subtitle: "Rendez votre code lisible et compréhensible",
      level: 1,
      order: 3,
      category: "Fondamentaux",
      tags: const ['commentaires', 'bonnes pratiques', 'lisibilité'],
      sections: [
        LessonSection(
          title: "Pourquoi les commentaires sont essentiels",
          content:
              "Un commentaire est un texte dans votre code que l'ordinateur ignore complètement. "
              "Il est destiné aux humains qui lisent le code, y compris vous-même dans le futur.\n\n"
              "Imaginez que vous écrivez un programme aujourd'hui. Dans six mois, vous ne vous "
              "souviendrez peut-être pas de sa logique. Les commentaires sont vos notes personnelles "
              "dans le code.\n\n"
              "En BASIC, les commentaires commencent par l'apostrophe (') :\n"
              "' Ceci est un commentaire\n"
              "' Ce programme calcule la moyenne\n\n"
              "L'ordinateur saute ces lignes et ne les exécute pas.",
        ),
        LessonSection(
          title: "Comment écrire de bons commentaires",
          content:
              "Bons commentaires :\n"
              "' Calcule la moyenne de trois notes\n"
              'INPUT "Entrez la note 1 : "; n1\n'
              "' Affiche le résultat formaté\n"
              'PRINT "Moyenne : "; moyenne\n\n'
              "Mauvais commentaires :\n"
              "' INPUT\n"
              'INPUT a\n'
              "' Affiche\n"
              'PRINT a\n\n'
              "Les commentaires doivent expliquer POURQUOI, pas QUOI. "
              "Le code devrait être suffisamment clair pour montrer le QUOI. "
              "Expliquez la logique, le contexte ou les choix de conception.\n\n"
              "Exemple :\n"
              "' On divise par 3 car il y a 3 semestres dans l'année\n"
              'annee = (s1 + s2 + s3) / 3',
        ),
        LessonSection(
          title: "Documentation au début du fichier",
          content:
              "Il est bon practice de documenter chaque fichier au début :\n\n"
              "' ==========================================\n"
              "' Programme : Calculateur de moyenne\n"
              "' Auteur : Jean Dupont\n"
              "' Date : 15 janvier 2025\n"
              "' Description : Ce programme demande trois\n"
              "'   notes à l'utilisateur et calcule la\n"
              "'   moyenne avec mention.\n"
              "' ==========================================\n\n"
              "Cette en-tête permet à quiconque ouvre le fichier de comprendre immédiatement "
              "à quoi sert le programme, qui l'a écrit et quand. C'est particulièrement "
              "important quand vous travaillez en équipe.",
        ),
        LessonSection(
          title: "Les noms de variables clairs",
          content:
              "Un bon nom de variable remplace souvent un commentaire. Comparez :\n\n"
              "Code peu lisible :\n"
              "INPUT a\n"
              "INPUT b\n"
              "INPUT c\n"
              'PRINT (a + b + c) / 3\n\n'
              "Code lisible :\n"
              'INPUT "Note semestre 1 : "; note1\n'
              'INPUT "Note semestre 2 : "; note2\n'
              'INPUT "Note semestre 3 : "; note3\n'
              'moyenne = (note1 + note2 + note3) / 3\n'
              'PRINT "Moyenne annuelle : "; moyenne\n\n'
              "Noms de variables recommandés :\n"
              "- Utilisez des mots significatifs : age, prix, nom_client.\n"
              "- Évitez les lettres isolées (a, b, x) sauf dans de très petits programmes.\n"
              "- En BASIC, les variables se terminent par \$ pour les chaînes : nom\$, prenom\$.\n"
              "- Utilisez des underscores si vous voulez des noms composés : nom_etudiant.",
        ),
        LessonSection(
          title: "Structure et organisation du code",
          content:
              "Pour garder votre code organisé :\n\n"
              "1. Séparez les sections avec des commentaires :\n"
              "   ' === SAISIE DES DONNÉES ===\n"
              "   ... code de saisie ...\n"
              "   ' === TRAITEMENT ===\n"
              "   ... code de calcul ...\n"
              "   ' === AFFICHAGE ===\n"
              "   ... code d'affichage ...\n\n"
              "2. Une instruction par ligne.\n\n"
              "3. Indentez le code à l'intérieur des blocs (IF, FOR, etc.).\n"
              "   BASIC n'exige pas l'indentation, mais elle rend le code beaucoup plus lisible.\n\n"
              "4. Séparez les parties logiques du programme par des lignes vides.\n\n"
              "5. Évitez les lignes de plus de 80 caractères.",
          exercise:
              "Prenez un de vos programmes précédents et :\n"
              "1. Ajoutez un en-tête de documentation.\n"
              "2. Ajoutez des commentaires explicatifs.\n"
              "3. Renommez les variables pour qu'elles soient plus claires.\n"
              "4. Formatez le code avec une indentation cohérente.",
        ),
      ],
    ),
    Lesson(
      id: 'fund_04',
      title: "Les variables",
      subtitle: "Stockez et utilisez des données dans vos programmes",
      level: 1,
      order: 4,
      category: "Fondamentaux",
      tags: const ['variables', 'stockage', 'types', 'noms'],
      sections: [
        LessonSection(
          title: "Qu'est-ce qu'une variable ?",
          content:
              "Une variable est un conteneur qui stocke une valeur. Imaginez une boîte avec une "
              "étiquette (le nom) et un contenu (la valeur). Vous pouvez mettre quelque chose "
              "dans la boîte, la regarder, ou changer ce qu'il y a dedans.\n\n"
              "En BASIC :\n"
              'age = 25          \' variable numérique\n'
              'nom\$ = "Alice"    \' variable chaîne (texte)\n\n'
              "Le signe = est l'opérateur d'affectation : il met la valeur de droite "
              "dans la variable de gauche.\n\n"
              "Vous pouvez changer la valeur d'une variable à tout moment :\n"
              "age = 25\n"
              "age = 26  ' age vaut maintenant 26\n"
              "age = age + 1  ' age vaut maintenant 27",
        ),
        LessonSection(
          title: "Les types de variables",
          content:
              "BASIC reconnaît principalement deux types de variables :\n\n"
              "1. Variables numériques (sans suffixe) :\n"
              "   age = 25\n"
              "   prix = 19.99\n"
              "   temperature = -5.5\n"
              "   Ces variables stockent des nombres entiers ou décimaux.\n\n"
              "2. Variables chaîne (avec le suffixe \$) :\n"
              '   nom\$ = "Alice"\n'
              '   ville\$ = "Paris"\n'
              '   message\$ = "Bonjour le monde !"\n'
              "   Ces variables stockent du texte.\n\n"
              "Règle importante : le \$ est OBLIGATOIRE pour les chaînes. Si vous écrivez "
              "nom = \"Alice\" sans \$, BASIC affichera une erreur.",
        ),
        LessonSection(
          title: "Règles pour nommer les variables",
          content:
              "Voici les règles pour donner un nom à vos variables :\n\n"
              "1. Un nom doit commencer par une lettre.\n"
              "2. Il peut contenir des lettres, des chiffres et des underscores (_).\n"
              "3. Il ne peut PAS contenir d'espaces ou de caractères spéciaux.\n"
              "4. Il ne peut PAS être un mot-clé BASIC (PRINT, INPUT, IF, etc.).\n"
              "5. Les noms sont insensibles à la casse : Age = age = AGE.\n\n"
              "Noms valides : prenom, note_1, mon_programme, scoreTotal, x1\n"
              "Noms invalides : 2nde_partie, mon programme, @price, IF\n\n"
              "Bonne pratique : utilisez des noms descriptifs et lisibles. "
              "moyenne est mieux que m. prix_total est mieux que pt.",
        ),
        LessonSection(
          title: "L'affectation et les calculs",
          content:
              "L'opérateur = affecte une valeur. C'est différent de = en mathématiques :\n\n"
              "En math : x = 5 signifie « x égale 5 » (une égalité).\n"
              "En BASIC : x = 5 signifie « mettre 5 dans x » (une affectation).\n\n"
              "Exemples :\n"
              'x = 10          \' x contient 10\n'
              'y = x + 5      \' y contient 15 (10 + 5)\n'
              'x = x * 2      \' x contient maintenant 20 (10 * 2)\n'
              "z = x + y       ' z contient 35 (20 + 15)\n\n"
              "La dernière ligne montre un concept important : vous pouvez utiliser la valeur "
              "actuelle d'une variable dans un calcul, puis stocker le résultat dans une autre variable "
              "ou la même variable.",
        ),
        LessonSection(
          title: "Programme utilisant des variables",
          content:
              'PRINT "=== PROGRAMME DE CONVERTISSEUR ==="\n'
              'PRINT ""\n'
              'INPUT "Entrez une température en °C : "; celsius\n'
              'fahrenheit = celsius * 9 / 5 + 32\n'
              'kelvin = celsius + 273.15\n'
              'PRINT ""\n'
              'PRINT "Résultats :"\n'
              'PRINT celsius; " °C = "; fahrenheit; " °F"\n'
              'PRINT celsius; " °C = "; kelvin; " K"\n\n'
              "Ce programme démontre l'utilisation de variables pour stocker des valeurs "
              "saisies par l'utilisateur, effectuer des calculs et afficher les résultats. "
              "Les variables celsius, fahrenheit et kelvin contiennent chacune une valeur différente.",
          commonMistakes:
              "- Oublier le \$ pour les chaînes : nom = \"Alice\" → erreur. Utilisez nom\$ = \"Alice\".\n"
              "- Confondre l'affectation et l'égalité : IF x = 5 teste l'égalité, x = 5 affecte.\n"
              "- Utiliser un nom de variable déjà utilisé comme mot-clé BASIC.",
          exercise:
              "Créez un programme qui :\n"
              "1. Demande le nom et le prénom, puis affiche un message personnalisé.\n"
              "2. Demande le prix et le nombre d'articles, puis calcule le total.\n"
              "3. Convertit des kilomètres en miles (1 km = 0.621371 miles).",
        ),
      ],
    ),
    Lesson(
      id: 'fund_05',
      title: "Les opérateurs mathématiques",
      subtitle: "Addition, soustraction, multiplication, division et plus",
      level: 1,
      order: 5,
      category: "Fondamentaux",
      tags: const ['opérateurs', 'mathématiques', 'calculs', 'arithmétique'],
      sections: [
        LessonSection(
          title: "Les opérateurs de base",
          content:
              "BASIC fournit les opérateurs mathématiques suivants :\n\n"
              "+ Addition : 5 + 3 = 8\n"
              "- Soustraction : 10 - 4 = 6\n"
              "* Multiplication : 7 * 8 = 56\n"
              "/ Division : 15 / 3 = 5\n"
              "\\ Division entière : 15 \\ 4 = 3 (quotient sans reste)\n"
              "MOD Reste de division : 15 MOD 4 = 3\n"
              "^ Puissance : 2 ^ 3 = 8 (2³)\n\n"
              "Exemple :\n"
              "a = 10\n"
              "b = 3\n"
              'PRINT "Addition : "; a + b        \' 13\n'
              'PRINT "Soustraction : "; a - b     \' 7\n'
              'PRINT "Multiplication : "; a * b   \' 30\n'
              'PRINT "Division : "; a / b         \' 3.333333\n'
              'PRINT "Division entière : "; a \\ b \' 3\n'
              'PRINT "Reste : "; a MOD b          \' 1\n'
              'PRINT "Puissance : "; a ^ b        \' 1000',
        ),
        LessonSection(
          title: "L'ordre des opérations",
          content:
              "Comme en mathématiques, BASIC suit un ordre de priorité :\n\n"
              "1. Parenthèses (priorité maximale)\n"
              "2. Puissance (^)\n"
              "3. Multiplication et Division (* et /)\n"
              "4. Addition et Soustraction (+ et -)\n\n"
              "À priorité égale, on calcule de gauche à droite.\n\n"
              "Exemples :\n"
              "2 + 3 * 4 = 14  (multiplication d'abord : 2 + 12)\n"
              "(2 + 3) * 4 = 20  (parenthèses d'abord : 5 * 4)\n"
              "10 - 2 ^ 3 = 2   (puissance d'abord : 10 - 8)\n"
              "(10 - 2) ^ 3 = 512  (parenthèses d'abord : 8³)\n\n"
              "Conseil : utilisez des parenthèses pour clarifier votre intention, même si "
              "elles ne sont pas strictement nécessaires. C'est plus lisible.",
        ),
        LessonSection(
          title: "La formule de calcul d'un cercle",
          content:
              'PRINT "=== CALCUL D\'UN CERCLE ==="\n'
              'INPUT "Entrez le rayon (en cm) : "; rayon\n'
              'pi = 3.14159265\n'
              'aire = pi * rayon ^ 2\n'
              'perimetre = 2 * pi * rayon\n'
              'PRINT ""\n'
              'PRINT "Aire du cercle : "; aire; " cm²"\n'
              'PRINT "Périmètre : "; perimetre; " cm"\n\n'
              "Ce programme utilise la puissance (^) pour calculer rayon². "
              "Notez l'utilisation de la variable pi pour stocker la constante. "
              "Vous pourriez aussi utiliser la fonction intégrée pi de certaines versions de BASIC.",
        ),
        LessonSection(
          title: "Les opérateurs de comparaison",
          content:
              "En plus des opérateurs mathématiques, BASIC fournit des opérateurs de comparaison "
              "qui retournent VRAI (True) ou FAUX (False) :\n\n"
              "=  Égal à : 5 = 5 → VRAI\n"
              "<> Différent de : 5 <> 3 → VRAI\n"
              "<  Inférieur à : 3 < 5 → VRAI\n"
              ">  Supérieur à : 5 > 3 → VRAI\n"
              "<= Inférieur ou égal : 5 <= 5 → VRAI\n"
              ">= Supérieur ou égal : 3 >= 5 → FAUX\n\n"
              "Exemple :\n"
              "age = 20\n"
              'IF age >= 18 THEN\n'
              '    PRINT "Vous êtes majeur"\n'
              "END IF\n\n"
              "Attention : ≠ ne fonctionne pas en BASIC. Utilisez <> pour « différent de ».",
        ),
        LessonSection(
          title: "Les opérateurs logiques",
          content:
              "Les opérateurs logiques permettent de combiner plusieurs conditions :\n\n"
              "AND (ET) : les deux conditions doivent être vraies.\n"
              "  5 > 3 AND 10 > 7 → VRAI (les deux sont vraies)\n"
              "  5 > 3 AND 10 < 7 → FAUX (une seule est vraie)\n\n"
              "OR (OU) : au moins une condition doit être vraie.\n"
              "  5 > 3 OR 10 < 7 → VRAI (la première est vraie)\n"
              "  5 < 3 OR 10 < 7 → FAUX (aucune n'est vraie)\n\n"
              "NOT (NON) : inverse le résultat.\n"
              "  NOT (5 > 3) → FAUX (5>3 est vrai, NOT l'inverse)\n\n"
              "Exemple :\n"
              'INPUT "Entrez votre âge : "; age\n'
              'INPUT "Avez-vous votre permis ? (1=oui, 0=non) "; permis\n'
              'IF age >= 18 AND permis = 1 THEN\n'
              '    PRINT "Vous pouvez conduire !"\n'
              "END IF",
          commonMistakes:
              "- Confondre = (comparaison) et = (affectation). En BASIC, le contexte détermine le sens.\n"
              "- Oublier les parenthèses dans les expressions complexes.\n"
              "- Utiliser AND au lieu de OR quand on veut « l'un ou l'autre ».",
          exercise:
              "Créez un programme qui :\n"
              "1. Calcule l'aire d'un rectangle (longueur × largeur).\n"
              "2. Convertit des euros en dollars (1 EUR = 1.08 USD).\n"
              "3. Calcule le volume d'un cylindre (π × r² × h).\n"
              "4. Demande l'âge et vérifie si la personne peut voter (≥18) ET s'inscrire "
              "à l'armée (≥18 et ≤25).",
        ),
      ],
    ),
    Lesson(
      id: 'fund_06',
      title: "Calculs et expressions",
      subtitle: "Utilisez BASIC comme une puissante calculatrice",
      level: 1,
      order: 6,
      category: "Fondamentaux",
      tags: const ['calculs', 'expressions', 'mathématiques', 'pratique'],
      sections: [
        LessonSection(
          title: "Les fonctions mathématiques de base",
          content:
              "BASIC fournit plusieurs fonctions mathématiques utiles :\n\n"
              "ABS(x) : valeur absolue (enlève le signe négatif)\n"
              "  ABS(-5) = 5\n"
              "  ABS(3) = 3\n\n"
              "INT(x) : partie entière (tronque les décimales)\n"
              "  INT(3.7) = 3\n"
              "  INT(-2.3) = -3\n\n"
              "SQR(x) : racine carrée\n"
              "  SQR(9) = 3\n"
              "  SQR(16) = 4\n\n"
              "RND : nombre aléatoire entre 0 et 1\n"
              "  RND génère un nombre comme 0.7283...\n\n"
              "SIN(x), COS(x), TAN(x) : fonctions trigonométriques (en radians).\n"
              "ATN(x) : arc tangente.\n"
              "LOG(x) : logarithme naturel.\n"
              "EXP(x) : exponentielle (e^x).",
        ),
        LessonSection(
          title: "Exemple : calculer le discriminant",
          content:
              "Le discriminant permet de résoudre une équation du second degré ax² + bx + c = 0 :\n\n"
              'PRINT "=== RÉSOLUTION DE ax² + bx + c = 0 ==="\n'
              'INPUT "Valeur de a : "; a\n'
              'INPUT "Valeur de b : "; b\n'
              'INPUT "Valeur de c : "; c\n'
              'discriminant = b ^ 2 - 4 * a * c\n'
              'PRINT "Discriminant = "; discriminant\n'
              'PRINT ""\n'
              'IF discriminant > 0 THEN\n'
              '    x1 = (-b + SQR(discriminant)) / (2 * a)\n'
              '    x2 = (-b - SQR(discriminant)) / (2 * a)\n'
              '    PRINT "Deux solutions :"\n'
              '    PRINT "x1 = "; x1\n'
              '    PRINT "x2 = "; x2\n'
              'ELSEIF discriminant = 0 THEN\n'
              '    x = -b / (2 * a)\n'
              '    PRINT "Une solution unique : x = "; x\n'
              'ELSE\n'
              '    PRINT "Pas de solution réelle"\n'
              "END IF\n\n"
              "Ce programme utilise les parenthèses, la puissance, SQR, et les conditions. "
              "C'est un excellent exercice de synthèse.",
        ),
        LessonSection(
          title: "Le nombre aléatoire (RND)",
          content:
              "RND génère un nombre aléatoire entre 0 et 1. Pour l'utiliser efficacement :\n\n"
              "Nombre aléatoire entre 1 et 6 (un dé) :\n"
              "de = INT(RND * 6) + 1\n\n"
              "Nombre aléatoire entre 1 et 100 :\n"
              "nombre = INT(RND * 100) + 1\n\n"
              "Pour générer un nombre aléatoire, il faut parfois initialiser le générateur :\n"
              "RANDOMIZE TIMER\n\n"
              "Exemple : un jeu de devinette :\n"
              'PRINT "=== JEUX DE DEVINETTE ==="\n'
              "RANDOMIZE TIMER\n"
              "secret = INT(RND * 100) + 1\n"
              'PRINT "J\'ai pensé à un nombre entre 1 et 100."\n'
              "essais = 0\n"
              "DO\n"
              '    INPUT "Votre proposition : "; tentative\n'
              "    essais = essais + 1\n"
              '    IF tentative < secret THEN\n'
              '        PRINT "C\'est plus !"\n'
              '    ELSEIF tentative > secret THEN\n'
              '        PRINT "C\'est moins !"\n'
              '    ELSE\n'
              '        PRINT "Bravo, vous avez trouvé en "; essais; " essais !"\n'
              "    END IF\n"
              "LOOP UNTIL tentative = secret",
        ),
        LessonSection(
          title: "Calculer des pourcentages",
          content:
              "Les pourcentages sont très utiles en programmation :\n"
              "Pourcentage de X par rapport à Y : (X / Y) * 100\n"
              "X% de Y : (Y * X) / 100\n\n"
              'PRINT "=== CALCUL DE POURCENTAGES ==="\n'
              'INPUT "Montant total : "; total\n'
              'INPUT "Pourcentage : "; pct\n'
              'resultat = (total * pct) / 100\n'
              'PRINT pct; "% de "; total; " = "; resultat\n'
              'PRINT ""\n'
              'PRINT "Voulez-vous calculer une réduction ?"\n'
              'INPUT "Réduction en % : "; reduction\n'
              'montant_reduit = total - resultat\n'
              'PRINT "Prix après réduction : "; montant_reduit',
        ),
        LessonSection(
          title: "Erreurs courantes en mathématiques",
          content:
              "1. Division par zéro :\n"
              "   10 / 0 → Erreur ! Toujours vérifier avant de diviser.\n\n"
              "2. Racine carrée d'un nombre négatif :\n"
              "   SQR(-4) → Erreur ! Utilisez ABS() ou vérifiez le signe.\n\n"
              "3. Arrondi incorrect :\n"
              "   INT(3.9) = 3, pas 4. INT tronque vers le bas.\n"
              "   Pour arrondir : INT(x + 0.5)\n\n"
              "4. Précision flottante :\n"
              "   0.1 + 0.2 peut donner 0.30000000000000004.\n"
              "   C'est un problème universel des ordinateurs, pas spécifique à BASIC.\n\n"
              "5. Oublier les parenthèses :\n"
              "   -3 ^ 2 = -9 (la puissance a la priorité)\n"
              "   (-3) ^ 2 = 9 (les parenthèses d'abord)",
          commonMistakes:
              "- Confondre INT (partie entière) et arrondi.\n"
              "- Utiliser / au lieu de \\ pour la division entière.\n"
              "- Oublier que RND nécessite RANDOMIZE pour être vraiment aléatoire.",
          exercise:
              "Créez un programme qui :\n"
              "1. Calcule l'IMC (poids en kg / taille² en mètres).\n"
              "2. Simule un lancer de deux dés et affiche la somme.\n"
              "3. Résout une équation du second degré saisie par l'utilisateur.\n"
              "4. Calcule le PGCD de deux nombres (utilisez la division euclidienne).",
        ),
      ],
    ),
  ];
}
