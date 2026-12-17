import '../../models/project.dart';
import '../../models/challenge.dart';
import '../../models/bug_hunter_level.dart';

List<Project> getAllProjects() {
  return [
    // ============================
    // MINI-PROJECTS (27)
    // ============================

    Project(
      id: 'mp_01',
      title: 'Hello World personnalisé',
      description: 'Créer un programme qui affiche un message personnalisé avec le nom de l\'utilisateur.',
      difficulty: 'facile',
      difficultyLevel: 1,
      requiredSkills: ['PRINT', 'INPUT'],
      objective: 'Apprendre à utiliser PRINT et INPUT pour interagir avec l\'utilisateur.',
      specifications: [
        'Demander le prénom de l\'utilisateur avec INPUT',
        'Afficher "Bonjour, [prénom] !" avec PRINT',
        'Ajouter une seconde ligne "Bienvenue dans le monde du BASIC !"',
      ],
      steps: [
        'Utiliser INPUT pour demander le prénom',
        'Stocker la réponse dans une variable chaîne (NOM\$)',
        'Utiliser PRINT avec la variable pour afficher le message',
        'Ajouter une seconde ligne de message',
      ],
      hint: 'Pensez à utiliser INPUT "texte :", NOM\$ pour demander et stocker le prénom.',
      solution: '''10 PRINT "=== HELLO WORLD PERSONNALISÉ ==="
20 INPUT "Entrez votre prénom : ", NOM\$
30 PRINT "Bonjour, " + NOM\$ + " !"
40 PRINT "Bienvenue dans le monde du BASIC !"
50 END''',
      explanation: 'Ce programme démontre les bases de l\'interaction : INPUT demande une saisie, la stocke dans NOM\$, puis PRINT affiche le message personnalisé en concaténant les chaînes avec l\'opérateur +.',
      improvements: [
        'Ajouter une deuxième variable pour le nom de famille',
        'Afficher la date du jour',
        'Ajouter un compteur de visiteurs',
        'Personnaliser le message selon l\'heure de la journée',
      ],
      order: 1,
    ),

    Project(
      id: 'mp_02',
      title: 'Calculatrice',
      description: 'Créer une calculatrice simple qui effectue les 4 opérations de base.',
      difficulty: 'facile',
      difficultyLevel: 1,
      requiredSkills: ['INPUT', 'PRINT', 'Variables', 'Opérateurs arithmétiques'],
      objective: 'Maîtriser les opérations arithmétiques et la gestion des entrées utilisateur.',
      specifications: [
        'Demander deux nombres à l\'utilisateur',
        'Proposer un menu avec 4 opérations : +, -, *, /',
        'Afficher le résultat de l\'opération choisie',
        'Gérer la division par zéro',
      ],
      steps: [
        'Demander le premier nombre et le stocker dans A',
        'Demander le second nombre et le stocker dans B',
        'Afficher le menu des opérations',
        'Demander le choix de l\'utilisateur',
        'Exécuter l\'opération correspondante',
        'Afficher le résultat',
      ],
      hint: 'Utilisez des variables pour stocker les nombres et un IF THEN ELSE pour le menu.',
      solution: '''10 PRINT "=== CALCULATRICE ==="
20 INPUT "Premier nombre : ", A
30 INPUT "Deuxième nombre : ", B
40 PRINT "Choisissez une opération :"
50 PRINT "1 - Addition"
60 PRINT "2 - Soustraction"
70 PRINT "3 - Multiplication"
80 PRINT "4 - Division"
90 INPUT "Votre choix (1-4) : ", CHOIX
100 IF CHOIX = 1 THEN R = A + B
110 IF CHOIX = 2 THEN R = A - B
120 IF CHOIX = 3 THEN R = A * B
130 IF CHOIX = 4 THEN GOSUB 200
140 PRINT "Résultat : "; R
150 END
200 IF B = 0 THEN PRINT "Erreur : Division par zéro !" : RETURN
210 R = A / B
220 RETURN''',
      explanation: 'Le programme utilise INPUT pour les entrées, un menu avec PRINT, et des IF THEN pour exécuter le bon calcul. La division par zéro est gérée dans un sous-programme (GOSUB).',
      improvements: [
        'Ajouter la puissance (A ^ B)',
        'Ajouter le modulo (A MOD B)',
        'Permettre de faire plusieurs calculs sans relancer',
        'Ajouter l\'historique des calculs',
      ],
      order: 2,
    ),

    Project(
      id: 'mp_03',
      title: 'Calcul de TVA',
      description: 'Calculer le montant de la TVA et le prix TTC à partir d\'un prix HT.',
      difficulty: 'facile',
      difficultyLevel: 2,
      requiredSkills: ['INPUT', 'PRINT', 'Calculs', 'Pourcentages'],
      objective: 'Appliquer les pourcentages dans un contexte réel et pratiquer les entrées utilisateur.',
      specifications: [
        'Demander le prix hors taxes (HT)',
        'Demander le taux de TVA (20% par défaut)',
        'Calculer le montant de la TVA : TTC = HT × taux / 100',
        'Calculer le prix TTC : TTC = HT + TVA',
        'Afficher les résultats formatés',
      ],
      steps: [
        'Demander le prix HT à l\'utilisateur',
        'Demander le taux de TVA',
        'Calculer la TVA = HT × taux / 100',
        'Calculer le TTC = HT + TVA',
        'Afficher TVA et TTC',
      ],
      hint: 'La formule est : TVA = prix HT × taux / 100.',
      solution: '''10 PRINT "=== CALCUL DE TVA ==="
20 INPUT "Prix hors taxes (HT) : ", HT
30 INPUT "Taux de TVA (%) : ", TAUX
40 TVA = HT * TAUX / 100
50 TTC = HT + TVA
60 PRINT "Prix HT  : "; HT; " €"
70 PRINT "TVA ("; TAUX; "%) : "; TVA; " €"
80 PRINT "Prix TTC : "; TTC; " €"
90 END''',
      explanation: 'Le programme demande le prix HT et le taux de TVA, puis applique les formules mathématiques. Les variables stockent les résultats intermédiaires pour un affichage clair.',
      improvements: [
        'Ajouter une liste de taux prédéfinis (5.5%, 10%, 20%)',
        'Permettre le calcul inverse (TTC vers HT)',
        'Ajouter la marge bénéficiaire',
        'Exporter les résultats dans un fichier',
      ],
      order: 3,
    ),

    Project(
      id: 'mp_04',
      title: 'Convertisseur Celsius/Fahrenheit',
      description: 'Convertir des températures entre Celsius et Fahrenheit.',
      difficulty: 'facile',
      difficultyLevel: 2,
      requiredSkills: ['INPUT', 'PRINT', 'IF THEN', 'Calculs'],
      objective: 'Pratiquer les conditions et les formules mathématiques dans un cas concret.',
      specifications: [
        'Proposer le choix Celsius vers Fahrenheit ou inversement',
        'Formule C vers F : F = C × 9/5 + 32',
        'Formule F vers C : C = (F - 32) × 5/9',
        'Afficher le résultat avec l\'unité',
      ],
      steps: [
        'Afficher le menu de choix de conversion',
        'Demander la température à convertir',
        'Appliquer la formule correspondante',
        'Afficher le résultat avec l\'unité appropriée',
      ],
      hint: 'Les deux formules sont différentes. Assurez-vous d\'utiliser la bonne.',
      solution: '''10 PRINT "=== CONVERTISSEUR DE TEMPÉRATURE ==="
20 PRINT "1 - Celsius vers Fahrenheit"
30 PRINT "2 - Fahrenheit vers Celsius"
40 INPUT "Votre choix : ", CHOIX
50 IF CHOIX = 1 THEN GOSUB 100
60 IF CHOIX = 2 THEN GOSUB 200
70 END
100 INPUT "Température en °C : ", C
110 F = C * 9 / 5 + 32
120 PRINT C; " °C = "; F; " °F"
130 RETURN
200 INPUT "Température en °F : ", F
210 C = (F - 32) * 5 / 9
220 PRINT F; " °F = "; C; " °C"
230 RETURN''',
      explanation: 'Deux sous-programmes gèrent chaque type de conversion. Chaque formule est appliquée correctement selon le choix de l\'utilisateur. L\'utilisation de GOSUB organise bien le code.',
      improvements: [
        'Ajouter Kelvin',
        'Afficher des descriptions ("C\'est glacé !", "C\'est chaud !")',
        'Ajouter un historique des conversions',
        'Permettre des conversions en chaîne',
      ],
      order: 4,
    ),

    Project(
      id: 'mp_05',
      title: 'Pair ou impair',
      description: 'Déterminer si un nombre saisi par l\'utilisateur est pair ou impair.',
      difficulty: 'facile',
      difficultyLevel: 2,
      requiredSkills: ['INPUT', 'IF THEN', 'MOD', 'Conditions'],
      objective: 'Comprendre l\'opérateur modulo et les conditions.',
      specifications: [
        'Demander un nombre entier à l\'utilisateur',
        'Utiliser MOD 2 pour tester la parité',
        'Afficher "Pair" ou "Impair"',
        'Permettre de tester plusieurs nombres',
      ],
      steps: [
        'Demander un nombre à l\'utilisateur',
        'Calculer le reste de la division par 2 avec MOD',
        'Si le reste est 0, le nombre est pair',
        'Sinon, le nombre est impair',
        'Permettre de recommencer',
      ],
      hint: 'N MOD 2 retourne le reste de la division de N par 2.',
      solution: '''10 PRINT "=== PAIR OU IMPAIR ==="
20 INPUT "Entrez un nombre entier : ", N
30 IF N MOD 2 = 0 THEN PRINT N; " est pair"
40 IF N MOD 2 <> 0 THEN PRINT N; " est impair"
50 INPUT "Tester un autre nombre ? (O/N) : ", REP\$
60 IF REP\$ = "O" THEN GOTO 20
70 PRINT "Au revoir !"
80 END''',
      explanation: 'L\'opérateur MOD calcule le reste de la division entière. Si N MOD 2 = 0, le nombre est divisible par 2, donc pair. Sinon, il est impair.',
      improvements: [
        'Tester si un nombre est premier',
        'Tester la divisibilité par 3, 5, etc.',
        'Compter combien de nombres pairs/impairs ont été saisis',
        'Ajouter la gestion des nombres négatifs',
      ],
      order: 5,
    ),

    Project(
      id: 'mp_06',
      title: 'Table de multiplication',
      description: 'Afficher la table de multiplication d\'un nombre choisi par l\'utilisateur.',
      difficulty: 'facile',
      difficultyLevel: 2,
      requiredSkills: ['FOR...NEXT', 'PRINT', 'INPUT', 'Boucles'],
      objective: 'Maîtriser les boucles FOR pour répéter des opérations.',
      specifications: [
        'Demander le nombre dont on veut la table',
        'Demander la limite (jusqu\'à quelle multiplication)',
        'Afficher chaque ligne : "N × I = R"',
        'Utiliser une boucle FOR',
      ],
      steps: [
        'Demander le nombre N',
        'Demander la limite L',
        'Créer une boucle FOR de 1 à L',
        'Dans la boucle, calculer R = N × I',
        'Afficher "N × I = R"',
      ],
      hint: 'La boucle FOR I = 1 TO L parcourt toutes les multiplications.',
      solution: '''10 PRINT "=== TABLE DE MULTIPLICATION ==="
20 INPUT "Nombre : ", N
30 INPUT "Jusqu'à : ", L
40 PRINT "--- Table de " + STR\$(N) + " ---"
50 FOR I = 1 TO L
60 R = N * I
70 PRINT N; " x "; I; " = "; R
80 NEXT I
90 END''',
      explanation: 'La boucle FOR parcourt les valeurs de 1 à L. À chaque itération, on calcule le produit et on affiche la ligne de la table. STR\$ convertit N en chaîne pour la concaténation.',
      improvements: [
        'Afficher les tables de 1 à 10 en une fois',
        'Mise en forme alignée avec des espaces',
        'Permettre de sauvegarder la table',
        'Ajouter les divisions',
      ],
      order: 6,
    ),

    Project(
      id: 'mp_07',
      title: 'Compte à rebours',
      description: 'Créer un compte à rebours de 10 à 0 avec un message final.',
      difficulty: 'facile',
      difficultyLevel: 3,
      requiredSkills: ['FOR...NEXT', 'PRINT', 'Boucles'],
      objective: 'Utiliser une boucle dégressive et le timing.',
      specifications: [
        'Partir de 10 et compter jusqu\'à 0',
        'Afficher chaque nombre sur une ligne',
        'Ajouter un message spécial à 0',
        'Utiliser une boucle FOR dégressive',
      ],
      steps: [
        'Utiliser FOR I = 10 TO 0 STEP -1',
        'Afficher I à chaque itération',
        'Vérifier si I = 0 pour le message final',
        'Afficher "Décollage !" ou autre message',
      ],
      hint: 'Pour décroître avec FOR, utilisez STEP -1.',
      solution: '''10 PRINT "=== COMPTE À REBOURS ==="
20 PRINT "Préparez-vous..."
30 FOR I = 10 TO 0 STEP -1
40 PRINT I
50 NEXT I
60 PRINT "*** DÉCOLLAGE ! ***"
70 END''',
      explanation: 'La boucle FOR avec STEP -1 décrémente la variable I de 1 à chaque itération. Elle part de 10 et s\'arrête quand I atteint 0, puis le message final s\'affiche.',
      improvements: [
        'Ajouter des délais entre chaque nombre',
        'Ajouter des messages intermédiaires ("5... attention!")',
        'Permettre de choisir le départ',
        'Ajouter un son à chaque nombre',
      ],
      order: 7,
    ),

    Project(
      id: 'mp_08',
      title: 'Jeu du nombre mystère',
      description: 'Un jeu où l\'ordinateur choisit un nombre aléatoire et le joueur doit le deviner.',
      difficulty: 'moyen',
      difficultyLevel: 3,
      requiredSkills: ['RND', 'WHILE', 'IF THEN', 'INPUT', 'Variables'],
      objective: 'Combiner aléatoire, boucles et conditions dans un jeu interactif.',
      specifications: [
        'Générer un nombre aléatoire entre 1 et 100',
        'Demander des essais au joueur',
        'Indiquer "Plus grand" ou "Plus petit"',
        'Compter le nombre d\'essais',
        'Afficher un message de victoire avec le score',
      ],
      steps: [
        'Générer le nombre mystère avec INT(RND(1) * 100) + 1',
        'Créer une boucle WHILE pour les essais',
        'Demander la proposition du joueur',
        'Comparer et donner un indice',
        'Incrémenter le compteur d\'essais',
        'Vérifier la victoire',
      ],
      hint: 'RND(1) retourne un nombre entre 0 et 1. Multipliez par 100 et arrondissez.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== NOMBRE MYSTÈRE ==="
20 PRINT "Je pense à un nombre entre 1 et 100..."
30 SECRET = INT(RND(1) * 100) + 1
40 ESSAIS = 0
50 INPUT "Votre proposition : ", N
60 ESSAIS = ESSAIS + 1
70 IF N = SECRET THEN GOTO 120
80 IF N < SECRET THEN PRINT "Plus grand !"
90 IF N > SECRET THEN PRINT "Plus petit !"
100 GOTO 50
120 PRINT "Bravo ! Vous avez trouvé en "; ESSAIS; " essais !"
130 PRINT "Le nombre était : "; SECRET
140 END''',
      explanation: 'Le nombre secret est généré aléatoirement. La boucle demander des essais, compare chaque proposition, et guide le joueur avec des indices. Le compteur d\'essais suit la performance.',
      improvements: [
        'Ajouter plusieurs niveaux de difficulté (1-50, 1-200, 1-1000)',
        'Ajouter un record d\'essais',
        'Permettre de rejouer',
        'Ajouter un mode duel',
      ],
      order: 8,
    ),

    Project(
      id: 'mp_09',
      title: 'Pierre-feuille-ciseaux',
      description: 'Jouer à pierre-feuille-ciseaux contre l\'ordinateur.',
      difficulty: 'moyen',
      difficultyLevel: 3,
      requiredSkills: ['RND', 'IF THEN', 'INPUT', 'Variables', 'Conditions'],
      objective: 'Créer un jeu interactif avec des choix aléatoires et des conditions complexes.',
      specifications: [
        'L\'ordinateur choisit aléatoirement pierre, feuille ou ciseaux',
        'Le joueur fait son choix',
        'Comparer les choix et déterminer le gagnant',
        'Gérer les égalités',
        'Garder un score',
      ],
      steps: [
        'Générer le choix de l\'ordinateur avec RND',
        'Demander le choix du joueur',
        'Définir les règles de victoire',
        'Comparer et afficher le résultat',
        'Mettre à jour le score',
      ],
      hint: 'Attribuez un nombre à chaque choix : 1=pierre, 2=feuille, 3=ciseaux.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== PIERRE-FEUILLE-CISEAUX ==="
20 JSCORE = 0
30 OSCORE = 0
40 PRINT "1-Pierre  2-Feuille  3-Ciseaux"
50 INPUT "Votre choix : ", J
60 O = INT(RND(1) * 3) + 1
70 IF O = 1 THEN PRINT "L'ordinateur joue : Pierre"
80 IF O = 2 THEN PRINT "L'ordinateur joue : Feuille"
90 IF O = 3 THEN PRINT "L'ordinateur joue : Ciseaux"
100 IF J = O THEN PRINT "Égalité !" : GOTO 160
110 IF J = 1 AND O = 3 THEN PRINT "Vous gagnez !" : JSCORE = JSCORE + 1 : GOTO 160
120 IF J = 2 AND O = 1 THEN PRINT "Vous gagnez !" : JSCORE = JSCORE + 1 : GOTO 160
130 IF J = 3 AND O = 2 THEN PRINT "Vous gagnez !" : JSCORE = JSCORE + 1 : GOTO 160
140 PRINT "L'ordinateur gagne !"
150 OSCORE = OSCORE + 1
160 PRINT "Score - Vous : "; JSCORE; " Ordinateur : "; OSCORE
170 INPUT "Rejouer ? (O/N) : ", REP\$
180 IF REP\$ = "O" THEN GOTO 40
190 END''',
      explanation: 'Le choix de l\'ordinateur est généré aléatoirement. Les règles sont codées avec des IF THEN : pierre bat ciseaux, feuille bat pierre, ciseaux battent feuille.',
      improvements: [
        'Ajouter les figures spéciales (l\'autre, le puit)',
        'Mode "meilleur des 3"',
        'Ajouter une animation de jeu',
        'Historique des parties',
      ],
      order: 9,
    ),

    Project(
      id: 'mp_10',
      title: 'Jeu de dés',
      description: 'Lancer deux dés et afficher le résultat avec le total.',
      difficulty: 'moyen',
      difficultyLevel: 3,
      requiredSkills: ['RND', 'PRINT', 'Variables', 'IF THEN'],
      objective: 'Générer des nombres aléatoires et les combiner.',
      specifications: [
        'Simuler le lancer de deux dés (1-6 chacun)',
        'Afficher chaque dé',
        'Calculer et afficher le total',
        'Détecter les doubles',
        'Permettre de relancer',
      ],
      steps: [
        'Générer le premier dé avec INT(RND(1)*6)+1',
        'Générer le deuxième dé de la même manière',
        'Calculer le total',
        'Vérifier si c\'est un double',
        'Afficher les résultats',
      ],
      hint: 'INT(RND(1)*6)+1 génère un nombre aléatoire entre 1 et 6.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== JEU DE DÉS ==="
20 D1 = INT(RND(1) * 6) + 1
30 D2 = INT(RND(1) * 6) + 1
40 T = D1 + D2
50 PRINT "Dé 1 : "; D1
60 PRINT "Dé 2 : "; D2
70 PRINT "Total : "; T
80 IF D1 = D2 THEN PRINT "*** DOUBLE ! ***"
90 INPUT "Relancer ? (O/N) : ", REP\$
100 IF REP\$ = "O" THEN GOTO 20
110 END''',
      explanation: 'Chaque dé est simulé avec RND. Le total est la somme des deux dés. La détection de double compare les deux valeurs.',
      improvements: [
        'Ajouter le jeu "Craps"',
        'Statistiques sur 100 lancers',
        'Mode plusieurs joueurs',
        'Graphisme des dés',
      ],
      order: 10,
    ),

    Project(
      id: 'mp_11',
      title: 'Quiz',
      description: 'Un quiz interactif avec des questions à choix multiples et un score.',
      difficulty: 'moyen',
      difficultyLevel: 4,
      requiredSkills: ['INPUT', 'IF THEN', 'Variables', 'Boucles', 'Tableaux'],
      objective: 'Créer un quiz complet avec gestion du score et des questions multiples.',
      specifications: [
        'Poser au moins 5 questions à choix multiples',
        'Vérifier les réponses',
        'Garder un score',
        'Afficher le résultat final',
        'Donner les bonnes réponses en cas d\'erreur',
      ],
      steps: [
        'Préparer les questions et réponses',
        'Créer une boucle pour chaque question',
        'Demander la réponse',
        'Comparer et mettre à jour le score',
        'Afficher le résultat final',
      ],
      hint: 'Utilisez un tableau pour stocker les questions et réponses.',
      solution: '''10 PRINT "=== QUIZ EN BASIC ==="
20 SCORE = 0
30 PRINT "Q1: Quelle commande affiche du texte ?"
40 PRINT "1-PRINT  2-INPUT  3-GOTO  4-END"
50 INPUT "Réponse : ", R
60 IF R = 1 THEN SCORE = SCORE + 1 : PRINT "Correct !" : GOTO 90
70 PRINT "Faux ! La bonne réponse est PRINT"
80 PRINT ""
90 PRINT "Q2: Quelle fonction génère un nombre aléatoire ?"
100 PRINT "1-INT  2-RND  3-SQR  4-LEN"
110 INPUT "Réponse : ", R
120 IF R = 2 THEN SCORE = SCORE + 1 : PRINT "Correct !" : GOTO 150
130 PRINT "Faux ! La bonne réponse est RND"
140 PRINT ""
150 PRINT "Q3: Comment déclarer un tableau ?"
160 PRINT "1-ARRAY  2-NEW  3-DIM  4-CREATE"
170 INPUT "Réponse : ", R
180 IF R = 3 THEN SCORE = SCORE + 1 : PRINT "Correct !" : GOTO 210
190 PRINT "Faux ! La bonne réponse est DIM"
200 PRINT ""
210 PRINT "Q4: Que fait FOR I = 1 TO 5 ?"
220 PRINT "1-Boucle 5 fois  2-Boucle 1 fois  3-Arrête le programme  4-Rien"
230 INPUT "Réponse : ", R
240 IF R = 1 THEN SCORE = SCORE + 1 : PRINT "Correct !" : GOTO 270
250 PRINT "Faux ! La boucle s'exécute 5 fois"
260 PRINT ""
270 PRINT "Q5: MOD retourne quoi ?"
280 PRINT "1-Le produit  2-Le reste  3-La moyenne  4-Le quotient"
290 INPUT "Réponse : ", R
300 IF R = 2 THEN SCORE = SCORE + 1 : PRINT "Correct !" : GOTO 330
310 PRINT "Faux ! MOD retourne le reste de la division"
320 PRINT ""
330 PRINT "=== RÉSULTAT ==="
340 PRINT "Score : "; SCORE; "/5"
350 IF SCORE = 5 THEN PRINT "Parfait !"
360 IF SCORE >= 3 AND SCORE < 5 THEN PRINT "Bien !"
370 IF SCORE < 3 THEN PRINT "À améliorer !"
380 END''',
      explanation: 'Chaque question suit le même schéma : affichage, saisie, vérification. Le score est incrémenté à chaque bonne réponse. Les questions couvrent les bases du BASIC.',
      improvements: [
        'Utiliser des tableaux pour les questions',
        'Ajouter un timer',
        'Ajouter des catégories',
        'Sauvegarder les scores',
      ],
      order: 11,
    ),

    Project(
      id: 'mp_12',
      title: 'Générateur de mot de passe',
      description: 'Générer des mots de passe aléatoires de longueur variable.',
      difficulty: 'moyen',
      difficultyLevel: 4,
      requiredSkills: ['RND', 'FOR...NEXT', 'Chaînes', 'LEN'],
      objective: 'Manipuler les chaînes de caractères et la génération aléatoire.',
      specifications: [
        'Demander la longueur souhaitée',
        'Inclure lettres majuscules, minuscules et chiffres',
        'Générer des caractères aléatoirement',
        'Afficher le mot de passe généré',
        'Permettre de générer plusieurs mots de passe',
      ],
      steps: [
        'Définir les jeux de caractères (majuscules, minuscules, chiffres)',
        'Demander la longueur',
        'Boucle pour chaque caractère',
        'Choisir aléatoirement un caractère',
        'Construire la chaîne résultat',
      ],
      hint: 'Utilisez une chaîne contenant tous les caractères possibles et RND pour en choisir un au hasard.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== GÉNÉRATEUR DE MOT DE PASSE ==="
20 LET CHARS\$ = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
30 LET NCHARS = LEN(CHARS\$)
40 INPUT "Longueur du mot de passe : ", L
50 LET MOT\$ = ""
60 FOR I = 1 TO L
70 LET P = INT(RND(1) * NCHARS) + 1
80 LET MOT\$ = MOT\$ + MID\$(CHARS\$, P, 1)
90 NEXT I
100 PRINT "Mot de passe généré : "; MOT\$
110 INPUT "Générer un autre ? (O/N) : ", REP\$
120 IF REP\$ = "O" THEN GOTO 50
130 END''',
      explanation: 'Le programme construit le mot de passe caractère par caractère. À chaque itération, il choisit un caractère aléatoire dans la chaîne CHARS\$ avec MID\$ et l\'ajoute au résultat.',
      improvements: [
        'Exclure les caractères ambigus (0/O, l/1)',
        'Forcer au moins une majuscule et un chiffre',
        'Calculer la force du mot de passe',
        'Permettre d\'exclure certains caractères',
      ],
      order: 12,
    ),

    Project(
      id: 'mp_13',
      title: 'Convertisseur d\'unités',
      description: 'Convertir entre différentes unités de mesure (longueur, poids, volume).',
      difficulty: 'moyen',
      difficultyLevel: 4,
      requiredSkills: ['IF THEN', 'INPUT', 'Calculs', 'Menu'],
      objective: 'Créer un menu multi-niveaux et gérer de multiples conversions.',
      specifications: [
        'Menu principal : Longueur, Poids, Volume',
        'Sous-menus avec les conversions disponibles',
        'Appliquer les facteurs de conversion',
        'Afficher le résultat avec les unités',
      ],
      steps: [
        'Afficher le menu principal',
        'Selon le choix, afficher le sous-menu',
        'Demander la valeur à convertir',
        'Appliquer le facteur de conversion',
        'Afficher le résultat',
      ],
      hint: 'Créez des sous-programmes (GOSUB) pour chaque catégorie.',
      solution: '''10 PRINT "=== CONVERTISSEUR D'UNITÉS ==="
20 PRINT "1 - Longueur"
30 PRINT "2 - Poids"
40 PRINT "3 - Volume"
50 INPUT "Choix : ", C
60 IF C = 1 THEN GOSUB 100
70 IF C = 2 THEN GOSUB 200
80 IF C = 3 THEN GOSUB 300
90 END
100 PRINT "--- LONGUEUR ---"
110 PRINT "1-m vers cm  2-cm vers m  3-km vers m"
120 INPUT "Choix : ", SC
130 INPUT "Valeur : ", V
140 IF SC = 1 THEN PRINT V; " m = "; V*100; " cm"
150 IF SC = 2 THEN PRINT V; " cm = "; V/100; " m"
160 IF SC = 3 THEN PRINT V; " km = "; V*1000; " m"
170 RETURN
200 PRINT "--- POIDS ---"
210 PRINT "1-kg vers g  2-g vers kg  3-lb vers kg"
220 INPUT "Choix : ", SC
230 INPUT "Valeur : ", V
240 IF SC = 1 THEN PRINT V; " kg = "; V*1000; " g"
250 IF SC = 2 THEN PRINT V; " g = "; V/1000; " kg"
260 IF SC = 3 THEN PRINT V; " lb = "; V*0.4536; " kg"
270 RETURN
300 PRINT "--- VOLUME ---"
310 PRINT "1-L vers mL  2-mL vers L"
320 INPUT "Choix : ", SC
330 INPUT "Valeur : ", V
340 IF SC = 1 THEN PRINT V; " L = "; V*1000; " mL"
350 IF SC = 2 THEN PRINT V; " mL = "; V/1000; " L"
360 RETURN''',
      explanation: 'Le programme utilise des sous-programmes (GOSUB) pour chaque catégorie. Chaque sous-programme gère ses propres conversions avec les facteurs appropriés.',
      improvements: [
        'Ajouter la température',
        'Ajouter les conversions d\'aires',
        'Permettre les conversions en chaîne',
        'Sauvegarder les conversions fréquentes',
      ],
      order: 13,
    ),

    Project(
      id: 'mp_14',
      title: 'Gestionnaire de notes',
      description: 'Saisir, stocker et calculer la moyenne de notes d\'un élève.',
      difficulty: 'moyen',
      difficultyLevel: 4,
      requiredSkills: ['DIM', 'FOR...NEXT', 'INPUT', 'Calculs', 'Tableaux'],
      objective: 'Manipuler des tableaux pour stocker et analyser des données.',
      specifications: [
        'Demander le nombre de notes',
        'Saisir chaque note',
        'Calculer la moyenne',
        'Trouver la note max et min',
        'Afficher un bilan complet',
      ],
      steps: [
        'Demander le nombre de notes',
        'Déclarer un tableau de cette taille',
        'Remplir le tableau avec les notes',
        'Calculer la somme et la moyenne',
        'Trouver max et min en parcourant le tableau',
        'Afficher le bilan',
      ],
      hint: 'Utilisez DIM pour déclarer le tableau et FOR pour le remplir.',
      solution: '''10 PRINT "=== GESTIONNAIRE DE NOTES ==="
20 INPUT "Nombre de notes : ", N
25 IF N < 1 THEN PRINT "Il faut au moins une note." : GOTO 20
30 DIM NOTES(N)
40 SOMME = 0
50 MAX = 0
60 MIN = 20
70 FOR I = 1 TO N
80 PRINT "Note "; I; " : ";
90 INPUT "", NOTES(I)
100 SOMME = SOMME + NOTES(I)
110 IF NOTES(I) > MAX THEN MAX = NOTES(I)
120 IF NOTES(I) < MIN THEN MIN = NOTES(I)
130 NEXT I
140 MOY = SOMME / N
150 PRINT ""
160 PRINT "=== BILAN ==="
170 FOR I = 1 TO N
180 PRINT "Note "; I; " : "; NOTES(I)
190 NEXT I
200 PRINT "Moyenne : "; MOY
210 PRINT "Note max : "; MAX
220 PRINT "Note min : "; MIN
230 IF MOY >= 10 THEN PRINT "Résultat : Admis"
240 IF MOY < 10 THEN PRINT "Résultat : Non admis"
250 END''',
      explanation: 'Le tableau NOTES stocke toutes les notes. La boucle de saisie remplit le tableau et calcule simultanément la somme, le max et le min. Une deuxième boucle affiche toutes les notes.',
      improvements: [
        'Ajouter la médiane',
        'Calculer l\'écart-type',
        'Ajouter des pondérations par matière',
        'Exporter le bulletin',
      ],
      order: 14,
    ),

    Project(
      id: 'mp_15',
      title: 'Liste de courses',
      description: 'Gérer une liste de courses avec ajout, suppression et affichage.',
      difficulty: 'moyen',
      difficultyLevel: 5,
      requiredSkills: ['DIM', 'INPUT', 'IF THEN', 'Chaînes', 'Boucles'],
      objective: 'Créer un gestionnaire de liste dynamique avec des opérations CRUD simples.',
      specifications: [
        'Menu : Ajouter, Afficher, Supprimer, Quitter',
        'Stockage dans un tableau de chaînes',
        'Affichage de la liste numérotée',
        'Suppression par numéro',
        'Compteur d\'éléments',
      ],
      steps: [
        'Déclarer un tableau pour les articles',
        'Créer un compteur NB = 0',
        'Menu avec les options',
        'Ajouter : incrementer NB, stocker dans tableau',
        'Afficher : boucle FOR de 1 à NB',
        'Supprimer : décaler les éléments',
      ],
      hint: 'Utilisez un compteur pour suivre le nombre d\'éléments dans le tableau.',
      solution: '''10 PRINT "=== LISTE DE COURSES ==="
20 DIM LISTE\$(20)
30 NB = 0
40 PRINT ""
50 PRINT "1 - Ajouter un article"
60 PRINT "2 - Afficher la liste"
70 PRINT "3 - Supprimer un article"
80 PRINT "4 - Quitter"
90 INPUT "Choix : ", C
100 IF C = 1 THEN GOSUB 200
110 IF C = 2 THEN GOSUB 300
120 IF C = 3 THEN GOSUB 400
130 IF C = 4 THEN GOTO 160
140 GOTO 40
160 PRINT "Au revoir !"
170 END
200 IF NB >= 20 THEN PRINT "Liste pleine !" : RETURN
210 INPUT "Article : ", ART\$
220 NB = NB + 1
230 LISTE\$(NB) = ART\$
240 PRINT "Ajouté : "; ART\$
250 RETURN
300 IF NB = 0 THEN PRINT "Liste vide !" : RETURN
310 PRINT "--- VOS COURSES ---"
320 FOR I = 1 TO NB
330 PRINT I; " - "; LISTE\$(I)
340 NEXT I
350 RETURN
400 IF NB = 0 THEN PRINT "Liste vide !" : RETURN
410 INPUT "Numéro à supprimer : ", NUM
420 IF NUM < 1 OR NUM > NB THEN PRINT "Numéro invalide !" : RETURN
430 FOR I = NUM TO NB - 1
440 LISTE\$(I) = LISTE\$(I + 1)
450 NEXT I
460 NB = NB - 1
470 PRINT "Supprimé !"
480 RETURN''',
      explanation: 'Le programme gère une liste avec un compteur NB. L\'ajout place l\'article à la fin. La suppression décale tous les éléments suivants d\'un cran vers la gauche.',
      improvements: [
        'Ajouter la modification d\'un article',
        'Trier la liste alphabétiquement',
        'Sauvegarder/charger la liste',
        'Ajouter des catégories',
      ],
      order: 15,
    ),

    Project(
      id: 'mp_16',
      title: 'Gestionnaire de tâches',
      description: 'Gérer des tâches avec statut (à faire, en cours, terminé).',
      difficulty: 'moyen',
      difficultyLevel: 5,
      requiredSkills: ['DIM', 'INPUT', 'IF THEN', 'Chaînes', 'Boucles'],
      objective: 'Créer un gestionnaire de tâches avec états multiples.',
      specifications: [
        'Menu : Ajouter, Afficher, Modifier statut, Supprimer',
        'Stockage dans des tableaux (nom + statut)',
        'Statuts : À faire, En cours, Terminé',
        'Affichage avec indicateurs visuels',
        'Statistiques des statuts',
      ],
      steps: [
        'Déclarer deux tableaux : noms et statuts',
        'Menu des opérations',
        'Ajouter une tâche avec statut initial "À faire"',
        'Modifier le statut d\'une tâche existante',
        'Afficher les tâches avec leurs statuts',
      ],
      hint: 'Utilisez un tableau pour les noms et un autre pour les statuts.',
      solution: '''10 PRINT "=== GESTIONNAIRE DE TÂCHES ==="
20 DIM TACHES\$(30)
30 DIM STATUTS(30)
40 NB = 0
50 PRINT ""
60 PRINT "1 - Ajouter une tâche"
70 PRINT "2 - Afficher les tâches"
80 PRINT "3 - Modifier le statut"
90 PRINT "4 - Statistiques"
100 PRINT "5 - Quitter"
110 INPUT "Choix : ", C
120 IF C = 1 THEN GOSUB 200
130 IF C = 2 THEN GOSUB 300
140 IF C = 3 THEN GOSUB 400
150 IF C = 4 THEN GOSUB 500
160 IF C = 5 THEN END
170 GOTO 50
200 IF NB >= 30 THEN PRINT "Trop de tâches !" : RETURN
210 INPUT "Description de la tâche : ", TACHES\$(NB+1)
220 STATUTS(NB+1) = 1
230 NB = NB + 1
240 PRINT "Tâche ajoutée !"
250 RETURN
300 IF NB = 0 THEN PRINT "Aucune tâche !" : RETURN
310 PRINT "--- LISTE DES TÂCHES ---"
320 FOR I = 1 TO NB
330 IF STATUTS(I) = 1 THEN S\$ = "[À faire]"
340 IF STATUTS(I) = 2 THEN S\$ = "[En cours]"
350 IF STATUTS(I) = 3 THEN S\$ = "[Terminé]"
360 PRINT I; ". "; S\$; " "; TACHES\$(I)
370 NEXT I
380 RETURN
400 IF NB = 0 THEN PRINT "Aucune tâche !" : RETURN
410 INPUT "Numéro de la tâche : ", N
420 IF N < 1 OR N > NB THEN PRINT "Numéro invalide !" : RETURN
430 PRINT "1-À faire  2-En cours  3-Terminé"
440 INPUT "Nouveau statut : ", STATUTS(N)
450 PRINT "Statut modifié !"
460 RETURN
500 A = 0 : E = 0 : T = 0
510 FOR I = 1 TO NB
520 IF STATUTS(I) = 1 THEN A = A + 1
530 IF STATUTS(I) = 2 THEN E = E + 1
540 IF STATUTS(I) = 3 THEN T = T + 1
550 NEXT I
560 PRINT "À faire : "; A
570 PRINT "En cours : "; E
580 PRINT "Terminé : "; T
590 RETURN''',
      explanation: 'Deux tableaux parallèles stockent les noms et les statuts. Les statuts sont représentés par des nombres (1=à faire, 2=en cours, 3=terminé) pour faciliter les comparaisons.',
      improvements: [
        'Ajouter des dates d\'échéance',
        'Ajouter des priorités',
        'Filtrer par statut',
        'Sauvegarder dans un fichier',
      ],
      order: 16,
    ),

    Project(
      id: 'mp_17',
      title: 'Carnet d\'adresses',
      description: 'Gérer un carnet d\'adresses avec noms, téléphones et emails.',
      difficulty: 'moyen',
      difficultyLevel: 5,
      requiredSkills: ['DIM', 'INPUT', 'IF THEN', 'Chaînes', 'Boucles'],
      objective: 'Gérer des enregistrements multi-champs avec recherche.',
      specifications: [
        'Stockage de noms, téléphones et emails',
        'Menu : Ajouter, Afficher, Rechercher, Supprimer',
        'Recherche par nom',
        'Affichage formaté',
        'Maximum de contacts',
      ],
      steps: [
        'Déclarer 3 tableaux parallèles',
        'Menu des opérations',
        'Ajouter : remplir les 3 champs',
        'Rechercher : boucle avec comparaison de chaîne',
        'Afficher tous les contacts',
      ],
      hint: 'Utilisez 3 tableaux parallèles : un pour chaque champ.',
      solution: '''10 PRINT "=== CARNET D'ADRESSES ==="
20 DIM NOMS\$(50)
30 DIM TELS\$(50)
40 DIM EMAILS\$(50)
50 NB = 0
60 PRINT ""
70 PRINT "1 - Ajouter un contact"
80 PRINT "2 - Afficher tous les contacts"
90 PRINT "3 - Rechercher par nom"
100 PRINT "4 - Quitter"
110 INPUT "Choix : ", C
120 IF C = 1 THEN GOSUB 200
130 IF C = 2 THEN GOSUB 300
140 IF C = 3 THEN GOSUB 400
150 IF C = 4 THEN END
160 GOTO 60
200 IF NB >= 50 THEN PRINT "Carnet plein !" : RETURN
210 NB = NB + 1
220 INPUT "Nom : ", NOMS\$(NB)
230 INPUT "Téléphone : ", TELS\$(NB)
240 INPUT "Email : ", EMAILS\$(NB)
250 PRINT "Contact ajouté !"
260 RETURN
300 IF NB = 0 THEN PRINT "Aucun contact !" : RETURN
310 PRINT "--- CONTACTS ---"
320 FOR I = 1 TO NB
330 PRINT I; ". "; NOMS\$(I)
340 PRINT "   Tél: "; TELS\$(I)
350 PRINT "   Email: "; EMAILS\$(I)
360 NEXT I
370 RETURN
400 IF NB = 0 THEN PRINT "Aucun contact !" : RETURN
410 INPUT "Nom à rechercher : ", RECH\$
420 TROUVE = 0
430 FOR I = 1 TO NB
440 IF NOMS\$(I) = RECH\$ THEN TROUVE = 1 : GOTO 470
450 NEXT I
460 PRINT "Contact non trouvé !" : RETURN
470 PRINT "Trouvé !"
480 PRINT "Nom : "; NOMS\$(I)
490 PRINT "Tél : "; TELS\$(I)
500 PRINT "Email : "; EMAILS\$(I)
510 RETURN''',
      explanation: 'Trois tableaux parallèles stockent les informations. La recherche parcourt le tableau des noms et compare avec la saisie. Les tableaux parallèles sont un pattern fondamental en BASIC.',
      improvements: [
        'Ajouter la modification de contact',
        'Recherche par téléphone',
        'Tri alphabétique',
        'Sauvegarde dans un fichier',
      ],
      order: 17,
    ),

    Project(
      id: 'mp_18',
      title: 'Analyseur de texte',
      description: 'Analyser un texte : compter lettres, mots, voyelles, consonnes.',
      difficulty: 'moyen',
      difficultyLevel: 5,
      requiredSkills: ['LEN', 'MID\$', 'FOR...NEXT', 'IF THEN', 'Chaînes'],
      objective: 'Manipuler les chaînes caractère par caractère pour les analyser.',
      specifications: [
        'Demander un texte à l\'utilisateur',
        'Compter le nombre total de caractères',
        'Compter les voyelles et consonnes',
        'Compter les mots (espaces)',
        'Afficher les statistiques',
      ],
      steps: [
        'Demander le texte',
        'Boucle FOR sur chaque caractère avec MID\$',
        'Vérifier si chaque caractère est une voyelle',
        'Compter les espaces pour les mots',
        'Afficher les résultats',
      ],
      hint: 'Utilisez MID\$(TEXTE\$, I, 1) pour extraire chaque caractère.',
      solution: '''10 PRINT "=== ANALYSEUR DE TEXTE ==="
20 INPUT "Entrez un texte : ", TEXTE\$
30 L = LEN(TEXTE\$)
40 VOY = 0
50 CON = 0
60 MOTS = 1
70 FOR I = 1 TO L
80 C\$ = MID\$(TEXTE\$, I, 1)
90 IF C\$ = " " THEN MOTS = MOTS + 1
100 IF C\$ = "A" OR C\$ = "E" OR C\$ = "I" OR C\$ = "O" OR C\$ = "U" THEN VOY = VOY + 1
110 IF C\$ = "a" OR C\$ = "e" OR C\$ = "i" OR C\$ = "o" OR C\$ = "u" THEN VOY = VOY + 1
120 IF C\$ >= "A" AND C\$ <= "Z" THEN CON = CON + 1
130 IF C\$ >= "a" AND C\$ <= "z" THEN CON = CON + 1
140 NEXT I
150 CON = CON - VOY
160 PRINT ""
170 PRINT "=== STATISTIQUES ==="
180 PRINT "Caractères : "; L
190 PRINT "Mots : "; MOTS
200 PRINT "Voyelles : "; VOY
210 PRINT "Consonnes : "; CON
220 END''',
      explanation: 'Le programme parcourt chaque caractère avec MID\$. Il compare avec les voyelles (en minuscule et majuscule) et compte les espaces pour les mots. Les consonnes sont calculées en soustrayant les voyelles des lettres totales.',
      improvements: [
        'Ajouter la fréquence de chaque lettre',
        'Inverser le texte',
        'Trouver le mot le plus long',
        'Remplacer des caractères',
      ],
      order: 18,
    ),

    Project(
      id: 'mp_19',
      title: 'Gestionnaire de stock',
      description: 'Gérer un stock de produits avec quantités et prix.',
      difficulty: 'moyen',
      difficultyLevel: 5,
      requiredSkills: ['DIM', 'INPUT', 'IF THEN', 'Calculs', 'Boucles'],
      objective: 'Gérer des données tabulaires avec calculs de valeur.',
      specifications: [
        'Stockage : nom, quantité, prix unitaire',
        'Menu : Ajouter, Afficher, Entrée/Sortie de stock, Valorisation',
        'Calculer la valeur totale du stock',
        'Gérer les entrées et sorties',
        'Alerte stock bas',
      ],
      steps: [
        'Déclarer 3 tableaux',
        'Menu des opérations',
        'Ajouter un produit',
        'Modifier les quantités (entrée/sortie)',
        'Calculer la valorisation totale',
      ],
      hint: 'La valorisation = somme de (quantité × prix) pour chaque produit.',
      solution: '''10 PRINT "=== GESTIONNAIRE DE STOCK ==="
20 DIM PROD\$(20)
30 DIM QTE(20)
40 DIM PRIX(20)
50 NB = 0
60 PRINT ""
70 PRINT "1 - Ajouter un produit"
80 PRINT "2 - Afficher le stock"
90 PRINT "3 - Entrée/Sortie de stock"
100 PRINT "4 - Valorisation totale"
110 PRINT "5 - Quitter"
120 INPUT "Choix : ", C
130 IF C = 1 THEN GOSUB 200
140 IF C = 2 THEN GOSUB 300
150 IF C = 3 THEN GOSUB 400
160 IF C = 4 THEN GOSUB 500
170 IF C = 5 THEN END
180 GOTO 60
200 IF NB >= 20 THEN PRINT "Stock plein !" : RETURN
210 NB = NB + 1
220 INPUT "Nom du produit : ", PROD\$(NB)
230 INPUT "Quantité : ", QTE(NB)
240 INPUT "Prix unitaire : ", PRIX(NB)
250 PRINT "Produit ajouté !"
260 RETURN
300 IF NB = 0 THEN PRINT "Aucun produit !" : RETURN
310 PRINT "--- STOCK ---"
320 FOR I = 1 TO NB
330 PRINT I; ". "; PROD\$(I); " - Qty: "; QTE(I); " - "; PRIX(I); " €"
340 IF QTE(I) < 5 THEN PRINT "   *** STOCK BAS ***"
350 NEXT I
360 RETURN
400 IF NB = 0 THEN PRINT "Aucun produit !" : RETURN
410 INPUT "Numéro du produit : ", N
420 IF N < 1 OR N > NB THEN PRINT "Invalide !" : RETURN
430 INPUT "Quantité à ajouter(+) ou retirer(-) : ", Q
440 QTE(N) = QTE(N) + Q
450 IF QTE(N) < 0 THEN QTE(N) = 0 : PRINT "Stock mis à zéro !"
460 PRINT "Stock mis à jour !"
470 RETURN
500 TOT = 0
510 FOR I = 1 TO NB
520 TOT = TOT + QTE(I) * PRIX(I)
530 NEXT I
540 PRINT "Valorisation totale : "; TOT; " €"
550 RETURN''',
      explanation: 'Trois tableaux parallèles stockent les informations. La valorisation calcule la somme des produits quantité×prix. L\'alerte de stock bas se déclenche quand la quantité est inférieure à 5.',
      improvements: [
        'Ajouter un historique des mouvements',
        'Seuils d\'alerte configurables',
        'Export du stock',
        'Recherche de produit',
      ],
      order: 19,
    ),

    Project(
      id: 'mp_20',
      title: 'Morpion console',
      description: 'Le jeu du morpion (tic-tac-toe) en mode console pour 2 joueurs.',
      difficulty: 'difficile',
      difficultyLevel: 6,
      requiredSkills: ['DIM', 'IF THEN', 'Boucles', 'Fonctions', 'Tableaux'],
      objective: 'Créer un jeu de plateau avec vérification de victoire.',
      specifications: [
        'Grille 3×3 affichée en console',
        'Deux joueurs alternant X et O',
        'Saisie de la position (1-9)',
        'Vérification des lignes, colonnes, diagonales',
        'Détection de match nul',
      ],
      steps: [
        'Initialiser la grille 3×3',
        'Afficher la grille',
        'Demander le coup du joueur',
        'Vérifier la validité du coup',
        'Placer le symbole',
        'Vérifier la victoire ou le match nul',
        'Changer de joueur',
      ],
      hint: 'Utilisez un tableau 1D de 9 cases représentant la grille 3×3.',
      solution: '''10 PRINT "=== MORPION ==="
20 DIM G(9)
30 FOR I = 1 TO 9 : G(I) = 0 : NEXT I
40 J = 1
50 GOSUB 2000
60 IF J = 1 THEN S\$ = "X" ELSE S\$ = "O"
70 PRINT "Joueur "; J; " ("; S\$; ") - Position (1-9) : ";
80 INPUT "", COUP
90 IF COUP < 1 OR COUP > 9 THEN PRINT "Invalide !" : GOTO 60
100 IF G(COUP) <> 0 THEN PRINT "Occupé !" : GOTO 60
110 G(COUP) = J
120 GOSUB 2000
130 GOSUB 3000
140 IF V = 1 THEN PRINT "Joueur "; J; " gagne !" : END
150 NUL = 1
160 FOR I = 1 TO 9
170 IF G(I) = 0 THEN NUL = 0
180 NEXT I
190 IF NUL = 1 THEN PRINT "Match nul !" : END
200 IF J = 1 THEN J = 2 ELSE J = 1
210 GOTO 60
2000 PRINT "--- GRILLE ---"
2010 FOR R = 0 TO 2
2020 FOR C = 0 TO 2
2030 P = R * 3 + C + 1
2040 IF G(P) = 0 THEN S\$ = " "
2050 IF G(P) = 1 THEN S\$ = "X"
2060 IF G(P) = 2 THEN S\$ = "O"
2070 PRINT " "; S\$;
2080 IF C < 2 THEN PRINT " |";
2090 NEXT C
2100 PRINT ""
2110 IF R < 2 THEN PRINT "---+---+---"
2120 NEXT R
2130 PRINT ""
2140 RETURN
3000 V = 0
3010 FOR L = 1 TO 9 STEP 3
3020 IF G(L)=G(L+1) AND G(L+1)=G(L+2) AND G(L)<>0 THEN V = 1
3030 NEXT L
3040 FOR C = 1 TO 3
3050 IF G(C)=G(C+3) AND G(C+3)=G(C+6) AND G(C)<>0 THEN V = 1
3060 NEXT C
3070 IF G(1)=G(5) AND G(5)=G(9) AND G(1)<>0 THEN V = 1
3080 IF G(3)=G(5) AND G(5)=G(7) AND G(3)<>0 THEN V = 1
3090 RETURN''',
      explanation: 'La grille est un tableau de 9 cases. Les lignes vérifient les 3 lignes, 3 colonnes et 2 diagonales. L\'affichage convertit les valeurs numériques en symboles X/O.',
      improvements: [
        'Mode contre l\'ordinateur (IA simple)',
        'Grille 4×4 ou 5×5',
        'Score sur plusieurs parties',
        'Coloration du alignement gagnant',
      ],
      order: 20,
    ),

    Project(
      id: 'mp_21',
      title: 'Aventure textuelle',
      description: 'Un jeu d\'aventure en texte avec des pièces, des objets et des choix.',
      difficulty: 'difficile',
      difficultyLevel: 6,
      requiredSkills: ['IF THEN', 'GOTO', 'Variables', 'Chaînes', 'Tableaux'],
      objective: 'Créer un jeu narratif avec navigation entre les pièces.',
      specifications: [
        'Au moins 5 pièces interconnectées',
        'Objets à collecter',
        'Choix menant à différentes pièces',
        'Conditions pour progresser',
        'Victoire et défaite',
      ],
      steps: [
        'Définir les pièces et leurs descriptions',
        'Créer le système de navigation',
        'Ajouter des objets à collecter',
        'Créer les conditions de victoire',
        'Boucle de jeu principale',
      ],
      hint: 'Utilisez un numéro de pièce et des IF THEN pour la navigation.',
      solution: '''10 PRINT "=== AVENTURE : LE DONJON PERDU ==="
20 PRINT "Vous êtes dans un donjon mystérieux."
30 PRINT "Trouvez la clé pour sortir !"
40 PIECE = 1
50 CLE = 0
60 ON PIECE GOSUB 1000, 2000, 3000, 4000, 5000
70 INPUT "Choix : ", CH
80 ON PIECE GOSUB 1100, 2100, 3100, 4100, 5100
90 GOTO 60
1000 PRINT "--- ENTRÉE ---"
1010 PRINT "Vous êtes à l'entrée du donjon."
1020 PRINT "1-Aller au couloir  2-Aller à la porte de sortie"
1030 RETURN
1100 IF CH = 1 THEN PIECE = 2
1110 IF CH = 2 THEN PIECE = 5
1120 RETURN
2000 PRINT "--- COULOIR ---"
2010 PRINT "Un couloir sombre avec des torches."
2020 PRINT "1-Aller à la bibliothèque  2-Aller à la cuisine  3-Retour à l'entrée"
2030 RETURN
2100 IF CH = 1 THEN PIECE = 3
2110 IF CH = 2 THEN PIECE = 4
2120 IF CH = 3 THEN PIECE = 1
2130 RETURN
3000 PRINT "--- BIBLIOTHÈQUE ---"
3010 PRINT "Des livres anciens partout."
3020 PRINT "1-Lire un grimoire  2-Retour au couloir"
3030 RETURN
3100 IF CH = 1 THEN PRINT "Le grimoire dit : la clé est dans la cuisine."
3110 IF CH = 2 THEN PIECE = 2
3120 RETURN
4000 PRINT "--- CUISINE ---"
4010 PRINT "Une cuisine abandonnée."
4020 IF CLE = 0 THEN PRINT "Une CLÉ brille sous une table !"
4030 PRINT "1-Fouiller sous la table  2-Retour au couloir"
4040 RETURN
4100 IF CH = 1 AND CLE = 1 THEN PRINT "Il n'y a plus rien ici."
4110 IF CH = 1 AND CLE = 0 THEN CLE = 1 : PRINT "Vous prenez la clé !"
4120 IF CH = 2 THEN PIECE = 2
4130 RETURN
5000 PRINT "--- PORTE DE SORTIE ---"
5010 IF CLE = 1 THEN PRINT "Vous utilisez la clé et sortez ! VICTOIRE !" : END
5020 PRINT "La porte est verrouillée. Il vous faut une clé."
5030 PRINT "1-Retour à l'entrée"
5040 RETURN
5100 IF CH = 1 THEN PIECE = 1
5110 RETURN''',
      explanation: 'Le jeu utilise un numéro de pièce (PIECE) pour suivre la position du joueur. Chaque pièce a sa description et ses choix. La variable CLE suit la progression du joueur.',
      improvements: [
        'Ajouter des ennemis avec combat',
        'Système de points de vie',
        'Plus d\'objets à inventaire',
        'Énigmes à résoudre',
      ],
      order: 21,
    ),

    Project(
      id: 'mp_22',
      title: 'Mini RPG',
      description: 'Un petit jeu de rôle avec combats, niveau et inventaire.',
      difficulty: 'difficile',
      difficultyLevel: 7,
      requiredSkills: ['DIM', 'IF THEN', 'FOR...NEXT', 'RND', 'Variables', 'Fonctions'],
      objective: 'Créer un jeu RPG complet avec des mécaniques de jeu profondes.',
      specifications: [
        'Système de personnage (nom, PV, attaque, niveau)',
        'Ennemis avec des stats',
        'Système de combat au tour par tour',
        'Gains d\'expérience et montée de niveau',
        'Inventaire simple',
      ],
      steps: [
        'Créer le personnage avec des stats initiales',
        'Créer les types d\'ennemis',
        'Boucle de combat',
        'Système d\'expérience et de niveau',
        'Gestion de l\'inventaire',
      ],
      hint: 'Commencez par le système de combat avant d\'ajouter les autres mécaniques.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== MINI RPG : LE DONJON ==="
20 INPUT "Nom du héros : ", NOM\$
30 HP = 100
40 ATK = 15
50 DFS = 5
60 NIV = 1
70 XP = 0
80 GOLD = 0
90 PRINT NOM\$; " entre dans le donjon..."
100 PRINT ""
110 E = INT(RND(1) * 3) + 1
120 GOSUB 500
130 GOSUB 600
140 IF HP <= 0 THEN GOTO 300
150 PRINT ""
160 PRINT "1-Combattre  2-Explorer  3-Voir stats  4-Quitter"
170 INPUT "Choix : ", C
180 IF C = 1 THEN GOTO 110
190 IF C = 2 THEN GOSUB 400
200 IF C = 3 THEN GOSUB 800
210 IF C = 4 THEN PRINT "Au revoir, "; NOM\$; " !" : END
215 IF HP <= 0 THEN GOTO 300
220 GOTO 160
300 PRINT ""
310 PRINT NOM\$; " est tombé au combat..."
320 PRINT "Game Over !"
330 END
400 PRINT "Vous explorez le donjon..."
410 T = INT(RND(1) * 100) + 1
420 IF T <= 50 THEN GOLD = GOLD + INT(RND(1) * 20) : PRINT "Vous trouvez de l'or !"
430 IF T > 50 AND T <= 80 THEN PRINT "Rien ici..."
440 IF T > 80 THEN E = INT(RND(1) * 3) + 1 : GOSUB 500 : GOSUB 600
450 RETURN
500 IF E = 1 THEN EN\$ = "Gobelin" : EHP = 30 : EATK = 8 : EDEF = 2 : EEXP = 20 : EGOLD = 10
510 IF E = 2 THEN EN\$ = "Orc" : EHP = 50 : EATK = 12 : EDEF = 4 : EEXP = 35 : EGOLD = 25
520 IF E = 3 THEN EN\$ = "Dragon" : EHP = 80 : EATK = 18 : EDEF = 6 : EEXP = 60 : EGOLD = 50
530 PRINT "Un "; EN\$; " apparaît !"
540 RETURN
600 PRINT "--- COMBAT ---"
610 PRINT NOM\$; " PV: "; HP; " vs "; EN\$; " PV: "; EHP
620 INPUT "1-Attaquer  2-Fuir : ", AC
630 IF AC = 2 THEN PRINT "Vous fuyez !" : RETURN
640 DG = ATK - EDEF + INT(RND(1) * 10)
650 IF DG < 1 THEN DG = 1
660 EHP = EHP - DG
670 PRINT NOM\$; " inflige "; DG; " dégâts !"
680 IF EHP <= 0 THEN GOTO 740
690 EDG = EATK - DFS + INT(RND(1) * 5)
700 IF EDG < 1 THEN EDG = 1
710 HP = HP - EDG
720 PRINT EN\$; " inflige "; EDG; " dégâts !"
725 IF HP <= 0 THEN RETURN
730 GOTO 610
740 PRINT EN\$; " est vaincu !"
750 XP = XP + EEXP
760 GOLD = GOLD + EGOLD
770 PRINT "+"; EEXP; " EXP  +"; EGOLD; " Gold"
780 IF XP >= NIV * 50 THEN NIV = NIV + 1 : PRINT "*** NIVEAU "; NIV; " ! ***" : ATK = ATK + 3 : DFS = DFS + 1 : HP = HP + 20
790 RETURN
800 PRINT ""
810 PRINT "=== STATS DE "; NOM\$; " ==="
820 PRINT "Niveau : "; NIV
830 PRINT "PV : "; HP
840 PRINT "Attaque : "; ATK
850 PRINT "Défense : "; DFS
860 PRINT "EXP : "; XP; " / "; NIV * 50
870 PRINT "Gold : "; GOLD
880 RETURN''',
      explanation: 'Le jeu combine un système de personnage, des ennemis aléatoires, un combat au tour par tour avec calculs de dégâts, un système d\'expérience avec montée de niveau, et un système d\'exploration.',
      improvements: [
        'Ajouter des soins et potions',
        'Système d\'armes et armures',
        'Plusieurs salles avec boss',
        'Sauvegarde de la progression',
        'Quêtes secondaires',
      ],
      order: 22,
    ),

    Project(
      id: 'mp_23',
      title: 'Carnet d\'adresses sauvegardé',
      description: 'Un carnet d\'adresses qui garde ses contacts dans un fichier, même après la fermeture.',
      difficulty: 'difficile',
      difficultyLevel: 7,
      requiredSkills: ['SUB', 'Fichiers', 'DIM SHARED', 'SELECT CASE', 'LINE INPUT'],
      objective: 'Découper un programme en SUB et conserver les données dans un fichier.',
      specifications: [
        'Charger les contacts au démarrage',
        'Ajouter, afficher, rechercher et supprimer un contact',
        'Enregistrer après chaque modification',
        'Fonctionner même si le fichier n\'existe pas encore',
        'Maximum de 100 contacts',
      ],
      steps: [
        'Déclarer les tableaux avec DIM SHARED pour les utiliser dans les SUB',
        'Écrire le SUB Sauver : trois lignes par contact',
        'Écrire le SUB Charger avec DO WHILE NOT EOF(1)',
        'Ajouter les SUB Ajouter, Afficher, Rechercher et Supprimer',
        'Relier le tout avec un menu SELECT CASE',
      ],
      hint: 'Ouvrir un fichier absent avec FOR INPUT provoque une erreur. L\'ouvrir d\'abord avec FOR APPEND le crée, sans effacer son contenu s\'il existe.',
      solution: '''
' CARNET D'ADRESSES SAUVEGARDÉ
DECLARE SUB Charger ()
DECLARE SUB Sauver ()
DECLARE SUB Ajouter ()
DECLARE SUB Afficher ()
DECLARE SUB Rechercher ()
DECLARE SUB Supprimer ()

DIM SHARED noms\$(100), tels\$(100), emails\$(100)
DIM SHARED nb, fichier\$

fichier\$ = "contacts.txt"
CALL Charger
PRINT nb; " contact(s) chargé(s)"

DO
    PRINT
    PRINT "=== CARNET D'ADRESSES ==="
    PRINT "1 - Ajouter"
    PRINT "2 - Afficher tout"
    PRINT "3 - Rechercher"
    PRINT "4 - Supprimer"
    PRINT "5 - Quitter"
    INPUT "Choix : ", choix
    SELECT CASE choix
        CASE 1
            CALL Ajouter
        CASE 2
            CALL Afficher
        CASE 3
            CALL Rechercher
        CASE 4
            CALL Supprimer
        CASE 5
            PRINT "Au revoir !"
        CASE ELSE
            PRINT "Choix invalide"
    END SELECT
LOOP UNTIL choix = 5
END

SUB Charger
    ' APPEND crée le fichier s'il n'existe pas encore
    OPEN fichier\$ FOR APPEND AS #1
    CLOSE #1
    nb = 0
    OPEN fichier\$ FOR INPUT AS #1
    DO WHILE NOT EOF(1) AND nb < 100
        nb = nb + 1
        LINE INPUT #1, noms\$(nb)
        LINE INPUT #1, tels\$(nb)
        LINE INPUT #1, emails\$(nb)
    LOOP
    CLOSE #1
END SUB

SUB Sauver
    OPEN fichier\$ FOR OUTPUT AS #1
    FOR i = 1 TO nb
        PRINT #1, noms\$(i)
        PRINT #1, tels\$(i)
        PRINT #1, emails\$(i)
    NEXT i
    CLOSE #1
END SUB

SUB Ajouter
    IF nb >= 100 THEN
        PRINT "Carnet plein !"
        EXIT SUB
    END IF
    PRINT "Nom : ";
    LINE INPUT n\$
    IF n\$ = "" THEN
        PRINT "Le nom est obligatoire."
        EXIT SUB
    END IF
    nb = nb + 1
    noms\$(nb) = n\$
    PRINT "Téléphone : ";
    LINE INPUT tels\$(nb)
    PRINT "Email : ";
    LINE INPUT emails\$(nb)
    CALL Sauver
    PRINT "Contact enregistré !"
END SUB

SUB Afficher
    IF nb = 0 THEN PRINT "Aucun contact."
    FOR i = 1 TO nb
        PRINT i; "- "; noms\$(i); " | "; tels\$(i); " | "; emails\$(i)
    NEXT i
END SUB

SUB Rechercher
    PRINT "Nom (ou début du nom) : ";
    LINE INPUT r\$
    trouves = 0
    FOR i = 1 TO nb
        IF UCASE\$(LEFT\$(noms\$(i), LEN(r\$))) = UCASE\$(r\$) THEN
            PRINT i; "- "; noms\$(i); " | "; tels\$(i); " | "; emails\$(i)
            trouves = trouves + 1
        END IF
    NEXT i
    PRINT trouves; " résultat(s)"
END SUB

SUB Supprimer
    CALL Afficher
    IF nb = 0 THEN EXIT SUB
    INPUT "Numéro à supprimer (0 pour annuler) : ", num
    num = INT(num)
    IF num < 1 OR num > nb THEN
        PRINT "Rien n'a été supprimé."
        EXIT SUB
    END IF
    FOR i = num TO nb - 1
        noms\$(i) = noms\$(i + 1)
        tels\$(i) = tels\$(i + 1)
        emails\$(i) = emails\$(i + 1)
    NEXT i
    nb = nb - 1
    CALL Sauver
    PRINT "Contact supprimé."
END SUB''',
      explanation: 'Chaque SUB a un seul rôle. Les tableaux sont partagés avec DIM SHARED, sinon chaque SUB aurait ses propres variables vides. Chaque champ occupe une ligne du fichier : avec LINE INPUT, un nom peut contenir une virgule ou des guillemets. Pour supprimer un contact, on décale les suivants d\'une case, puis on réécrit le fichier.',
      improvements: [
        'Modifier un contact existant',
        'Trier les contacts par ordre alphabétique',
        'Demander une confirmation avant de supprimer',
        'Exporter la liste dans un second fichier',
      ],
      order: 23,
    ),

    Project(
      id: 'mp_24',
      title: 'Bibliothèque de fonctions mathématiques',
      description: 'Cinq fonctions réutilisables : PGCD, PPCM, nombre premier, factorielle et somme des chiffres.',
      difficulty: 'moyen',
      difficultyLevel: 6,
      requiredSkills: ['FUNCTION', 'DECLARE', 'MOD', 'Boucles', 'Récursion'],
      objective: 'Écrire des fonctions qui renvoient un résultat et les réutiliser dans un programme.',
      specifications: [
        'Une FUNCTION par calcul',
        'Un menu pour essayer chaque fonction',
        'Le PPCM réutilise le PGCD',
        'Refuser les factorielles trop grandes',
        'Accepter les nombres négatifs pour le PGCD et le PPCM',
      ],
      steps: [
        'Déclarer chaque fonction avec DECLARE FUNCTION',
        'Écrire Pgcd avec l\'algorithme d\'Euclide',
        'En déduire Ppcm',
        'Écrire EstPremier en testant les diviseurs un à un',
        'Écrire Factorielle (récursive) et SommeChiffres',
        'Ajouter le menu',
      ],
      hint: 'PGCD : tant que le second nombre n\'est pas nul, remplacez le couple (u, v) par (v, u MOD v).',
      solution: '''
' BIBLIOTHÈQUE DE FONCTIONS MATHÉMATIQUES
' DEFLNG : toutes les variables sont des entiers longs
DEFLNG A-Z
DECLARE FUNCTION Pgcd (a, b)
DECLARE FUNCTION Ppcm (a, b)
DECLARE FUNCTION EstPremier (n)
DECLARE FUNCTION Factorielle (n)
DECLARE FUNCTION SommeChiffres (n)

DO
    PRINT
    PRINT "=== OUTILS MATHÉMATIQUES ==="
    PRINT "1 - PGCD et PPCM"
    PRINT "2 - Nombre premier"
    PRINT "3 - Factorielle"
    PRINT "4 - Somme des chiffres"
    PRINT "5 - Quitter"
    INPUT "Choix : ", choix
    SELECT CASE choix
        CASE 1
            INPUT "Premier nombre : ", x
            INPUT "Deuxième nombre : ", y
            PRINT "PGCD :"; Pgcd(x, y)
            PRINT "PPCM :"; Ppcm(x, y)
        CASE 2
            INPUT "Nombre : ", x
            IF EstPremier(x) THEN
                PRINT x; "est premier"
            ELSE
                PRINT x; "n'est pas premier"
            END IF
        CASE 3
            INPUT "Nombre (0 à 12) : ", x
            IF x < 0 OR x > 12 THEN
                PRINT "Le nombre doit être entre 0 et 12."
            ELSE
                PRINT "Factorielle :"; Factorielle(x)
            END IF
        CASE 4
            INPUT "Nombre : ", x
            PRINT "Somme des chiffres :"; SommeChiffres(x)
        CASE 5
            PRINT "Au revoir !"
        CASE ELSE
            PRINT "Choix invalide"
    END SELECT
LOOP UNTIL choix = 5
END

FUNCTION Pgcd (a, b)
    ' On copie a et b pour ne pas modifier les variables d'origine
    u = ABS(a)
    v = ABS(b)
    DO WHILE v <> 0
        reste = u MOD v
        u = v
        v = reste
    LOOP
    Pgcd = u
END FUNCTION

FUNCTION Ppcm (a, b)
    IF a = 0 OR b = 0 THEN
        Ppcm = 0
    ELSE
        Ppcm = (ABS(a) \\ Pgcd(a, b)) * ABS(b)
    END IF
END FUNCTION

FUNCTION EstPremier (n)
    EstPremier = 0
    IF n < 2 THEN EXIT FUNCTION
    d = 2
    DO WHILE d <= n \\ d
        IF n MOD d = 0 THEN EXIT FUNCTION
        d = d + 1
    LOOP
    EstPremier = -1
END FUNCTION

FUNCTION Factorielle (n)
    IF n <= 1 THEN
        Factorielle = 1
    ELSE
        Factorielle = n * Factorielle(n - 1)
    END IF
END FUNCTION

FUNCTION SommeChiffres (n)
    r = ABS(n)
    total = 0
    DO WHILE r > 0
        total = total + r MOD 10
        r = r \\ 10
    LOOP
    SommeChiffres = total
END FUNCTION''',
      explanation: 'Une fonction renvoie sa valeur en l\'affectant à son propre nom : Pgcd = u. Les paramètres sont passés par référence : Pgcd travaille donc sur des copies (u et v), sinon elle modifierait les nombres saisis. EstPremier s\'arrête quand d dépasse la racine de n, car un diviseur plus grand aurait forcément un partenaire plus petit, déjà testé. Dans Ppcm, les parenthèses sont indispensables : sans elles, BASIC calculerait * avant \\. Un entier long ne dépasse pas 2 147 483 647 : la factorielle de 13 n\'y tient plus.',
      improvements: [
        'Ajouter une fonction Puissance',
        'Afficher tous les nombres premiers jusqu\'à N',
        'Simplifier une fraction avec Pgcd',
        'Décomposer un nombre en facteurs premiers',
      ],
      order: 24,
    ),

    Project(
      id: 'mp_25',
      title: 'Le pendu',
      description: 'Deviner un mot lettre par lettre avant que le dessin soit terminé.',
      difficulty: 'difficile',
      difficultyLevel: 6,
      requiredSkills: ['DATA', 'READ', 'GOSUB', 'MID\$', 'INSTR'],
      objective: 'Stocker une liste de mots avec DATA et manipuler des chaînes caractère par caractère.',
      specifications: [
        'Mot choisi au hasard parmi 12',
        'Affichage du mot masqué et des lettres proposées',
        'Partie perdue à la sixième erreur',
        'Dessin qui progresse à chaque erreur',
        'Refus des lettres déjà proposées',
        'Possibilité de rejouer',
      ],
      steps: [
        'Placer les mots dans des lignes DATA, précédés de leur nombre',
        'Tirer un numéro N, puis lire N mots avec READ',
        'Mémoriser les lettres proposées dans DEJA\$',
        'Afficher chaque lettre du mot si elle est dans DEJA\$, sinon un tiret',
        'Dessiner le pendu selon le nombre de fautes',
        'Tester la victoire et la défaite',
      ],
      hint: 'INSTR(DEJA\$, C\$) renvoie 0 quand la lettre C\$ n\'a pas encore été proposée.',
      solution: '''
10 RANDOMIZE TIMER
20 PRINT "=== LE PENDU ==="
30 RESTORE
40 READ NB
50 N = INT(RND * NB) + 1
60 FOR I = 1 TO N
70 READ MOT\$
80 NEXT I
90 DEJA\$ = ""
100 FAUTES = 0
110 GOSUB 400
120 GOSUB 600
130 IF RESTE = 0 THEN PRINT "Bravo, vous avez trouvé !" : GOTO 300
140 IF FAUTES = 6 THEN PRINT "Perdu ! Le mot était "; MOT\$ : GOTO 300
150 INPUT "Votre lettre : ", LETTRE\$
160 LETTRE\$ = UCASE\$(LEFT\$(LETTRE\$, 1))
170 IF LETTRE\$ < "A" OR LETTRE\$ > "Z" THEN PRINT "Entrez une lettre de A à Z" : GOTO 150
180 IF INSTR(DEJA\$, LETTRE\$) > 0 THEN PRINT "Lettre déjà proposée" : GOTO 150
190 DEJA\$ = DEJA\$ + LETTRE\$
200 IF INSTR(MOT\$, LETTRE\$) = 0 THEN PRINT "Raté !" : FAUTES = FAUTES + 1
210 GOTO 110
300 INPUT "Rejouer (O/N) ? ", REP\$
310 IF UCASE\$(LEFT\$(REP\$, 1)) = "O" THEN GOTO 30
320 END
400 REM --- Dessin du pendu ---
410 PRINT "  +---+"
420 IF FAUTES >= 1 THEN PRINT "  |   O" ELSE PRINT "  |"
430 PRINT "  |  ";
440 IF FAUTES >= 3 THEN PRINT "/"; ELSE PRINT " ";
450 IF FAUTES >= 2 THEN PRINT "|";
460 IF FAUTES >= 4 THEN PRINT "\\";
470 PRINT
480 PRINT "  |  ";
490 IF FAUTES >= 5 THEN PRINT "/ ";
500 IF FAUTES >= 6 THEN PRINT "\\";
510 PRINT
520 PRINT "======="
530 RETURN
600 REM --- Mot masqué ---
610 RESTE = 0
620 FOR I = 1 TO LEN(MOT\$)
630 C\$ = MID\$(MOT\$, I, 1)
640 IF INSTR(DEJA\$, C\$) > 0 THEN PRINT C\$; " "; ELSE PRINT "_ "; : RESTE = RESTE + 1
650 NEXT I
660 PRINT
670 PRINT "Lettres proposées : "; DEJA\$
680 RETURN
900 DATA 12
910 DATA "ORDINATEUR", "CLAVIER", "SOURIS", "VARIABLE"
920 DATA "BOUCLE", "TABLEAU", "FONCTION", "PROGRAMME"
930 DATA "FICHIER", "CONDITION", "MEMOIRE", "LANGAGE"''',
      explanation: 'READ lit les mots dans l\'ordre : en lire N revient à choisir le N-ième. RESTORE revient au début de la liste pour chaque partie. Le sous-programme 600 affiche le mot et compte les lettres manquantes dans RESTE : quand RESTE vaut 0, la partie est gagnée. Les mots sont sans accents, car seules les lettres de A à Z sont acceptées.',
      improvements: [
        'Ajouter vos propres mots (et modifier le nombre ligne 900)',
        'Choisir un thème ou une longueur de mot',
        'Autoriser la saisie du mot entier',
        'Compter les victoires et les défaites',
      ],
      order: 25,
    ),

    Project(
      id: 'mp_26',
      title: 'Quiz avec meilleurs scores',
      description: 'Un quiz dont les cinq meilleurs scores sont conservés dans un fichier.',
      difficulty: 'difficile',
      difficultyLevel: 7,
      requiredSkills: ['DATA', 'READ', 'RESTORE', 'SUB', 'Fichiers'],
      objective: 'Combiner des données intégrées au programme (DATA) et des données enregistrées (fichier).',
      specifications: [
        '5 questions à 3 réponses',
        'Score affiché à la fin',
        'Nom du joueur demandé',
        'Classement des 5 meilleurs scores',
        'Scores conservés dans scores.txt',
      ],
      steps: [
        'Écrire les questions en DATA, précédées de leur nombre',
        'Lire et poser chaque question dans une boucle FOR',
        'Insérer le score à la bonne place du classement',
        'Enregistrer les scores dans un fichier',
        'Charger les scores au démarrage',
      ],
      hint: 'Pour insérer un score, partez du bas du classement et décalez les scores plus faibles d\'une case.',
      solution: '''
' QUIZ AVEC MEILLEURS SCORES
DECLARE SUB ChargerScores ()
DECLARE SUB SauverScores ()
DECLARE SUB AfficherScores ()
DECLARE SUB ClasserScore (joueur\$, points)
DECLARE SUB Jouer ()

' 5 scores affichés, plus une case pour le dernier décalage
DIM SHARED noms\$(6), scores(6)
DIM SHARED nb

CALL ChargerScores
DO
    PRINT
    PRINT "=== QUIZ BASIC ==="
    PRINT "1 - Jouer"
    PRINT "2 - Meilleurs scores"
    PRINT "3 - Quitter"
    INPUT "Choix : ", choix
    SELECT CASE choix
        CASE 1
            CALL Jouer
        CASE 2
            CALL AfficherScores
        CASE 3
            PRINT "À bientôt !"
        CASE ELSE
            PRINT "Choix invalide"
    END SELECT
LOOP UNTIL choix = 3
END

' Nombre de questions, puis : question, 3 réponses, bonne réponse
DATA 5
DATA "Quelle commande affiche du texte ?", "INPUT", "PRINT", "DIM", 2
DATA "En quelle année BASIC est-il né ?", "1964", "1984", "1991", 1
DATA "Que vaut 17 MOD 5 ?", "3", "12", "2", 3
DATA "Quelle commande déclare un tableau ?", "FOR", "DIM", "READ", 2
DATA "Quelle fonction donne la longueur d'un texte ?", "LEN", "VAL", "INT", 1

SUB Jouer
    points = 0
    RESTORE
    READ total
    FOR q = 1 TO total
        READ question\$, r1\$, r2\$, r3\$, bonne
        PRINT
        PRINT "Question"; q; ": "; question\$
        PRINT "1) "; r1\$
        PRINT "2) "; r2\$
        PRINT "3) "; r3\$
        INPUT "Réponse : ", reponse
        IF reponse = bonne THEN
            PRINT "Exact !"
            points = points + 1
        ELSE
            PRINT "Non, c'était la réponse"; bonne
        END IF
    NEXT q
    PRINT
    PRINT "Score :"; points; " sur"; total
    PRINT "Votre nom : ";
    LINE INPUT joueur\$
    IF joueur\$ = "" THEN joueur\$ = "Anonyme"
    CALL ClasserScore(joueur\$, points)
    CALL SauverScores
    CALL AfficherScores
END SUB

SUB ClasserScore (joueur\$, points)
    ' On part du bas et on décale les scores plus faibles
    p = nb + 1
    DO WHILE p > 1
        IF scores(p - 1) >= points THEN EXIT DO
        noms\$(p) = noms\$(p - 1)
        scores(p) = scores(p - 1)
        p = p - 1
    LOOP
    noms\$(p) = joueur\$
    scores(p) = points
    IF nb < 5 THEN nb = nb + 1
END SUB

SUB AfficherScores
    PRINT
    PRINT "--- MEILLEURS SCORES ---"
    IF nb = 0 THEN PRINT "Aucun score pour le moment."
    FOR i = 1 TO nb
        PRINT i; "- "; noms\$(i); " :"; scores(i)
    NEXT i
END SUB

SUB ChargerScores
    ' APPEND crée le fichier s'il n'existe pas encore
    OPEN "scores.txt" FOR APPEND AS #1
    CLOSE #1
    nb = 0
    OPEN "scores.txt" FOR INPUT AS #1
    DO WHILE NOT EOF(1) AND nb < 5
        nb = nb + 1
        LINE INPUT #1, noms\$(nb)
        LINE INPUT #1, valeur\$
        scores(nb) = VAL(valeur\$)
    LOOP
    CLOSE #1
END SUB

SUB SauverScores
    OPEN "scores.txt" FOR OUTPUT AS #1
    FOR i = 1 TO nb
        PRINT #1, noms\$(i)
        PRINT #1, scores(i)
    NEXT i
    CLOSE #1
END SUB''',
      explanation: 'Les questions ne changent pas : elles sont dans le programme, avec DATA. Les scores changent à chaque partie : ils sont dans un fichier. RESTORE permet de rejouer en relisant les questions depuis le début. Les tableaux ont une sixième case, qui reçoit le score éjecté du classement.',
      improvements: [
        'Ajouter vos questions (et modifier le premier DATA)',
        'Poser les questions dans un ordre aléatoire',
        'Proposer plusieurs thèmes',
        'Limiter le temps de réponse avec TIMER',
      ],
      order: 26,
    ),

    Project(
      id: 'mp_27',
      title: 'Dessin géométrique',
      description: 'Quatre figures dessinées avec des boucles : cercles, damier, éventail et rosace.',
      difficulty: 'difficile',
      difficultyLevel: 7,
      requiredSkills: ['SCREEN', 'LINE', 'CIRCLE', 'SUB', 'Boucles'],
      objective: 'Produire des figures régulières en calculant les coordonnées dans des boucles.',
      specifications: [
        'Un menu pour choisir la figure',
        '10 cercles de même centre',
        'Un damier de 8 x 8 cases',
        'Un éventail de lignes droites',
        'Une rosace de 12 cercles',
        'Retour au menu en appuyant sur une touche',
      ],
      steps: [
        'Passer en mode graphique avec SCREEN 12 (640 x 480 pixels, 16 couleurs)',
        'Dessiner les cercles avec une boucle sur le rayon',
        'Dessiner le damier avec deux boucles imbriquées et LINE ... BF',
        'Dessiner l\'éventail en déplaçant les deux extrémités d\'une ligne',
        'Calculer les centres de la rosace avec COS et SIN',
        'Ajouter le menu et l\'attente d\'une touche',
      ],
      hint: 'Dans le damier, une case est blanche quand la somme de sa ligne et de sa colonne est paire.',
      solution: '''
' DESSIN GÉOMÉTRIQUE
DECLARE SUB Cercles ()
DECLARE SUB Damier ()
DECLARE SUB Eventail ()
DECLARE SUB Rosace ()
DECLARE SUB AttendreTouche ()

SCREEN 12
DO
    CLS
    PRINT "=== DESSIN GÉOMÉTRIQUE ==="
    PRINT "1 - Cercles"
    PRINT "2 - Damier"
    PRINT "3 - Éventail de lignes"
    PRINT "4 - Rosace"
    PRINT "5 - Quitter"
    INPUT "Choix : ", choix
    IF choix >= 1 AND choix <= 4 THEN
        CLS
        SELECT CASE choix
            CASE 1
                CALL Cercles
            CASE 2
                CALL Damier
            CASE 3
                CALL Eventail
            CASE 4
                CALL Rosace
        END SELECT
        CALL AttendreTouche
    END IF
LOOP UNTIL choix = 5
END

SUB Cercles
    ' Même centre, rayon de plus en plus grand
    couleur = 1
    FOR rayon = 20 TO 200 STEP 20
        CIRCLE (320, 230), rayon, couleur
        couleur = couleur + 1
    NEXT rayon
END SUB

SUB Damier
    ' 8 x 8 cases de 50 pixels
    FOR ligne = 0 TO 7
        FOR colonne = 0 TO 7
            x = 120 + colonne * 50
            y = 30 + ligne * 50
            IF (ligne + colonne) MOD 2 = 0 THEN
                couleur = 15
            ELSE
                couleur = 4
            END IF
            LINE (x, y)-(x + 49, y + 49), couleur, BF
        NEXT colonne
    NEXT ligne
END SUB

SUB Eventail
    ' Des lignes droites qui dessinent une courbe
    FOR i = 0 TO 400 STEP 20
        LINE (120, 30 + i)-(120 + i, 430), 11
        LINE (520, 430 - i)-(520 - i, 30), 14
    NEXT i
END SUB

SUB Rosace
    ' 12 cercles dont les centres tournent autour du milieu
    FOR angle = 0 TO 330 STEP 30
        radians = angle * 3.14159 / 180
        x = 320 + 100 * COS(radians)
        y = 230 + 100 * SIN(radians)
        CIRCLE (x, y), 100, 1 + angle / 30
    NEXT angle
END SUB

SUB AttendreTouche
    LOCATE 30, 1
    PRINT "Appuyez sur une touche";
    DO
    LOOP WHILE INKEY\$ = ""
END SUB''',
      explanation: 'L\'origine (0, 0) est en haut à gauche et y augmente vers le bas. Chaque figure est un SUB qui calcule ses coordonnées à partir du compteur de boucle. Pour la rosace, COS et SIN donnent un point sur un cercle ; ils attendent un angle en radians, d\'où la conversion angle * 3.14159 / 180.',
      improvements: [
        'Demander la couleur à l\'utilisateur',
        'Dessiner un drapeau ou une maison',
        'Faire apparaître les figures petit à petit avec TIMER',
        'Ajouter une spirale avec PSET',
      ],
      order: 27,
    ),

    // ============================
    // GRAND PROJECTS (5)
    // ============================

    Project(
      id: 'gp_01',
      title: 'Gestionnaire de bibliothèque',
      description: 'Un système complet de gestion d\'une bibliothèque avec livres, emprunts et retours.',
      difficulty: 'difficile',
      difficultyLevel: 7,
      requiredSkills: ['DIM', 'IF THEN', 'FOR...NEXT', 'INPUT', 'Chaînes', 'Boucles', 'Sous-programmes'],
      objective: 'Créer un système de gestion complet avec opérations CRUD, recherche et statistiques.',
      specifications: [
        'Stockage de livres : titre, auteur, ISBN, disponible/emprunté',
        'Stockage des emprunts : nom de l\'emprunteur de chaque livre',
        'Menu principal complet (6+ options)',
        'Recherche par titre',
        'Gestion des emprunts et retours',
        'Statistiques de la bibliothèque',
      ],
      steps: [
        'Déclarer les tableaux pour les livres et emprunts',
        'Créer le menu principal avec les sous-programmes',
        'Implémenter l\'ajout et la suppression de livres',
        'Implémenter le système d\'emprunt/retour',
        'Implémenter la recherche',
        'Implémenter les statistiques',
        'Tester toutes les fonctionnalités',
      ],
      hint: 'Commencez par la gestion des livres, puis ajoutez les emprunts.',
      solution: '''10 PRINT "=== BIBLIOTHÈQUE ==="
20 DIM TITRES\$(50)
30 DIM AUTEURS\$(50)
40 DIM ISBNS\$(50)
50 DIM DISP(50)
60 DIM NOMSE\$(50)
90 NBL = 0
110 PRINT ""
120 PRINT "1 - Ajouter un livre"
130 PRINT "2 - Supprimer un livre"
140 PRINT "3 - Rechercher un livre"
150 PRINT "4 - Emprunter un livre"
160 PRINT "5 - Retourner un livre"
170 PRINT "6 - Afficher tous les livres"
180 PRINT "7 - Statistiques"
190 PRINT "8 - Quitter"
200 INPUT "Choix : ", C
210 ON C GOSUB 1000, 2000, 3000, 4000, 5000, 6000, 7000
220 IF C = 8 THEN END
230 GOTO 110
1000 IF NBL >= 50 THEN PRINT "Catalogue plein !" : RETURN
1010 NBL = NBL + 1
1020 INPUT "Titre : ", TITRES\$(NBL)
1030 INPUT "Auteur : ", AUTEURS\$(NBL)
1040 INPUT "ISBN : ", ISBNS\$(NBL)
1050 DISP(NBL) = 1
1060 PRINT "Livre ajouté !"
1070 RETURN
2000 INPUT "Numéro du livre à supprimer : ", N
2010 IF N < 1 OR N > NBL THEN PRINT "Invalide !" : RETURN
2020 FOR I = N TO NBL - 1
2030 TITRES\$(I) = TITRES\$(I+1)
2040 AUTEURS\$(I) = AUTEURS\$(I+1)
2050 ISBNS\$(I) = ISBNS\$(I+1)
2060 DISP(I) = DISP(I+1)
2065 NOMSE\$(I) = NOMSE\$(I+1)
2070 NEXT I
2080 NBL = NBL - 1
2090 PRINT "Livre supprimé !"
2100 RETURN
3000 INPUT "Rechercher (titre) : ", RECH\$
3010 TROUVE = 0
3020 FOR I = 1 TO NBL
3030 IF TITRES\$(I) = RECH\$ THEN TROUVE = 1 : GOSUB 3100
3040 NEXT I
3050 IF TROUVE = 0 THEN PRINT "Aucun résultat."
3060 RETURN
3100 PRINT "Trouvé : "; TITRES\$(I)
3110 PRINT "Auteur : "; AUTEURS\$(I)
3120 PRINT "ISBN : "; ISBNS\$(I)
3130 IF DISP(I) = 1 THEN PRINT "Statut : Disponible" ELSE PRINT "Statut : Emprunté"
3140 RETURN
4000 INPUT "Numéro du livre à emprunter : ", N
4010 IF N < 1 OR N > NBL THEN PRINT "Invalide !" : RETURN
4020 IF DISP(N) = 0 THEN PRINT "Déjà emprunté !" : RETURN
4030 INPUT "Votre nom : ", NOMSE\$(N)
4040 DISP(N) = 0
4070 PRINT "Emprunt enregistré !"
4080 RETURN
5000 INPUT "Numéro du livre à retourner : ", N
5010 IF N < 1 OR N > NBL THEN PRINT "Invalide !" : RETURN
5020 IF DISP(N) = 1 THEN PRINT "Pas emprunté !" : RETURN
5030 DISP(N) = 1
5035 NOMSE\$(N) = ""
5040 PRINT "Retour effectué !"
5050 RETURN
6000 IF NBL = 0 THEN PRINT "Aucun livre." : RETURN
6010 FOR I = 1 TO NBL
6020 PRINT I; ". "; TITRES\$(I); " - "; AUTEURS\$(I);
6030 IF DISP(I) = 1 THEN PRINT " [Disponible]" ELSE PRINT " [Emprunté par "; NOMSE\$(I); "]"
6040 NEXT I
6050 RETURN
7000 DISPONIBLES = 0
7010 FOR I = 1 TO NBL
7020 IF DISP(I) = 1 THEN DISPONIBLES = DISPONIBLES + 1
7030 NEXT I
7040 PRINT "Total livres : "; NBL
7050 PRINT "Disponibles : "; DISPONIBLES
7060 PRINT "Empruntés : "; NBL - DISPONIBLES
7070 RETURN''',
      explanation: 'Ce projet utilise des tableaux parallèles pour stocker les données des livres et emprunts. Les opérations CRUD sont implémentées avec des sous-programmes. Le nom de l\'emprunteur est rangé au même indice que le livre : il suit donc le livre quand on en supprime un autre.',
      improvements: [
        'Système de dates d\'emprunt',
        'Pénalités de retard',
        'Catégories de livres',
        'Export/Import de données',
        'Interface graphique',
      ],
      isGrandProject: true,
      order: 28,
    ),

    Project(
      id: 'gp_02',
      title: 'Gestionnaire de budget',
      description: 'Un gestionnaire de budget personnel avec dépenses, revenus et catégories.',
      difficulty: 'difficile',
      difficultyLevel: 7,
      requiredSkills: ['DIM', 'IF THEN', 'FOR...NEXT', 'INPUT', 'Calculs', 'Sous-programmes'],
      objective: 'Créer un outil de gestion financière avec catégorisation et rapports.',
      specifications: [
        'Types de transactions : revenu et dépense',
        'Catégories : alimentation, logement, transport, loisirs, etc.',
        'Solde calculé automatiquement',
        'Résumé par catégorie',
        'Historique des transactions',
      ],
      steps: [
        'Déclarer les tableaux de transactions',
        'Menu principal avec toutes les options',
        'Ajouter des revenus et dépenses',
        'Calculer le solde',
        'Afficher les résumés par catégorie',
        'Afficher l\'historique',
      ],
      hint: 'Stockez le type (revenu/ dépense), le montant, la catégorie et la description.',
      solution: '''10 PRINT "=== GESTIONNAIRE DE BUDGET ==="
20 DIM TYPES(50)
30 DIM MONTANTS(50)
40 DIM CATS(50)
45 DIM CATS\$(7)
50 DIM DESCS\$(50)
60 NB = 7
70 CATS\$(1) = "Alimentation"
80 CATS\$(2) = "Logement"
90 CATS\$(3) = "Transport"
100 CATS\$(4) = "Loisirs"
110 CATS\$(5) = "Santé"
120 CATS\$(6) = "Éducation"
130 CATS\$(7) = "Autre"
140 NT = 0
150 PRINT ""
160 PRINT "1 - Ajouter une transaction"
170 PRINT "2 - Voir le solde"
180 PRINT "3 - Résumé par catégorie"
190 PRINT "4 - Historique"
200 PRINT "5 - Quitter"
210 INPUT "Choix : ", C
220 IF C = 1 THEN GOSUB 1000
230 IF C = 2 THEN GOSUB 2000
240 IF C = 3 THEN GOSUB 3000
250 IF C = 4 THEN GOSUB 4000
260 IF C = 5 THEN END
270 GOTO 150
1000 IF NT >= 50 THEN PRINT "Historique plein !" : RETURN
1010 INPUT "Description : ", DESCS\$(NT+1)
1020 PRINT "Type : 1-Revenu  2-Dépense"
1030 INPUT "", TYPES(NT+1)
1040 INPUT "Montant : ", MONTANTS(NT+1)
1050 PRINT "Catégories :"
1060 FOR I = 1 TO NB : PRINT I; "-"; CATS\$(I) : NEXT I
1070 INPUT "Catégorie : ", CATS(NT+1)
1080 NT = NT + 1
1090 PRINT "Transaction ajoutée !"
1100 RETURN
2000 REV = 0 : DEP = 0
2010 FOR I = 1 TO NT
2020 IF TYPES(I) = 1 THEN REV = REV + MONTANTS(I)
2030 IF TYPES(I) = 2 THEN DEP = DEP + MONTANTS(I)
2040 NEXT I
2050 SOLDE = REV - DEP
2060 PRINT "Revenus : "; REV; " €"
2070 PRINT "Dépenses : "; DEP; " €"
2080 PRINT "Solde : "; SOLDE; " €"
2090 RETURN
3000 PRINT "--- PAR CATÉGORIE ---"
3010 FOR C = 1 TO NB
3020 TOT = 0
3030 FOR I = 1 TO NT
3040 IF CATS(I) = C AND TYPES(I) = 2 THEN TOT = TOT + MONTANTS(I)
3050 NEXT I
3060 IF TOT > 0 THEN PRINT CATS\$(C); " : "; TOT; " €"
3070 NEXT C
3080 RETURN
4000 FOR I = 1 TO NT
4010 IF TYPES(I) = 1 THEN T\$ = "[+]"
4020 IF TYPES(I) = 2 THEN T\$ = "[-]"
4030 PRINT T\$; " "; DESCS\$(I); " - "; MONTANTS(I); " €"
4040 NEXT I
4050 RETURN''',
      explanation: 'Le programme gère des transactions avec type, montant, catégorie et description. Les calculs de solde et résumés utilisent des boucles de filtrage.',
      improvements: [
        'Budget mensuel par catégorie',
        'Graphiques de dépenses',
        'Alertes de dépassement',
        'Export CSV',
        'Comparaison mois par mois',
      ],
      isGrandProject: true,
      order: 29,
    ),

    Project(
      id: 'gp_03',
      title: 'Jeu d\'aventure textuel complet',
      description: 'Un jeu d\'aventure textuel complet avec inventaire, combats et quêtes.',
      difficulty: 'difficile',
      difficultyLevel: 8,
      requiredSkills: ['DIM', 'IF THEN', 'GOTO', 'GOSUB', 'RND', 'Variables', 'Chaînes'],
      objective: 'Créer un jeu narratif complet avec des mécaniques de jeu avancées.',
      specifications: [
        'Carte avec au moins 8 lieux',
        'Inventaire d\'objets (5+ objets)',
        'Système de combat simplifié',
        'Quête principale avec étapes',
        'Descriptions immersives',
        'Conditions de victoire multiples',
      ],
      steps: [
        'Concevoir la carte du monde',
        'Créer le système de navigation',
        'Implémenter l\'inventaire',
        'Créer les combats',
        'Implémenter les quêtes',
        'Équilibrer la difficulté',
      ],
      hint: 'Planifiez la carte sur papier avant de coder.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== L'OMBRE DE MORGATH ==="
20 DIM LIEUX\$(10)
30 DIM OBJETS\$(10)
40 DIM INV\$(10)
50 DIM PV_EN(10)
60 NINV = 0
70 PIECE = 1
80 PVJ = 100
90 ATKJ = 12
100 CLE_OB = 0
110 BOSS_B = 0
120 LIEUX\$(1) = "Campement"
130 LIEUX\$(2) = "Forêt Sombre"
140 LIEUX\$(3) = "Grotte"
150 LIEUX\$(4) = "Village"
160 LIEUX\$(5) = "Temple Abandonné"
170 LIEUX\$(6) = "Donjon"
180 LIEUX\$(7) = "Trésor"
190 LIEUX\$(8) = "Sortie"
200 PRINT ""
210 PRINT "Lieu : "; LIEUX\$(PIECE)
220 PRINT "PV: "; PVJ
230 PRINT "1-Déplacer  2-Inventaire  3-Interagir  4-Stats"
240 INPUT "Choix : ", C
250 IF C = 1 THEN GOSUB 1000
260 IF C = 2 THEN GOSUB 2000
270 IF C = 3 THEN GOSUB 3000
280 IF C = 4 THEN GOSUB 4000
290 IF PVJ <= 0 THEN PRINT "Vous êtes mort..." : END
300 GOTO 200
1000 PRINT "Où aller ?"
1010 IF PIECE = 1 THEN PRINT "2-Forêt  4-Village"
1020 IF PIECE = 2 THEN PRINT "1-Campement  3-Grotte"
1030 IF PIECE = 3 THEN PRINT "2-Forêt  5-Temple"
1040 IF PIECE = 4 THEN PRINT "1-Campement"
1050 IF PIECE = 5 THEN PRINT "3-Grotte  6-Donjon"
1060 IF PIECE = 6 THEN PRINT "5-Temple  7-Trésor"
1070 IF PIECE = 7 THEN PRINT "6-Donjon  8-Sortie"
1080 IF PIECE = 8 THEN PRINT "7-Trésor"
1090 INPUT "", DEST
1100 OK = 0
1110 IF PIECE = 1 AND (DEST = 2 OR DEST = 4) THEN OK = 1
1120 IF PIECE = 4 AND DEST = 1 THEN OK = 1
1130 IF PIECE = 2 AND (DEST = 1 OR DEST = 3) THEN OK = 1
1140 IF PIECE = 3 AND (DEST = 2 OR DEST = 5) THEN OK = 1
1150 IF PIECE >= 5 AND PIECE <= 8 AND (DEST = PIECE - 1 OR DEST = PIECE + 1) AND DEST <= 8 THEN OK = 1
1155 IF PIECE = 5 AND DEST = 4 THEN OK = 0
1156 IF PIECE = 5 AND DEST = 3 THEN OK = 1
1160 IF PIECE = 6 AND DEST = 7 AND BOSS_B = 0 THEN PRINT "Morgath bloque le passage !" : RETURN
1170 IF OK = 1 THEN PIECE = DEST ELSE PRINT "Impossible d'aller là !"
1180 RETURN
2000 IF NINV = 0 THEN PRINT "Inventaire vide." : RETURN
2010 FOR I = 1 TO NINV
2020 PRINT I; ". "; INV\$(I)
2030 NEXT I
2040 RETURN
3000 ON PIECE GOSUB 3100, 3200, 3300, 3400, 3500, 3600, 3750, 3800
3010 RETURN
3100 PRINT "Un feu de camp brûle. Vous vous reposez."
3110 PVJ = PVJ + 10
3120 IF PVJ > 100 THEN PVJ = 100
3130 PRINT "PV restaurés ! PV: "; PVJ
3140 RETURN
3200 PRINT "Des créatures vous attaquent !"
3210 E = INT(RND(1) * 20) + 10
3230 PVJ = PVJ - E
3240 PRINT "Vous perdez "; E; " PV !"
3250 RETURN
3300 IF NINV > 0 THEN PRINT "La grotte est vide." : RETURN
3305 PRINT "Vous trouvez une épée ancienne !"
3310 NINV = NINV + 1 : INV\$(NINV) = "Épée ancienne" : ATKJ = ATKJ + 5
3320 PRINT "Attaque +5 !"
3330 RETURN
3400 PRINT "Le forgeron vous aide."
3410 IF NINV > 0 THEN PRINT "Vous pouvez améliorer une arme."
3420 RETURN
3500 PRINT "Un prêtre vous donne une bénédiction."
3510 PVJ = PVJ + 20
3520 IF PVJ > 100 THEN PVJ = 100
3530 RETURN
3600 IF BOSS_B = 1 THEN PRINT "Le boss est vaincu !" : RETURN
3610 PRINT "=== COMBAT CONTRE MORGATH ==="
3620 MHP = 80
3630 WHILE MHP > 0 AND PVJ > 0
3640 D = ATKJ - 3 + INT(RND(1) * 10)
3650 MHP = MHP - D
3660 PRINT "Vous infligez "; D; " dégâts !"
3670 IF MHP > 0 THEN MD = 10 + INT(RND(1) * 8) : PVJ = PVJ - MD : PRINT "Morgath frappe ! -"; MD; " PV"
3680 WEND
3690 IF PVJ <= 0 THEN PRINT "Vous êtes vaincu..." : END
3700 BOSS_B = 1
3710 PRINT "Morgath est vaincu !"
3720 RETURN
3750 PRINT "Un coffre rempli d'or !"
3760 RETURN
3800 PRINT "La sortie du donjon."
3810 IF BOSS_B = 1 THEN PRINT "Vous avez vaincu Morgath !" : GOTO 5000
3820 PRINT "Le boss n'est pas encore vaincu."
3830 RETURN
4000 PRINT "PV: "; PVJ; " ATK: "; ATKJ; " Objets: "; NINV
4010 RETURN
5000 PRINT "FÉLICITATIONS ! Vous avez terminé l'aventure !"
5010 END''',
      explanation: 'Ce jeu combine navigation, inventaire, combats et progression narrative. La variable PIECE gère la position, NINV l\'inventaire, et des flags (CLE_OB, BOSS_B) suivent la progression des quêtes.',
      improvements: [
        'Plus de lieux et d\'objets',
        'Système de magie',
        'PNJ avec dialogues',
        'Plusieurs fins possibles',
        'Musiques et sons',
      ],
      isGrandProject: true,
      order: 30,
    ),

    Project(
      id: 'gp_04',
      title: 'Mini RPG Avancé',
      description: 'Un RPG complet avec classes de personnages, magie, objets et monde ouvert.',
      difficulty: 'difficile',
      difficultyLevel: 9,
      requiredSkills: ['DIM', 'IF THEN', 'FOR...NEXT', 'GOSUB', 'RND', 'Fonctions', 'Tableaux', 'Variables'],
      objective: 'Créer un RPG avec des mécaniques de jeu avancées et un monde ouvert.',
      specifications: [
        '3 classes de personnages (Guerrier, Mage, Voleur)',
        'Système de magie avec sorts',
        'Inventaire d\'objets et d\'équipements',
        'Monde avec plusieurs zones',
        'Quête principale et secondaires',
        'Système de commerce',
        'Montée de niveau avec points à distribuer',
      ],
      steps: [
        'Créer le système de personnages avec classes',
        'Implémenter le système de combat avancé',
        'Créer le système de magie',
        'Concevoir le monde et les zones',
        'Implémenter le commerce',
        'Créer les quêtes',
        'Équilibrer le jeu',
      ],
      hint: 'Utilisez des tableaux pour les sorts et objets disponibles par classe.',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== CHRONICLES OF BASIC ==="
20 PRINT "1-Nouveau Jeu  2-Charger"
30 INPUT "Choix : ", C
40 IF C = 2 THEN PRINT "Pas de sauvegarde..." : GOTO 10
50 PRINT "Choisissez votre classe :"
60 PRINT "1-Guerrier (PV:150 ATK:18 DEF:10)"
70 PRINT "2-Mage (PV:100 ATK:25 DEF:5 MANA:80)"
80 PRINT "3-Voleur (PV:120 ATK:15 DEF:7 VIT:15)"
90 INPUT "Classe : ", CL
95 IF CL < 1 OR CL > 3 THEN GOTO 90
100 NOM\$ = "Héros"
110 IF CL = 1 THEN HP = 150 : ATK = 18 : DFS = 10 : MANA = 0 : VIT = 10
120 IF CL = 2 THEN HP = 100 : ATK = 25 : DFS = 5 : MANA = 80 : VIT = 10
130 IF CL = 3 THEN HP = 120 : ATK = 15 : DFS = 7 : MANA = 30 : VIT = 15
140 NIV = 1 : XP = 0 : GOLD = 50
150 DIM INV\$(20)
160 DIM QINV(20)
170 DIM SORTS\$(10)
180 DIM MSORTS(10)
190 NINV = 0
200 NSORTS = 0
210 ZONE = 1
220 PRINT ""
230 PRINT "=== ZONE : ";
235 ON ZONE GOSUB 2000, 2100, 2200, 2300
240 PRINT ""
250 PRINT "1-Combattre  2-Explorer  3-Inventaire"
260 PRINT "4-Sorts  5-Magasin  6-Voyager  7-Stats"
270 INPUT "Choix : ", C
280 IF C = 1 THEN GOSUB 3000
290 IF C = 2 THEN GOSUB 4000
300 IF C = 3 THEN GOSUB 5000
310 IF C = 4 THEN GOSUB 6000
320 IF C = 5 THEN GOSUB 7000
330 IF C = 6 THEN GOSUB 8000
340 IF C = 7 THEN GOSUB 9000
350 IF HP <= 0 THEN PRINT "GAME OVER..." : END
360 GOTO 230
2000 PRINT "Clairière sûre - Repos possible"
2010 RETURN
2100 PRINT "Plaine - Ennemis faibles"
2110 RETURN
2200 PRINT "Forêt - Ennemis moyens"
2210 RETURN
2300 PRINT "Donjon - Boss"
2310 RETURN
3000 PRINT "Un ennemi apparaît !"
3010 EZ = INT(RND(1) * ZONE) + 1
3020 EHP = 30 * EZ
3030 EATK = 8 * EZ
3040 WHILE EHP > 0 AND HP > 0
3050 PRINT "1-Attaque  2-Sort  3-Fuir"
3060 INPUT "Action : ", AC
3070 IF AC = 3 THEN PRINT "Fuite !" : RETURN
3080 IF AC = 1 THEN D = ATK - EATK \\ 2 + INT(RND(1) * 10) : EHP = EHP - D : PRINT "-"; D; " PV"
3090 IF AC = 2 AND NSORTS > 0 THEN GOSUB 6500
3100 IF EHP > 0 THEN ED = EATK - DFS \\ 2 + INT(RND(1) * 8) : HP = HP - ED : PRINT "Ennemi -"; ED; " PV"
3110 WEND
3120 IF HP <= 0 THEN RETURN
3125 G = INT(RND(1) * 20 * ZONE)
3130 GOLD = GOLD + G
3140 XP = XP + 15 * EZ
3150 PRINT "Victoire ! Or +"; G; " EXP +"; 15 * EZ
3160 IF XP >= NIV * 60 THEN NIV = NIV + 1 : PRINT "*** NIVEAU SUPÉRIEUR ***" : GOSUB 9500
3170 RETURN
4000 T = INT(RND(1)*100)
4010 IF T < 40 THEN G = INT(RND(1)*15*ZONE)+5 : GOLD = GOLD + G : PRINT "Vous trouvez "; G; " or !"
4020 IF T >= 40 AND T < 70 THEN PRINT "Rien ici..."
4030 IF T >= 70 THEN GOTO 3000
4040 RETURN
5000 IF NINV = 0 THEN PRINT "Inventaire vide." : RETURN
5010 FOR I = 1 TO NINV
5020 PRINT I; ". "; INV\$(I); " x"; QINV(I)
5030 NEXT I
5040 INPUT "Utiliser quel objet (0=aucun) : ", O
5050 IF O < 1 OR O > NINV THEN RETURN
5060 IF QINV(O) = 0 THEN PRINT "Vous n'en avez plus !" : RETURN
5070 QINV(O) = QINV(O) - 1
5080 IF INV\$(O) = "Potion" THEN HP = HP + 20 : PRINT "+20 PV"
5090 IF INV\$(O) = "Élixir" THEN MANA = MANA + 30 : PRINT "+30 MANA"
5100 RETURN
6000 IF NSORTS = 0 THEN PRINT "Aucun sort." : RETURN
6010 FOR I = 1 TO NSORTS
6020 PRINT I; ". "; SORTS\$(I); " (MANA:"; MSORTS(I); ")"
6030 NEXT I
6040 PRINT "Les sorts se lancent pendant un combat."
6090 RETURN
6500 INPUT "Numéro du sort : ", S
6510 IF S < 1 OR S > NSORTS THEN RETURN
6520 IF MANA < MSORTS(S) THEN PRINT "Mana insuffisant !" : RETURN
6530 MANA = MANA - MSORTS(S)
6540 D = ATK * 2 - EATK \\ 2 + INT(RND(1) * 15)
6550 EHP = EHP - D
6560 PRINT "Sort ! -"; D; " PV"
6570 RETURN
7000 PRINT "=== MAGASIN ==="
7010 PRINT "1-Potion (20 PV) - 15 or"
7020 PRINT "2-Élixir (30 MANA) - 20 or"
7030 PRINT "3-Parchemin de Sort - 30 or"
7040 INPUT "Acheter (0=pas) : ", A
7050 IF A = 1 THEN PRIX = 15 : N\$ = "Potion"
7052 IF A = 2 THEN PRIX = 20 : N\$ = "Élixir"
7054 IF A = 3 THEN PRIX = 30
7056 IF A < 1 OR A > 3 THEN RETURN
7060 IF GOLD < PRIX THEN PRINT "Pas assez d'or !" : RETURN
7065 IF A = 3 AND NSORTS >= 10 THEN PRINT "Trop de sorts !" : RETURN
7070 GOLD = GOLD - PRIX
7080 IF A = 3 THEN NSORTS = NSORTS + 1 : SORTS\$(NSORTS) = "Feu" : MSORTS(NSORTS) = 20
7085 IF A < 3 THEN GOSUB 9100
7090 PRINT "Achat effectué !"
7100 RETURN
8000 PRINT "Zones : 1-Clairière  2-Plaine  3-Forêt  4-Donjon"
8010 INPUT "Destination : ", ZONE
8020 IF ZONE < 1 OR ZONE > 4 THEN ZONE = 1
8030 RETURN
9000 PRINT "=== STATS ==="
9010 PRINT NOM\$; " (Niv."; NIV; ")"
9020 PRINT "PV: "; HP; " MANA: "; MANA
9030 PRINT "ATK: "; ATK; " DEF: "; DFS; " VIT: "; VIT
9040 PRINT "Or: "; GOLD; " EXP: "; XP; "/"; NIV*60
9050 RETURN
9100 FOR I = 1 TO NINV
9110 IF INV\$(I) = N\$ THEN QINV(I) = QINV(I) + 1 : RETURN
9120 NEXT I
9130 NINV = NINV + 1
9140 INV\$(NINV) = N\$
9150 QINV(NINV) = 1
9160 RETURN
9500 PRINT "1-ATK+2  2-DEF+2  3-HP+15  4-MANA+10  5-VIT+2"
9510 INPUT "Choix : ", P
9520 IF P = 1 THEN ATK = ATK + 2
9530 IF P = 2 THEN DFS = DFS + 2
9540 IF P = 3 THEN HP = HP + 15
9550 IF P = 4 THEN MANA = MANA + 10
9560 IF P = 5 THEN VIT = VIT + 2
9570 RETURN''',
      explanation: 'Ce RPG complet inclut des classes, un système de magie, un inventaire, un monde avec zones, un magasin, et des montées de niveau avec répartition de points. Chaque zone a des ennemis de difficulté croissante.',
      improvements: [
        'Plus de classes et sous-classes',
        'Système de crafting',
        'Quêtes avec récompenses',
        'Ennemis uniques et boss de zone',
        'Sauvegarde/chargement',
        'Marché entre joueurs',
      ],
      isGrandProject: true,
      order: 31,
    ),

    Project(
      id: 'gp_05',
      title: 'Snake',
      description: 'Le célèbre jeu du serpent en mode texte : mangez les pommes sans toucher les murs ni votre corps.',
      difficulty: 'difficile',
      difficultyLevel: 9,
      requiredSkills: ['SUB', 'DIM SHARED', 'INKEY\$', 'LOCATE', 'TIMER', 'Tableaux'],
      objective: 'Réaliser un jeu en temps réel avec une boucle de jeu, le clavier et des tableaux.',
      specifications: [
        'Déplacement avec les flèches ou ZQSD',
        'Le serpent grandit à chaque pomme',
        'Fin de partie contre un mur ou contre son corps',
        'Score et vitesse qui augmentent',
        'Demi-tour interdit',
        'Possibilité de rejouer',
      ],
      steps: [
        'Stocker la position des anneaux dans deux tableaux, la tête en premier',
        'Dessiner le cadre avec LOCATE',
        'Placer une pomme sur une case libre',
        'Lire le clavier sans bloquer avec INKEY\$',
        'Déplacer le serpent en décalant les tableaux',
        'Détecter les collisions',
        'Régler la vitesse avec TIMER',
      ],
      hint: 'Pour déplacer le serpent, parcourez les tableaux de la queue vers la tête : chaque anneau prend la place de celui qui le précède.',
      solution: '''
' SNAKE
DECLARE SUB NouvellePartie ()
DECLARE SUB DessinerCadre ()
DECLARE SUB PlacerPomme ()
DECLARE SUB LireClavier ()
DECLARE SUB Avancer ()
DECLARE SUB Attendre (duree)

' Position de chaque anneau du serpent, la tête en premier
DIM SHARED px(200), py(200)
DIM SHARED longueur, dirx, diry, pommex, pommey
DIM SHARED largeur, hauteur, score, fini

largeur = 40
hauteur = 18
RANDOMIZE TIMER

DO
    CALL NouvellePartie
    DO
        CALL LireClavier
        IF fini = 0 THEN CALL Avancer
        ' Le jeu accélère avec le score
        duree = .2 - score / 2000
        IF duree < .07 THEN duree = .07
        CALL Attendre(duree)
    LOOP UNTIL fini = 1
    ' On vide les touches restées en attente
    DO
    LOOP UNTIL INKEY\$ = ""
    COLOR 15
    LOCATE 22, 1
    IF longueur = 200 THEN PRINT "Serpent géant, vous avez gagné !"
    PRINT "Partie terminée. Score :"; score
    INPUT "Rejouer (O/N) ? ", rep\$
LOOP WHILE UCASE\$(LEFT\$(rep\$, 1)) = "O"
COLOR 7
END

SUB NouvellePartie
    longueur = 3
    FOR i = 1 TO 3
        px(i) = 13 - i
        py(i) = 9
    NEXT i
    dirx = 1
    diry = 0
    score = 0
    fini = 0
    CALL DessinerCadre
    COLOR 10
    LOCATE 11, 11
    PRINT "ooO";
    CALL PlacerPomme
END SUB

SUB DessinerCadre
    COLOR 15
    CLS
    LOCATE 1, 1
    PRINT "Score : 0       Flèches ou ZQSD, Échap pour arrêter";
    COLOR 9
    FOR x = 1 TO largeur + 2
        LOCATE 2, x
        PRINT "#";
        LOCATE hauteur + 3, x
        PRINT "#";
    NEXT x
    FOR y = 1 TO hauteur
        LOCATE y + 2, 1
        PRINT "#";
        LOCATE y + 2, largeur + 2
        PRINT "#";
    NEXT y
END SUB

SUB PlacerPomme
    ' On recommence tant que la case tirée est occupée
    DO
        pommex = INT(RND * largeur) + 1
        pommey = INT(RND * hauteur) + 1
        libre = 1
        FOR i = 1 TO longueur
            IF px(i) = pommex AND py(i) = pommey THEN libre = 0
        NEXT i
    LOOP UNTIL libre = 1
    COLOR 12
    LOCATE pommey + 2, pommex + 1
    PRINT "*";
END SUB

SUB LireClavier
    nx = dirx
    ny = diry
    DO
        t\$ = INKEY\$
        IF t\$ = "" THEN EXIT DO
        ' Les flèches donnent deux caractères : on les convertit en ZQSD
        IF LEN(t\$) = 2 THEN
            SELECT CASE RIGHT\$(t\$, 1)
                CASE "H"
                    t\$ = "Z"
                CASE "P"
                    t\$ = "S"
                CASE "K"
                    t\$ = "Q"
                CASE "M"
                    t\$ = "D"
            END SELECT
        END IF
        SELECT CASE UCASE\$(t\$)
            CASE "Z"
                nx = 0
                ny = -1
            CASE "S"
                nx = 0
                ny = 1
            CASE "Q"
                nx = -1
                ny = 0
            CASE "D"
                nx = 1
                ny = 0
            CASE CHR\$(27)
                fini = 1
        END SELECT
    LOOP
    ' Le demi-tour est interdit
    IF nx <> -dirx OR ny <> -diry THEN
        dirx = nx
        diry = ny
    END IF
END SUB

SUB Avancer
    x = px(1) + dirx
    y = py(1) + diry
    ' Collision avec un mur
    IF x < 1 OR x > largeur OR y < 1 OR y > hauteur THEN
        fini = 1
        EXIT SUB
    END IF
    ' Collision avec le corps (la queue va se déplacer)
    FOR i = 1 TO longueur - 1
        IF px(i) = x AND py(i) = y THEN fini = 1
    NEXT i
    IF fini = 1 THEN EXIT SUB

    mange = 0
    IF x = pommex AND y = pommey THEN mange = 1
    IF mange = 1 THEN
        longueur = longueur + 1
        score = score + 10
    ELSE
        LOCATE py(longueur) + 2, px(longueur) + 1
        PRINT " ";
    END IF

    ' Chaque anneau prend la place du précédent
    FOR i = longueur TO 2 STEP -1
        px(i) = px(i - 1)
        py(i) = py(i - 1)
    NEXT i
    px(1) = x
    py(1) = y
    COLOR 10
    LOCATE py(2) + 2, px(2) + 1
    PRINT "o";
    LOCATE y + 2, x + 1
    PRINT "O";

    IF mange = 1 THEN
        COLOR 15
        LOCATE 1, 8
        PRINT score;
        IF longueur = 200 THEN
            fini = 1
        ELSE
            CALL PlacerPomme
        END IF
    END IF
END SUB

SUB Attendre (duree)
    DIM debut AS DOUBLE
    debut = TIMER
    DO
        ' Le second test évite un blocage à minuit
    LOOP UNTIL TIMER - debut >= duree OR TIMER < debut
END SUB''',
      explanation: 'La boucle de jeu répète trois étapes : lire le clavier, avancer, attendre. Seules les cases qui changent sont redessinées : la queue est effacée et la tête ajoutée, ce qui évite le scintillement. Quand une pomme est mangée, on n\'efface pas la queue : le serpent s\'allonge donc d\'un anneau. La direction est comparée à celle du dernier déplacement pour interdire le demi-tour.',
      improvements: [
        'Enregistrer le meilleur score dans un fichier',
        'Ajouter des obstacles',
        'Faire traverser les murs au serpent',
        'Ajouter des pommes bonus qui disparaissent',
        'Créer une version graphique avec SCREEN et LINE',
      ],
      isGrandProject: true,
      order: 32,
    ),
  ];
}

List<Project> getMiniProjects() {
  return getAllProjects().where((p) => !p.isGrandProject).toList();
}

List<Project> getGrandProjects() {
  return getAllProjects().where((p) => p.isGrandProject).toList();
}

Project? getProjectById(String id) {
  try {
    return getAllProjects().firstWhere((p) => p.id == id);
  } catch (e) {
    return null;
  }
}

// ============================
// CHALLENGES
// ============================

List<Challenge> getAllChallenges() {
  return [
    Challenge(
      id: 'ch_01',
      title: 'Affichage',
      durationMinutes: 5,
      difficulty: 'facile',
      description: 'Affichez votre nom, votre âge et votre ville en 3 lignes distinctes.',
      startingCode: '',
      solution: '''10 PRINT "Nom : Jean Dupont"
20 PRINT "Âge : 25 ans"
30 PRINT "Ville : Paris"
40 END''',
      hints: [
        'Utilisez PRINT pour chaque information',
        'Chaque PRINT affiche une ligne',
        'Terminez avec END',
      ],
      requirements: [
        '3 lignes de sortie',
        'Chaque information sur sa ligne',
      ],
    ),

    Challenge(
      id: 'ch_02',
      title: 'Calcul',
      durationMinutes: 5,
      difficulty: 'facile',
      description: 'Calculez et affichez l\'aire d\'un cercle de rayon 7 (π = 3.14).',
      startingCode: '',
      solution: '''10 LET R = 7
20 LET PI = 3.14
30 LET A = PI * R * R
40 PRINT "Aire du cercle : "; A
50 END''',
      hints: [
        'L\'aire d\'un cercle = π × r²',
        'Stockez π dans une variable',
        'Utilisez des multiplication successives',
      ],
      requirements: [
        'Résultat correct (153.86)',
        'Variable pour π',
      ],
    ),

    Challenge(
      id: 'ch_03',
      title: 'Condition',
      durationMinutes: 5,
      difficulty: 'moyen',
      description: 'Écrivez un programme qui demande un nombre et affiche "Positif", "Négatif" ou "Zéro".',
      startingCode: '',
      solution: '''10 INPUT "Nombre : ", N
20 IF N > 0 THEN PRINT "Positif"
30 IF N < 0 THEN PRINT "Négatif"
40 IF N = 0 THEN PRINT "Zéro"
50 END''',
      hints: [
        'Utilisez IF THEN pour tester chaque cas',
        'Comparez N avec 0',
      ],
      requirements: [
        'Gère les 3 cas',
        'Utilise INPUT',
      ],
    ),

    Challenge(
      id: 'ch_04',
      title: 'FizzBuzz',
      durationMinutes: 10,
      difficulty: 'moyen',
      description: 'Affichez les nombres de 1 à 30. Pour les multiples de 3, affichez "Fizz". Pour les multiples de 5, affichez "Buzz". Pour les multiples de 3 et 5, affichez "FizzBuzz".',
      startingCode: '',
      solution: '''10 FOR I = 1 TO 30
20 IF I MOD 3 = 0 AND I MOD 5 = 0 THEN PRINT "FizzBuzz" : GOTO 60
30 IF I MOD 3 = 0 THEN PRINT "Fizz" : GOTO 60
40 IF I MOD 5 = 0 THEN PRINT "Buzz" : GOTO 60
50 PRINT I
60 NEXT I
70 END''',
      hints: [
        'Utilisez MOD pour tester la divisibilité',
        'Testez le cas FizzBuzz en premier',
        'GOTO permet de sauter l\'affichage du nombre',
      ],
      requirements: [
        'Les 3 cas sont gérés',
        'Nombres de 1 à 30',
        'FizzBuzz en priorité',
      ],
    ),

    Challenge(
      id: 'ch_05',
      title: 'Suite de Fibonacci',
      durationMinutes: 10,
      difficulty: 'moyen',
      description: 'Affichez les 15 premiers termes de la suite de Fibonacci : 0, 1, 1, 2, 3, 5, 8, 13...',
      startingCode: '',
      solution: '''10 A = 0
20 B = 1
30 FOR I = 1 TO 15
40 PRINT A
50 C = A + B
60 A = B
70 B = C
80 NEXT I
90 END''',
      hints: [
        'Chaque terme est la somme des deux précédents',
        'Utilisez 3 variables pour le calcul',
        'A et B avancent d\'un cran à chaque itération',
      ],
      requirements: [
        '15 termes affichés',
        'Suite correcte commençant par 0',
      ],
    ),

    Challenge(
      id: 'ch_06',
      title: 'Palindrome',
      durationMinutes: 10,
      difficulty: 'moyen',
      description: 'Vérifiez si un mot saisi est un palindrome (se lit de la même façon dans les deux sens).',
      startingCode: '',
      solution: '''10 INPUT "Entrez un mot : ", MOT\$
20 L = LEN(MOT\$)
30 PAL = 1
40 FOR I = 1 TO L / 2
50 IF MID\$(MOT\$, I, 1) <> MID\$(MOT\$, L - I + 1, 1) THEN PAL = 0
60 NEXT I
70 IF PAL = 1 THEN PRINT "C'est un palindrome !"
80 IF PAL = 0 THEN PRINT "Ce n'est pas un palindrome."
90 END''',
      hints: [
        'Comparez le premier caractère avec le dernier, etc.',
        'Utilisez MID\$ pour extraire chaque caractère',
        'Parcourez la moitié du mot',
      ],
      requirements: [
        'Détection correcte',
        'Utilise LEN et MID\$',
      ],
    ),

    Challenge(
      id: 'ch_07',
      title: 'Tri à bulles',
      durationMinutes: 30,
      difficulty: 'difficile',
      description: 'Implémentez un tri à bulles pour trier 10 nombres saisis par l\'utilisateur.',
      startingCode: '',
      solution: '''10 DIM T(10)
20 FOR I = 1 TO 10
30 PRINT "Nombre "; I; " : ";
35 INPUT "", T(I)
40 NEXT I
50 FOR I = 1 TO 9
60 FOR J = 1 TO 10 - I
70 IF T(J) > T(J+1) THEN A = T(J) : T(J) = T(J+1) : T(J+1) = A
80 NEXT J
90 NEXT I
100 PRINT "--- Trié ---"
110 FOR I = 1 TO 10
120 PRINT T(I)
130 NEXT I
140 END''',
      hints: [
        'Le tri à bulles compare les éléments adjacents',
        'Échangez deux éléments si ils sont dans le mauvais ordre',
        'La boucle interne fait le tour complet, la boucle externe répète',
      ],
      requirements: [
        '10 nombres saisis',
        'Tri correct',
        'Algorithme du tri à bulles',
      ],
    ),

    Challenge(
      id: 'ch_08',
      title: 'Matrices',
      durationMinutes: 30,
      difficulty: 'difficile',
      description: 'Créez et affichez une multiplication de matrices 3×3.',
      startingCode: '',
      solution: '''10 DIM A(3,3)
20 DIM B(3,3)
30 DIM C(3,3)
40 PRINT "Remplissage Matrice A :"
50 FOR I = 1 TO 3
60 FOR J = 1 TO 3
70 PRINT "A("; I; ","; J; ") = ";
75 INPUT "", A(I,J)
80 NEXT J
90 NEXT I
100 PRINT "Remplissage Matrice B :"
110 FOR I = 1 TO 3
120 FOR J = 1 TO 3
130 PRINT "B("; I; ","; J; ") = ";
135 INPUT "", B(I,J)
140 NEXT J
150 NEXT I
160 FOR I = 1 TO 3
170 FOR J = 1 TO 3
180 C(I,J) = 0
190 FOR K = 1 TO 3
200 C(I,J) = C(I,J) + A(I,K) * B(K,J)
210 NEXT K
220 NEXT J
230 NEXT I
240 PRINT "--- Résultat ---"
250 FOR I = 1 TO 3
260 FOR J = 1 TO 3
270 PRINT C(I,J); " ";
280 NEXT J
290 PRINT ""
300 NEXT I
310 END''',
      hints: [
        'La multiplication de matrices utilise 3 boucles imbriquées',
        'C(i,j) = somme de A(i,k) × B(k,j) pour k de 1 à 3',
        'Initialisez C à 0 avant le calcul',
      ],
      requirements: [
        'Matrices 3×3',
        'Saisie des deux matrices',
        'Résultat correct de la multiplication',
      ],
    ),

    Challenge(
      id: 'ch_09',
      title: 'Jeu de devinette avancé',
      durationMinutes: 30,
      difficulty: 'difficile',
      description: 'Créez un jeu de devinette avec 3 niveaux de difficulté et une appréciation selon le nombre d\'essais.',
      startingCode: '',
      solution: '''5 RANDOMIZE TIMER
10 PRINT "=== DEVINETTE AVANCÉE ==="
20 PRINT "1-Facile (1-50)  2-Moyen (1-100)  3-Difficile (1-500)"
30 INPUT "Niveau : ", NIV
40 IF NIV = 1 THEN MAX = 50
50 IF NIV = 2 THEN MAX = 100
60 IF NIV = 3 THEN MAX = 500
70 SECRET = INT(RND(1) * MAX) + 1
80 ESSAIS = 0
90 INPUT "Proposition : ", P
100 ESSAIS = ESSAIS + 1
110 IF P = SECRET THEN GOTO 200
120 IF P < SECRET THEN PRINT "Plus grand !"
130 IF P > SECRET THEN PRINT "Plus petit !"
140 GOTO 90
200 PRINT "Trouvé en "; ESSAIS; " essais !"
210 IF ESSAIS <= 3 THEN PRINT "Performance excellente !"
220 IF ESSAIS > 3 AND ESSAIS <= 7 THEN PRINT "Performance correcte."
230 IF ESSAIS > 7 THEN PRINT "À améliorer..."
240 INPUT "Rejouer ? (O/N) : ", R\$
250 IF R\$ = "O" THEN GOTO 20
260 END''',
      hints: [
        'Le MAX dépend du niveau choisi',
        'Les stats basent sur le nombre d\'essais',
        'Utilisez GOTO pour boucler',
      ],
      requirements: [
        '3 niveaux de difficulté',
        'Compteur d\'essais',
        'Messages de performance',
      ],
    ),

    Challenge(
      id: 'ch_10',
      title: 'Afficher du texte',
      durationMinutes: 5,
      difficulty: 'facile',
      description: 'Écrivez un programme BASIC qui affiche "Bonjour le monde!" à l\'écran.',
      startingCode: '10 REM Votre code ici\n20 END',
      solution: '10 PRINT "Bonjour le monde!"\n20 END',
      hints: [
        'Utilisez la commande PRINT pour afficher du texte.',
      ],
      requirements: [
        'Le message exact',
      ],
    ),

    Challenge(
      id: 'ch_11',
      title: 'Calcul simple',
      durationMinutes: 5,
      difficulty: 'facile',
      description: 'Calculez et affichez le résultat de 15 + 27.',
      startingCode: '10 REM Calculez 15 + 27\n20 END',
      solution: '10 PRINT 15 + 27\n20 END',
      hints: [
        'Vous pouvez mettre un calcul directement dans PRINT.',
      ],
      requirements: [
        'Le calcul est fait par le programme',
      ],
    ),

    Challenge(
      id: 'ch_12',
      title: 'Variables simples',
      durationMinutes: 5,
      difficulty: 'facile',
      description: 'Créez une variable A avec la valeur 10 et affichez-la.',
      startingCode: '10 REM Créez la variable A\n20 REM Affichez A\n30 END',
      solution: '10 LET A = 10\n20 PRINT A\n30 END',
      hints: [
        'Utilisez LET pour assigner une valeur à une variable.',
      ],
      requirements: [
        'Une variable A',
        'La valeur 10 affichée',
      ],
    ),

    Challenge(
      id: 'ch_13',
      title: 'Boucle FOR simple',
      durationMinutes: 10,
      difficulty: 'moyen',
      description: 'Affichez les nombres de 1 à 10 avec une boucle FOR.',
      startingCode: '10 REM Boucle de 1 à 10\n20 REM Votre code ici\n30 END',
      solution: '10 FOR I = 1 TO 10\n20 PRINT I\n30 NEXT I\n40 END',
      hints: [
        'Utilisez FOR...NEXT pour créer une boucle.',
      ],
      requirements: [
        'Une boucle FOR',
        'Les nombres de 1 à 10',
      ],
    ),

    Challenge(
      id: 'ch_14',
      title: 'Condition IF',
      durationMinutes: 10,
      difficulty: 'moyen',
      description: 'Demandez un nombre à l\'utilisateur. S\'il est positif, affichez "Positif", sinon affichez "Négatif ou nul".',
      startingCode: '10 REM Demandez un nombre\n20 REM Vérifiez si positif\n30 END',
      solution: '10 INPUT "Entrez un nombre: ";N\n20 IF N > 0 THEN PRINT "Positif"\n30 IF N <= 0 THEN PRINT "Négatif ou nul"\n40 END',
      hints: [
        'Utilisez INPUT pour la saisie et IF...THEN pour la condition.',
      ],
      requirements: [
        'Utilise INPUT',
        'Gère les deux cas',
      ],
    ),

    Challenge(
      id: 'ch_15',
      title: 'Tableau',
      durationMinutes: 10,
      difficulty: 'moyen',
      description: 'Créez un tableau de 5 éléments, remplissez-le de 10 à 50, puis affichez le 3ème élément.',
      startingCode: '10 REM Déclarez un tableau\n20 REM Remplissez-le\n30 REM Affichez le 3ème\n40 END',
      solution: '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 LET T(I) = I * 10\n40 NEXT I\n50 PRINT T(3)\n60 END',
      hints: [
        'Utilisez DIM pour déclarer le tableau, puis une boucle pour le remplir.',
      ],
      requirements: [
        'Un tableau de 5 éléments',
        'Une boucle de remplissage',
      ],
    ),

    Challenge(
      id: 'ch_16',
      title: 'Jeu de devinette',
      durationMinutes: 30,
      difficulty: 'difficile',
      description: 'Créez un jeu où l\'ordinateur choisit un nombre aléatoire entre 1 et 100, et le joueur doit le deviner.',
      startingCode: '10 REM Jeu de devinette\n20 REM Générez un nombre aléatoire\n30 REM Boucle de devinette\n40 END',
      solution: '5 RANDOMIZE TIMER\n10 LET N = INT(RND * 100) + 1\n20 LET T = 0\n30 INPUT "Devinez (1-100): ";G\n40 LET T = T + 1\n50 IF G < N THEN PRINT "Trop petit!" : GOTO 30\n60 IF G > N THEN PRINT "Trop grand!" : GOTO 30\n70 PRINT "Bravo! Trouvé en " ; T ; " essais"\n80 END',
      hints: [
        'Utilisez RND pour le nombre aléatoire, GOTO pour la boucle, et INPUT pour la saisie.',
      ],
      requirements: [
        'Un nombre aléatoire entre 1 et 100',
        'Un compteur d\'essais',
      ],
    ),
  ];
}

// ============================
// BUG HUNTER LEVELS
// ============================

List<BugHunterLevel> getBugHunterLevels() {
  return [
    BugHunterLevel(
      id: 'bh_01',
      difficulty: 'facile',
      title: 'Erreur d\'affichage',
      buggyCode: '10 PRINT "Bonjour"\n20 PRINT "Monde"\n30 END',
      bugDescription: 'Le programme devrait afficher "Bonjour Monde" sur une seule ligne, mais il affiche sur deux lignes.',
      explanation: 'Pour afficher sur la même ligne, il faut utiliser le point-virgule (;) au lieu du retour à la ligne automatique de PRINT.',
      fixedCode: '10 PRINT "Bonjour ";\n20 PRINT "Monde"\n30 END',
      choices: [
        'Utiliser POINT-VIRGULE après "Bonjour " dans la ligne 10',
        'Supprimer la ligne 20',
        'Ajouter GOTO entre les deux lignes',
        'Remplacer PRINT par INPUT',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_02',
      difficulty: 'facile',
      title: 'Boucle infinie',
      buggyCode: '10 LET N = 0\n20 WHILE N < 5\n30 PRINT N\n40 WEND\n50 END',
      bugDescription: 'Ce programme devrait compter de 0 à 4 puis s\'arrêter, mais il tourne à l\'infini.',
      explanation: 'La variable N n\'est jamais modifiée dans la boucle. Sans incrémenter N, la condition N < 5 reste toujours vraie.',
      fixedCode: '10 LET N = 0\n20 WHILE N < 5\n30 PRINT N\n40 LET N = N + 1\n50 WEND\n60 END',
      choices: [
        'Ajouter LET N = N + 1 dans la boucle',
        'Changer WHILE en FOR',
        'Ajouter END avant WEND',
        'Supprimer le WHILE',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_03',
      difficulty: 'facile',
      title: 'Variable non initialisée',
      buggyCode: '10 PRINT SOMME\n20 LET SOMME = A + B\n30 LET A = 5\n40 LET B = 3\n50 END',
      bugDescription: 'Le programme affiche 0 au lieu du résultat du calcul.',
      explanation: 'La ligne 10 affiche SOMME avant qu\'il ne soit calculé. Les instructions doivent être dans le bon ordre : initialiser A et B, calculer SOMME, puis afficher.',
      fixedCode: '10 LET A = 5\n20 LET B = 3\n30 LET SOMME = A + B\n40 PRINT SOMME\n50 END',
      choices: [
        'Réorganiser les lignes dans le bon ordre logique',
        'Ajouter LET SOMME = 0 au début',
        'Remplacer PRINT par INPUT',
        'Ajouter une boucle FOR',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_04',
      difficulty: 'moyen',
      title: 'Erreur de syntaxe FOR',
      buggyCode: '10 FOR I = 1 TO 5\n20 PRINT I\n30 WEND',
      bugDescription: 'Le programme ne s\'exécute pas. Il y a une erreur de syntaxe.',
      explanation: 'La boucle FOR doit être fermée par NEXT, pas par WEND. WEND est utilisé avec WHILE.',
      fixedCode: '10 FOR I = 1 TO 5\n20 PRINT I\n30 NEXT I\n40 END',
      choices: [
        'Remplacer WEND par NEXT I',
        'Remplacer FOR par WHILE',
        'Supprimer la ligne 30',
        'Ajouter END après WEND',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_05',
      difficulty: 'moyen',
      title: 'Division par zéro',
      buggyCode: '10 INPUT "Dividende : ", A\n20 INPUT "Diviseur : ", B\n30 LET R = A / B\n40 PRINT "Résultat : "; R\n50 END',
      bugDescription: 'Le programme plante quand l\'utilisateur entre 0 comme diviseur.',
      explanation: 'Il faut vérifier que le diviseur n\'est pas nul avant de faire la division. Un IF THEN peut gérer ce cas.',
      fixedCode: '10 INPUT "Dividende : ", A\n20 INPUT "Diviseur : ", B\n30 IF B = 0 THEN PRINT "Erreur : division par zéro !" : GOTO 60\n40 LET R = A / B\n50 PRINT "Résultat : "; R\n60 END',
      choices: [
        'Ajouter une vérification IF B = 0 avant la division',
        'Ajouter ON ERROR GOTO',
        'Remplacer / par *',
        'Ajouter une boucle de contrôle',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_06',
      difficulty: 'moyen',
      title: 'Mauvaise concaténation',
      buggyCode: '10 LET NOM\$ = "Jean"\n20 LET PRENOM\$ = "Dupont"\n30 LET FULL\$ = NOM\$ + PRENOM\$\n40 PRINT FULL\$\n50 END',
      bugDescription: 'Le programme affiche "JeanDupont" au lieu de "Jean Dupont".',
      explanation: 'Il manque un espace entre les deux noms lors de la concaténation. Il faut ajouter un espace explicite.',
      fixedCode: '10 LET NOM\$ = "Jean"\n20 LET PRENOM\$ = " Dupont"\n30 LET FULL\$ = NOM\$ + PRENOM\$\n40 PRINT FULL\$\n50 END',
      choices: [
        'Ajouter un espace dans la chaîne " Dupont"',
        'Utiliser PRINT avec virgule',
        'Remplacer + par AND',
        'Ajouter LEN entre les deux',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_07',
      difficulty: 'moyen',
      title: 'Tableau hors limites',
      buggyCode: '10 DIM T(5)\n20 FOR I = 1 TO 6\n30 LET T(I) = I * 10\n40 NEXT I\n50 END',
      bugDescription: 'Le programme provoque une erreur "Subscript out of range" à l\'exécution.',
      explanation: 'Le tableau T a 5 éléments (indices 0 à 5), mais la boucle va de 1 à 6. T(6) est en dehors des limites.',
      fixedCode: '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 LET T(I) = I * 10\n40 NEXT I\n50 END',
      choices: [
        'Changer la boucle de 1 TO 5 au lieu de 1 TO 6',
        'Augmenter DIM à 6',
        'Ajouter ON ERROR GOTO',
        'Utiliser WHILE au lieu de FOR',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_08',
      difficulty: 'difficile',
      title: 'Comparaison de chaîne et nombre',
      buggyCode: '10 LET A\$ = "25"\n20 LET B = 25\n30 IF A\$ = B THEN PRINT "Égaux"\n40 END',
      bugDescription: 'Le programme s\'arrête avec l\'erreur « Type mismatch » à la ligne 30.',
      explanation: 'A est une chaîne ("25") et B est un nombre (25). En BASIC, un nombre et une chaîne ne sont jamais égaux même si leur contenu est le même.',
      fixedCode: '10 LET A\$ = "25"\n20 LET B = 25\n30 IF VAL(A\$) = B THEN PRINT "Égaux"\n40 END',
      choices: [
        'Utiliser VAL(A\$) pour convertir la chaîne en nombre',
        'Ajouter des guillemets autour de B',
        'Remplacer = par <>',
        'Remplacer IF par WHILE',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_09',
      difficulty: 'difficile',
      title: 'Boucle FOR inversée',
      buggyCode: '10 FOR I = 10 TO 1\n20 PRINT I\n30 NEXT I\n40 END',
      bugDescription: 'Le programme devrait afficher les nombres de 10 à 1, mais il n\'affiche rien.',
      explanation: 'La boucle FOR I = 10 TO 1 sans STEP -1 ne s\'exécute jamais car on ne peut pas aller de 10 à 1 en incrémentant de 1.',
      fixedCode: '10 FOR I = 10 TO 1 STEP -1\n20 PRINT I\n30 NEXT I\n40 END',
      choices: [
        'Ajouter STEP -1 à la boucle FOR',
        'Inverser les bornes : FOR I = 1 TO 10',
        'Remplacer FOR par WHILE',
        'Ajouter un IF dans la boucle',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_10',
      difficulty: 'difficile',
      title: 'Suppression dans un tableau',
      buggyCode: '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 T(I) = I * 10\n40 NEXT I\n50 FOR I = 3 TO 5\n60 T(I) = T(I+1)\n70 NEXT I\n80 END',
      bugDescription: 'On veut supprimer l\'élément 3 du tableau, mais le programme s\'arrête avec « Subscript out of range ».',
      explanation: 'Quand I vaut 5, T(I+1) lit T(6), qui n\'existe pas. Pour décaler vers la gauche, la boucle doit s\'arrêter à l\'avant-dernier élément.',
      fixedCode: '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 T(I) = I * 10\n40 NEXT I\n50 FOR I = 3 TO 4\n60 T(I) = T(I+1)\n70 NEXT I\n80 END',
      choices: [
        'Arrêter la boucle de décalage à 4 au lieu de 5',
        'Commencer la boucle à 1',
        'Utiliser WHILE au lieu de FOR',
        'Utiliser STEP -1',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_11',
      difficulty: 'difficile',
      title: 'Sous-routine exécutée en trop',
      buggyCode: '10 PRINT "Début"\n20 GOSUB 100\n30 PRINT "Fin"\n100 PRINT "Sous-routine"\n110 RETURN',
      bugDescription: '« Sous-routine » s\'affiche deux fois, puis le programme s\'arrête avec « RETURN without GOSUB ».',
      explanation: 'Rien n\'arrête le programme principal après la ligne 30 : il continue dans la sous-routine sans passer par GOSUB, et RETURN ne sait plus où revenir. Il faut un END avant les sous-routines.',
      fixedCode: '10 PRINT "Début"\n20 GOSUB 100\n30 PRINT "Fin"\n40 END\n100 PRINT "Sous-routine"\n110 RETURN',
      choices: [
        'Ajouter 40 END avant la sous-routine',
        'Supprimer la ligne 110 RETURN',
        'Ajouter un deuxième RETURN',
        'Remplacer GOSUB par GOTO',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_12',
      difficulty: 'expert',
      title: 'Rotation d\'un tableau',
      buggyCode: '10 DIM T(10)\n20 FOR I = 1 TO 10\n30 T(I) = I\n40 NEXT I\n50 FOR I = 1 TO 9\n60 T(I) = T(I+1)\n70 NEXT I\n80 FOR I = 1 TO 10\n90 PRINT T(I);\n100 NEXT I\n110 END',
      bugDescription: 'On veut faire tourner le tableau d\'un cran vers la gauche, mais le 1 a disparu et le 10 apparaît deux fois.',
      explanation: 'Le décalage écrase T(1) avec T(2), puis T(2) avec T(3), etc. Le premier élément est perdu. Il faut sauvegarder le premier élément avant le décalage.',
      fixedCode: '10 DIM T(10)\n20 FOR I = 1 TO 10\n30 T(I) = I\n40 NEXT I\n50 FIRST = T(1)\n60 FOR I = 1 TO 9\n70 T(I) = T(I+1)\n80 NEXT I\n90 T(10) = FIRST\n100 FOR I = 1 TO 10\n110 PRINT T(I);\n120 NEXT I\n130 END',
      choices: [
        'Sauvegarder T(1) dans une variable avant le décalage',
        'Utiliser un deuxième tableau',
        'Inverser la boucle de décalage',
        'Ajouter un compteur de décalage',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_13',
      difficulty: 'expert',
      title: 'Priorité des opérateurs',
      buggyCode: '10 LET A = 2\n20 LET B = 3\n30 LET C = 4\n40 LET R = A + B * C\n50 PRINT R\n60 END',
      bugDescription: 'On veut additionner A et B, puis multiplier par C. Le résultat attendu est 20, mais le programme affiche 14.',
      explanation: 'La multiplication est effectuée avant l\'addition selon la priorité. Pour forcer l\'addition en premier, il faut utiliser des parenthèses.',
      fixedCode: '10 LET A = 2\n20 LET B = 3\n30 LET C = 4\n40 LET R = (A + B) * C\n50 PRINT R\n60 END',
      choices: [
        'Ajouter des parenthèses : (A + B) * C',
        'Écrire B * C + A',
        'Échanger les lignes 10 et 20',
        'Remplacer * par +',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_14',
      difficulty: 'expert',
      title: 'GOSUB et GOTO confondus',
      buggyCode: '10 GOTO 100\n20 PRINT "Suite du programme"\n30 END\n100 PRINT "Sous-routine"\n110 RETURN',
      bugDescription: 'Le programme affiche « Sous-routine » puis s\'arrête avec « RETURN without GOSUB ».',
      explanation: 'GOTO saute sans mémoriser d\'où il vient. Pour pouvoir revenir avec RETURN, il faut appeler la sous-routine avec GOSUB.',
      fixedCode: '10 GOSUB 100\n20 PRINT "Suite du programme"\n30 END\n100 PRINT "Sous-routine"\n110 RETURN',
      choices: [
        'Remplacer GOTO par GOSUB à la ligne 10',
        'Supprimer la ligne 30 END',
        'Ajouter un deuxième RETURN',
        'Remplacer RETURN par END',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_15',
      difficulty: 'expert',
      title: 'Index de tableau avec WHILE',
      buggyCode: '10 DIM T(5)\n20 I = 1\n30 WHILE I <= 5\n40 T(I) = I * 2\n50 WEND\n60 FOR I = 1 TO 5\n70 PRINT T(I)\n80 NEXT I\n90 END',
      bugDescription: 'Le programme devrait afficher 2, 4, 6, 8, 10, mais il reste bloqué sans rien afficher.',
      explanation: 'La boucle WHILE ne contient pas d\'incrémentation de I. I reste à 1 et la boucle est infinie. Il manque I = I + 1.',
      fixedCode: '10 DIM T(5)\n20 I = 1\n30 WHILE I <= 5\n40 T(I) = I * 2\n50 I = I + 1\n60 WEND\n70 FOR I = 1 TO 5\n80 PRINT T(I)\n90 NEXT I\n100 END',
      choices: [
        'Ajouter I = I + 1 dans la boucle WHILE',
        'Remplacer WHILE par FOR',
        'Initialiser I = 0 au lieu de I = 1',
        'Ajouter END dans la boucle WHILE',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_16',
      difficulty: 'facile',
      title: 'Y a-t-il un bug ?',
      buggyCode: '10 LET X = 5\n20 LET Y = 10\n30 PRINT X + Y',
      bugDescription: 'Ce code est-il correct ?',
      explanation: 'Ce code est correct : il affiche 15. END est recommandé, mais pas obligatoire à la fin du programme.',
      fixedCode: '10 LET X = 5\n20 LET Y = 10\n30 PRINT X + Y',
      choices: [
        'Oui, ce code est correct',
        'Non, LET ne s\'utilise pas ainsi',
        'Non, PRINT ne peut pas afficher une expression',
        'Non, il manque END',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_17',
      difficulty: 'moyen',
      title: 'Saisie et condition',
      buggyCode: '10 INPUT "Entrez un nombre: ";N\n20 IF N > 10 THEN PRINT "Grand"\n30 END',
      bugDescription: 'Ce code fonctionne-t-il ?',
      explanation: 'Ce code est correct : il demande un nombre et affiche « Grand » s\'il est supérieur à 10.',
      fixedCode: '10 INPUT "Entrez un nombre: ";N\n20 IF N > 10 THEN PRINT "Grand"\n30 END',
      choices: [
        'Oui, ce code est correct',
        'Non, la syntaxe de IF est incorrecte',
        'Non, INPUT ne peut pas avoir de message',
        'Non, il manque GOTO',
      ],
      correctIndex: 0,
    ),

    BugHunterLevel(
      id: 'bh_18',
      difficulty: 'difficile',
      title: 'Crochets ou parenthèses',
      buggyCode: '10 DIM A(5)\n20 FOR I = 1 TO 5\n30 LET A[I] = I * 2\n40 NEXT I\n50 PRINT A[3]\n60 END',
      bugDescription: 'Le programme est refusé avec une erreur de syntaxe.',
      explanation: 'En BASIC, on accède aux éléments d\'un tableau avec des parenthèses : A(3) et non A[3].',
      fixedCode: '10 DIM A(5)\n20 FOR I = 1 TO 5\n30 LET A(I) = I * 2\n40 NEXT I\n50 PRINT A(3)\n60 END',
      choices: [
        'Remplacer les crochets par des parenthèses',
        'Supprimer DIM',
        'Ajouter STEP 1 à la boucle',
        'Remplacer PRINT par INPUT',
      ],
      correctIndex: 0,
    ),
  ];
}

class ProjectsData {
  static List<Project> get miniProjects =>
      getAllProjects().where((p) => !p.isGrandProject).toList();
  static List<Project> get grandProjects =>
      getAllProjects().where((p) => p.isGrandProject).toList();
  static Project? getProject(String id) {
    try {
      return getAllProjects().firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
