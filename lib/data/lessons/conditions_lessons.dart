import '../../models/lesson.dart';

List<Lesson> getConditionsLessons() {
  return [
    Lesson(
      id: 'cond_01',
      title: "Les conditions IF / THEN",
      subtitle: "Apprenez à faire prendre des décisions à votre programme",
      level: 2,
      order: 1,
      category: "Conditions",
      tags: const ['IF', 'THEN', 'condition', 'décision'],
      sections: [
        LessonSection(
          title: "Pourquoi les conditions sont essentielles",
          content:
              "Sans conditions, un programme exécute toujours les mêmes instructions dans le même ordre. "
              "C'est comme un robot qui suit un parcours fixe sans jamais dévier.\n\n"
              "Les conditions permettent au programme de prendre des décisions : SI quelque chose est "
              "vrai, ALORS faire quelque chose. C'est ce qui rend un programme intelligent et interactif.\n\n"
              "Dans la vie quotidienne, vous utilisez des conditions tout le temps :\n"
              "- S'il pleut, THEN prends un parapluie.\n"
              "- IF il est midi, THEN déjeuner.\n"
              "- IF tu as plus de 18 ans, THEN tu peux voter.\n\n"
              "En BASIC, on écrit cela avec IF...THEN.",
        ),
        LessonSection(
          title: "La syntaxe de base IF THEN",
          content:
              "La forme la plus simple :\n"
              "IF condition THEN instruction\n\n"
              "Exemple :\n"
              "age = 20\n"
              'IF age >= 18 THEN PRINT "Vous êtes majeur"\n\n'
              "Si la condition (age >= 18) est VRAIE, l'instruction s'exécute.\n"
              "Si la condition est FAUX, l'instruction est sautée.\n\n"
              "On peut aussi mettre l'instruction sur la ligne suivante :\n"
              "IF condition THEN\n"
              "    instruction\n"
              "END IF\n\n"
              "Cette forme est recommandée car elle est plus lisible, surtout "
              "quand il y a plusieurs instructions dans le bloc.",
        ),
        LessonSection(
          title: "IF THEN avec plusieurs instructions",
          content:
              "Quand vous avez plusieurs actions à faire si la condition est vraie, "
              "utilisez la forme multi-lignes :\n\n"
              "IF condition THEN\n"
              "    instruction1\n"
              "    instruction2\n"
              "    instruction3\n"
              "END IF\n\n"
              "Exemple :\n"
              'INPUT "Entrez votre âge : "; age\n'
              'IF age >= 18 THEN\n'
              '    PRINT "Vous êtes majeur !"\n'
              '    PRINT "Vous pouvez voter."\n'
              '    PRINT "Vous pouvez conduire."\n'
              "END IF\n\n"
              "Important : le mot-clé END IF est OBLIGATOIRE quand vous utilisez "
              "la forme multi-lignes. Sans lui, BASIC ne sait pas où le bloc se termine.",
        ),
        LessonSection(
          title: "Exemple pratique : vérifier un mot de passe",
          content:
              'PRINT "=== VÉRIFICATION DE MOT DE PASSE ==="\n'
              'INPUT "Entrez le mot de passe : "; motdepasse\$\n'
              'IF motdepasse\$ = "secret123" THEN\n'
              '    PRINT "Accès autorisé !"\n'
              '    PRINT "Bienvenue dans le système."\n'
              'ELSE\n'
              '    PRINT "Mot de passe incorrect !"\n'
              '    PRINT "Accès refusé."\n'
              "END IF\n\n"
              "Ce programme compare la saisie de l'utilisateur avec le mot de passe attendu. "
              "Si c'est exactement \"secret123\", l'accès est autorisé. Sinon, un message "
              "d'erreur s'affiche. C'est la base de la sécurité informatique.",
        ),
        LessonSection(
          title: "Erreurs courantes avec IF THEN",
          content:
              "1. Oublier END IF :\n"
              "   IF x > 5 THEN\n"
              '       PRINT "Grand"\n'
              "   → Erreur : END IF manquant\n\n"
              "2. Confondre = (affectation) et = (comparaison) :\n"
              "   IF x = 5 THEN  ← Ici, = est une comparaison\n"
              "   x = 5           ← Ici, = est une affectation\n"
              "   BASIC comprend la différence selon le contexte.\n\n"
              "3. Utiliser AND au lieu de OR :\n"
              "   IF age < 18 AND age > 65 THEN  ← Impossible !\n"
              "   IF age < 18 OR age > 65 THEN   ← Correct.\n\n"
              "4. Tester trop tard :\n"
              "   Ne pas vérifier si une division par zéro est possible avant de diviser.",
          exercise:
              "Créez un programme qui :\n"
              "1. Demande un nombre et affiche s'il est positif, négatif ou zéro.\n"
              "2. Demande l'âge et affifie une catégorie (enfant <12, ado 12-17, adulte ≥18).\n"
              "3. Demande une note et affiche Admis (≥10) ou Refusé (<10).",
        ),
      ],
    ),
    Lesson(
      id: 'cond_02',
      title: "IF / THEN / ELSE",
      subtitle: "Gérez les deux cas : vrai ou faux",
      level: 2,
      order: 2,
      category: "Conditions",
      tags: const ['IF', 'ELSE', 'condition', 'alternative'],
      sections: [
        LessonSection(
          title: "Le bloc ELSE : faire quelque chose si faux",
          content:
              "Parfois, vous voulez exécuter une action si la condition est vraie, "
              "et une AUTRE action si elle est fausse. C'est le rôle de ELSE.\n\n"
              "Syntaxe :\n"
              "IF condition THEN\n"
              "    instruction_si_vrai\n"
              "ELSE\n"
              "    instruction_si_faux\n"
              "END IF\n\n"
              "Exemple :\n"
              'INPUT "Entrez un nombre : "; n\n'
              'IF n >= 0 THEN\n'
              '    PRINT "C\'est un nombre positif ou zéro"\n'
              'ELSE\n'
              '    PRINT "C\'est un nombre négatif"\n'
              "END IF\n\n"
              "Quand n = 5, le programme affiche « C'est un nombre positif ou zéro ».\n"
              "Quand n = -3, le programme affiche « C'est un nombre négatif ».",
        ),
        LessonSection(
          title: "Programme de classification d'âge",
          content:
              'PRINT "=== CLASSIFICATION PAR ÂGE ==="\n'
              'INPUT "Entrez votre âge : "; age\n'
              'PRINT ""\n'
              'IF age < 0 THEN\n'
              '    PRINT "Erreur : âge invalide !"\n'
              'ELSEIF age < 13 THEN\n'
              '    PRINT "Catégorie : Enfant"\n'
              'ELSEIF age < 18 THEN\n'
              '    PRINT "Catégorie : Adolescent"\n'
              'ELSEIF age < 65 THEN\n'
              '    PRINT "Catégorie : Adulte"\n'
              'ELSE\n'
              '    PRINT "Catégorie : Senior"\n'
              "END IF\n\n"
              "Ce programme utilise ELSEIF pour tester plusieurs conditions en séquence. "
              "Dès qu'une condition est vraie, le bloc correspondant s'exécute et le reste est ignoré.",
        ),
        LessonSection(
          title: "Le mot-clé ELSEIF",
          content:
              "ELSEIF permet de tester plusieurs conditions sans imbriquer trop de IF. "
              "C'est plus propre et plus lisible.\n\n"
              "Sans ELSEIF (imbrication lourde) :\n"
              "IF x = 1 THEN\n"
              "    PRINT \"Un\"\n"
              "ELSE\n"
              "    IF x = 2 THEN\n"
              '        PRINT "Deux"\n'
              "    ELSE\n"
              "        IF x = 3 THEN\n"
              '            PRINT "Trois"\n'
              "        END IF\n"
              "    END IF\n"
              "END IF\n\n"
              "Avec ELSEIF (propre) :\n"
              "IF x = 1 THEN\n"
              '    PRINT "Un"\n'
              "ELSEIF x = 2 THEN\n"
              '    PRINT "Deux"\n'
              "ELSEIF x = 3 THEN\n"
              '    PRINT "Trois"\n'
              "END IF\n\n"
              "Les deux font exactement la même chose. Préférez toujours ELSEIF.",
        ),
        LessonSection(
          title: "Exemple : calculatrice avec menu",
          content:
              'PRINT "=== CALCULATRICE ==="\n'
              'PRINT "1. Addition"\n'
              'PRINT "2. Soustraction"\n'
              'PRINT "3. Multiplication"\n'
              'PRINT "4. Division"\n'
              'PRINT ""\n'
              'INPUT "Choisissez (1-4) : "; choix\n'
              'INPUT "Premier nombre : "; a\n'
              'INPUT "Deuxième nombre : "; b\n'
              'PRINT ""\n'
              'IF choix = 1 THEN\n'
              '    PRINT "Résultat : "; a + b\n'
              'ELSEIF choix = 2 THEN\n'
              '    PRINT "Résultat : "; a - b\n'
              'ELSEIF choix = 3 THEN\n'
              '    PRINT "Résultat : "; a * b\n'
              'ELSEIF choix = 4 THEN\n'
              '    IF b <> 0 THEN\n'
              '        PRINT "Résultat : "; a / b\n'
              '    ELSE\n'
              '        PRINT "Erreur : division par zéro !"\n'
              "    END IF\n"
              'ELSE\n'
              '    PRINT "Choix invalide !"\n'
              "END IF\n\n"
              "Notez la vérification de division par zéro à l'intérieur du bloc ELSEIF.",
        ),
        LessonSection(
          title: "Erreurs courantes avec ELSE",
          content:
              "1. Oublier END IF :\n"
              "   Chaque IF multi-lignes doit se terminer par END IF.\n\n"
              "2. Confondre ELSEIF avec ELSE IF (deux mots) :\n"
              '   En BASIC moderne : ELSEIF (un mot)\n'
              "   En ancien BASIC : ELSE IF (deux mots, nécessite END IF supplémentaire)\n\n"
              "3. L'ordre des ELSEIF compte :\n"
              "   IF age < 65 THEN ... ELSEIF age < 18 THEN ...\n"
              "   Si age = 10, la première condition (10 < 65) est VRAIE, donc le bloc "
              "des adults s'exécute. Mettez les conditions les plus spécifiques en premier.\n\n"
              "4. Oublier le cas ELSE :\n"
              "   Si aucune condition n'est remplie et qu'il n'y a pas de ELSE, rien ne se passe. "
              "C'est parfois voulu, mais souvent il vaut mieux gérer le cas par défaut.",
          exercise:
              "Créez un programme qui :\n"
              "1. Demande une note (0-20) et affiche la mention (Insuffisable <8, Passable 8-9, "
              "Assez Bien 10-11, Bien 12-13, Très Bien 14-15, Excellent ≥16).\n"
              "2. Demande le mois (1-12) et affiche la saison.\n"
              "3. Demande un caractère et affiche si c'est une voyelle ou une consonne.",
        ),
      ],
    ),
    Lesson(
      id: 'cond_03',
      title: "Conditions imbriquées",
      subtitle: "Combinez plusieurs niveaux de décisions",
      level: 2,
      order: 3,
      category: "Conditions",
      tags: const ['imbrication', 'conditions', 'complexité'],
      sections: [
        LessonSection(
          title: "Imbriquer des conditions",
          content:
              "Parfois, une condition dépend d'une autre condition. On peut alors imbriquer "
              "des blocs IF les uns dans les autres.\n\n"
              "Exemple :\n"
              'INPUT "Entrez votre âge : "; age\n'
              'IF age >= 0 THEN\n'
              '    IF age < 18 THEN\n'
              '        PRINT "Vous êtes mineur"\n'
              '        IF age < 13 THEN\n'
              '            PRINT "Enfant"\n'
              '        ELSE\n'
              '            PRINT "Adolescent"\n'
              "        END IF\n"
              '    ELSE\n'
              '        PRINT "Vous êtes majeur"\n'
              "    END IF\n"
              'ELSE\n'
              '    PRINT "Âge invalide"\n'
              "END IF\n\n"
              "Chaque IF imbriqué a son propre END IF. C'est important de bien les compter.",
        ),
        LessonSection(
          title: "Quand utiliser l'imbrication vs ELSEIF",
          content:
              "L'imbrication est utile quand la deuxième condition ne fait de sens "
              "que si la première est vraie.\n\n"
              "Exemple d'imbrication justifiée :\n"
              "IF age >= 18 THEN\n"
              "    IF permis = 1 THEN\n"
              '        PRINT "Vous pouvez conduire"\n'
              "    ELSE\n"
              '        PRINT "Vous êtes majeur mais sans permis"\n'
              "    END IF\n"
              "ELSE\n"
              '    PRINT "Vous êtes trop jeune pour conduire"\n'
              "END IF\n\n"
              "Ici, la vérification du permis n'a de sens que si on est majeur. "
              "L'imbrication est logique.\n\n"
              "Si les conditions sont indépendantes, préférez ELSEIF ou des variables temporaires.",
        ),
        LessonSection(
          title: "Programme complet : tarif de transport",
          content:
              'PRINT "=== TARIF DE TRANSPORT ==="\n'
              'INPUT "Âge du passager : "; age\n'
              'INPUT "Distance en km : "; distance\n'
              'INPUT "Carte de réduction ? (1=oui, 0=non) "; carte\n'
              'PRINT ""\n'
              'IF age < 0 OR distance <= 0 THEN\n'
              '    PRINT "Données invalides !"\n'
              'ELSE\n'
              '    IF age < 5 THEN\n'
              '        prix = 0\n'
              '        PRINT "Gratuit (moins de 5 ans)"\n'
              '    ELSEIF age < 12 THEN\n'
              '        prix = distance * 0.05\n'
              '        IF carte = 1 THEN prix = prix * 0.5\n'
              '        PRINT "Tarif enfant"\n'
              '    ELSEIF age < 26 THEN\n'
              '        prix = distance * 0.10\n'
              '        IF carte = 1 THEN prix = prix * 0.75\n'
              '        PRINT "Tarif jeune"\n'
              '    ELSEIF age >= 65 THEN\n'
              '        prix = distance * 0.08\n'
              '        IF carte = 1 THEN prix = prix * 0.6\n'
              '        PRINT "Tarif senior"\n'
              '    ELSE\n'
              '        prix = distance * 0.12\n'
              '        IF carte = 1 THEN prix = prix * 0.8\n'
              '        PRINT "Tarif adulte"\n'
              "    END IF\n"
              '    PRINT "Prix du billet : "; prix; " euros"\n'
              "END IF",
        ),
        LessonSection(
          title: "Bonnes pratiques pour les conditions complexes",
          content:
              "1. Limitez l'imbrication à 3 niveaux maximum.\n"
              "2. Utilisez des ELSEIF quand les alternatives sont mutuellement exclusives.\n"
              "3. Testez TOUS les cas : valide, invalide, limite.\n"
              "4. Écrivez d'abord le cas « normal », puis les cas spéciaux.\n"
              "5. Nommez vos variables de manière descriptive.\n"
              "6. Commentez la logique complexe.\n\n"
              "Si votre bloc IF fait plus de 20 lignes, envisagez de le découper "
              "en sous-programmes (SUB/FUNCTION) que nous verrons plus tard.",
        ),
        LessonSection(
          title: "Erreurs courantes avec l'imbrication",
          content:
              "1. Mélanger les END IF :\n"
              "   Chaque IF a son propre END IF. Comptez-les bien !\n"
              "   Si vous avez 3 IF, il vous faut 3 END IF.\n\n"
              "2. Confondre ELSE et ELSEIF :\n"
              "   ELSE = tout ce qui n'est pas traité avant.\n"
              "   ELSEIF = une nouvelle condition spécifique.\n\n"
              "3. Oublier que ELSEIF examine les conditions dans l'ordre :\n"
              "   La première condition vraie est exécutée, les autres sont ignorées.\n\n"
              "4. Conditions contradictoires :\n"
              "   IF x > 5 AND x < 3 THEN → Impossible ! Aucun nombre ne satisfait ça.",
          exercise:
              "Créez un programme de jeu de pierre-feuille-ciseaux :\n"
              "1. L'utilisateur choisit pierre (1), feuille (2) ou ciseaux (3).\n"
              "2. L'ordinateur choisit aléatoirement.\n"
              "3. Affichez le choix de chacun.\n"
              "4. Déterminez et affichez le gagnant.\n"
              "(Utilisez des conditions imbriquées pour comparer les choix.)",
        ),
      ],
    ),
    Lesson(
      id: 'cond_04',
      title: "Les opérateurs logiques avancés",
      subtitle: "AND, OR, NOT : combinez des conditions comme un pro",
      level: 2,
      order: 4,
      category: "Conditions",
      tags: const ['AND', 'OR', 'NOT', 'logique', 'comparaisons'],
      sections: [
        LessonSection(
          title: "AND : les deux conditions doivent être vraies",
          content:
              "AND vérifie que DEUX conditions sont vraies simultanément.\n\n"
              "Syntaxe :\n"
              "IF condition1 AND condition2 THEN\n\n"
              "Exemples :\n"
              "IF age >= 18 AND age <= 65 THEN\n"
              '    PRINT "Travailleur en âge de travailler"\n'
              "END IF\n\n"
              "IF temperature >= 20 AND temperature <= 30 THEN\n"
              '    PRINT "Température agréable"\n'
              "END IF\n\n"
              "Si l'une des deux conditions est FAUX, tout le AND est FAUX.\n"
              "Il faut que TOUT soit vrai pour que AND soit vrai.",
        ),
        LessonSection(
          title: "OR : au moins une condition est vraie",
          content:
              "OR vérifie qu'AU MOINS UNE des conditions est vraie.\n\n"
              "Syntaxe :\n"
              "IF condition1 OR condition2 THEN\n\n"
              "Exemples :\n"
              "IF jour\$ = \"samedi\" OR jour\$ = \"dimanche\" THEN\n"
              '    PRINT "C\'est le week-end !"\n'
              "END IF\n\n"
              "IF note < 8 OR absences > 5 THEN\n"
              '    PRINT "En danger d\'échec"\n'
              "END IF\n\n"
              "Si au moins une condition est vraie, OR est vrai. "
              "C'est seulement si les deux sont fausses que OR est faux.",
        ),
        LessonSection(
          title: "NOT : inverse le résultat",
          content:
              "NOT inverse un résultat : vrai devient faux, faux devient vrai.\n\n"
              "Exemples :\n"
              'IF NOT (age < 18) THEN\n'
              '    PRINT "Vous êtes majeur"\n'
              "END IF\n\n"
              "C'est la même chose que : IF age >= 18 THEN\n\n"
              "NOT est utile pour simplifier les tests négatifs :\n"
              "IF NOT (motdepasse\$ = \"admin\") THEN\n"
              '    PRINT "Mot de passe incorrect"\n'
              "END IF\n\n"
              "Plutôt que :\n"
              "IF motdepasse\$ <> \"admin\" THEN\n"
              '    PRINT "Mot de passe incorrect"\n'
              "END IF\n\n"
              "Les deux font la même chose. Choisissez la forme la plus lisible.",
        ),
        LessonSection(
          title: "Combiner AND, OR et NOT",
          content:
              "On peut combiner ces opérateurs dans des expressions complexes :\n\n"
              "IF (age >= 18 AND permis = 1) OR (age >= 16 AND accompagnant = 1) THEN\n"
              '    PRINT "Vous pouvez voyager"\n'
              "END IF\n\n"
              "Attention à l'ordre des opérations logiques :\n"
              "1. NOT (priorité la plus élevée)\n"
              "2. AND\n"
              "3. OR (priorité la plus basse)\n\n"
              "Utilisez des parenthèzes pour clarifier votre intention :\n"
              "IF (A AND B) OR (C AND D) THEN → plus lisible que A AND B OR C AND D\n\n"
              "Les parenthèses n'ajoutent pas de confusion et rendent le code plus sûr.",
        ),
        LessonSection(
          title: "Exemple : validation de formulaire",
          content:
              'PRINT "=== INSCRIPTION ==="\n'
              'INPUT "Nom (3 caractères min) : "; nom\$\n'
              'INPUT "Mot de passe (6 caractères min) : "; mdp\$\n'
              'INPUT "Confirmer le mot de passe : "; confirm\$\n'
              'INPUT "Âge (13-120) : "; age\n'
              'INPUT "Accepter les conditions ? (1=oui) "; accepte\n'
              'PRINT ""\n\n'
              'erreur = 0\n'
              'IF LEN(nom\$) < 3 THEN\n'
              '    PRINT "Erreur : nom trop court"\n'
              '    erreur = erreur + 1\n'
              "END IF\n"
              'IF LEN(mdp\$) < 6 THEN\n'
              '    PRINT "Erreur : mot de passe trop court"\n'
              '    erreur = erreur + 1\n'
              "END IF\n"
              'IF mdp\$ <> confirm\$ THEN\n'
              '    PRINT "Erreur : mots de passe différents"\n'
              '    erreur = erreur + 1\n'
              "END IF\n"
              'IF age < 13 OR age > 120 THEN\n'
              '    PRINT "Erreur : âge invalide"\n'
              '    erreur = erreur + 1\n'
              "END IF\n"
              'IF accepte <> 1 THEN\n'
              '    PRINT "Erreur : conditions non acceptées"\n'
              '    erreur = erreur + 1\n'
              "END IF\n\n"
              'IF erreur = 0 THEN\n'
              '    PRINT "Inscription réussie !"\n'
              'ELSE\n'
              '    PRINT erreur; " erreur(s) trouvée(s)"\n'
              "END IF",
          commonMistakes:
              "- Oublier les parenthèses dans les expressions complexes avec AND et OR.\n"
              "- Confondre AND et OR. Retenez : AND = les deux, OR = au moins un.\n"
              "- Utiliser NOT inutilement. Si possible, reformulez sans NOT pour plus de clarté.",
          exercise:
            "Créez un programme qui valide :\n"
            "1. Un âge compris entre 18 et 65 ET avec une pièce d'identité.\n"
            "2. Un score de jeu > 100 OU un nombre d'étoiles >= 5.\n"
            "3. Un nombre qui n'est PAS négatif ET n'est PAS zéro.",
        ),
      ],
    ),
    Lesson(
      id: 'cond_05',
      title: "Le SELECT CASE",
      subtitle: "Alternative élégante aux multiples ELSEIF",
      level: 2,
      order: 5,
      category: "Conditions",
      tags: const ['SELECT', 'CASE', 'alternative', 'switch'],
      sections: [
        LessonSection(
          title: "Quand utiliser SELECT CASE",
          content:
              "Quand vous testez une variable contre de nombreuses valeurs, SELECT CASE "
              "est plus propre que de multiples ELSEIF.\n\n"
              "Sans SELECT CASE :\n"
              "IF jour = 1 THEN\n"
              '    PRINT "Lundi"\n'
              "ELSEIF jour = 2 THEN\n"
              '    PRINT "Mardi"\n'
              "ELSEIF jour = 3 THEN\n"
              '    PRINT "Mercredi"\n'
              "... et ainsi de suite.\n\n"
              "Avec SELECT CASE :\n"
              "SELECT CASE jour\n"
              "    CASE 1\n"
              '        PRINT "Lundi"\n'
              "    CASE 2\n"
              '        PRINT "Mardi"\n'
              "    CASE 3\n"
              '        PRINT "Mercredi"\n'
              "    CASE ELSE\n"
              '        PRINT "Jour invalide"\n'
              "END SELECT\n\n"
              "C'est beaucoup plus lisible quand on teste une même variable.",
        ),
        LessonSection(
          title: "Syntaxe de SELECT CASE",
          content:
              "SELECT CASE variable\n"
              "    CASE valeur1\n"
              "        instructions\n"
              "    CASE valeur2\n"
              "        instructions\n"
              "    CASE ELSE\n"
              "        instructions (par défaut)\n"
              "END SELECT\n\n"
              "On peut aussi tester des plages :\n"
              "SELECT CASE age\n"
              "    CASE IS < 13\n"
              '        PRINT "Enfant"\n'
              "    CASE 13 TO 17\n"
              '        PRINT "Adolescent"\n'
              "    CASE 18 TO 64\n"
              '        PRINT "Adulte"\n'
              "    CASE IS >= 65\n"
              '        PRINT "Senior"\n'
              "END SELECT\n\n"
              "Les mots-clés IS et TO permettent de tester des plages facilement.",
        ),
        LessonSection(
          title: "Exemple : calculatrice avec SELECT",
          content:
              'PRINT "=== CALCULATRICE ==="\n'
              'INPUT "Opérateur (+, -, *, /) : "; op\$\n'
              'INPUT "Nombre 1 : "; a\n'
              'INPUT "Nombre 2 : "; b\n'
              'PRINT ""\n'
              'SELECT CASE op\$\n'
              '    CASE "+"\n'
              '        PRINT "Résultat : "; a + b\n'
              '    CASE "-"\n'
              '        PRINT "Résultat : "; a - b\n'
              '    CASE "*"\n'
              '        PRINT "Résultat : "; a * b\n'
              '    CASE "/"\n'
              '        IF b <> 0 THEN\n'
              '            PRINT "Résultat : "; a / b\n'
              '        ELSE\n'
              '            PRINT "Erreur : division par zéro"\n'
              "        END IF\n"
              '    CASE ELSE\n'
              '        PRINT "Opérateur invalide"\n'
              "END SELECT\n\n"
              "SELECT CASE est parfait pour ce type de menu où on teste une variable "
              "contre plusieurs valeurs possibles.",
        ),
        LessonSection(
          title: "SELECT CASE avec des chaînes",
          content:
              "SELECT CASE fonctionne aussi avec des chaînes de caractères :\n\n"
              'INPUT "Entrez une couleur : "; couleur\$\n'
              'SELECT CASE couleur\$\n'
              '    CASE "rouge"\n'
              '        PRINT "Vous choisissez le feu !"\n'
              '    CASE "vert"\n'
              '        PRINT "Allez-y !"\n'
              '    CASE "jaune"\n'
              '        PRINT "Attention !"\n'
              '    CASE ELSE\n'
              '        PRINT "Couleur inconnue"\n'
              "END SELECT\n\n"
              "Les comparaisons de chaînes sont insensibles à la casse dans certaines versions "
              "de BASIC, mais pas dans toutes. Vérifiez votre version.",
        ),
        LessonSection(
          title: "Erreurs courantes avec SELECT CASE",
          content:
              "1. Oublier END SELECT :\n"
              "   Chaque SELECT CASE doit se terminer par END SELECT.\n\n"
              "2. Oublier le cas par défaut :\n"
              "   CASE ELSE attrape toutes les valeurs non traitées. C'est recommandé.\n\n"
              "3. Utiliser SELECT CASE alors qu'IF est plus simple :\n"
              "   SELECT CASE est idéal quand on teste une même variable. "
              "Pour des conditions indépendantes, préférez IF.\n\n"
              "4. Doubler des cas :\n"
              "   Si une valeur correspond à plusieurs CASE, seul le premier est exécuté.",
          exercise:
              "Créez un programme qui :\n"
            "1. Demande un chiffre (0-9) et l'affiche en lettres (zéro, un, deux...).\n"
            "2. Demande une saison (1-4) et donne des conseils vestimentaires.\n"
            "3. Demande un opérateur mathématique et fait le calcul.",
        ),
      ],
    ),
  ];
}
