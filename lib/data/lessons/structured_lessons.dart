import '../../models/lesson.dart';

List<Lesson> getStructuredLessons() {
  return [
    Lesson(
      id: 'struct_01',
      title: "Architecture d'un programme",
      subtitle: "Concevez des programmes bien organisés et faciles à maintenir",
      level: 8,
      order: 1,
      category: "Programmation structurée",
      tags: const ['architecture', 'conception', 'organisation', 'structure'],
      sections: [
        LessonSection(
          title: "Les principes de la programmation structurée",
          content:
              "La programmation structurée est une méthode pour écrire du code clair, "
              "prévisible et facile à modifier. Elle repose sur trois principes fondamentaux :\n\n"
              "1. Séquence : les instructions s'exécutent dans l'ordre, de haut en bas.\n\n"
              "2. Sélection : les conditions (IF/THEN/ELSE) permettent de choisir "
              "quel chemin prendre.\n\n"
              "3. Répétition : les boucles (FOR, WHILE, DO) permettent de répéter.\n\n"
              "C'est tout ! Tout programme, aussi complexe soit-il, est construit "
              "avec ces trois blocs de base. La clé est de les organiser intelligemment.",
        ),
        LessonSection(
          title: "Le flux d'un programme",
          content:
              "Un programme suit un flux logique :\n\n"
              "1. Initialisation : préparer les variables, les constantes, les fichiers.\n"
              "2. Traitement : effectuer les calculs et les opérations.\n"
              "3. Affichage : montrer les résultats à l'utilisateur.\n"
              "4. Nettoyage : fermer les fichiers, libérer les ressources.\n\n"
              "Exemple :\n"
              "' 1. Initialisation\n"
              "score = 0\n"
              "niveau = 1\n\n"
              "' 2. Traitement\n"
              "DO\n"
              "    score = score + JouerNiveau(niveau)\n"
              "    niveau = niveau + 1\n"
              "LOOP UNTIL score < 0\n\n"
              "' 3. Affichage\n"
              'PRINT "Score final : "; score\n'
              'PRINT "Niveau atteint : "; niveau - 1\n\n'
              "' 4. Nettoyage\n"
              "SauvegarderScore(score)",
        ),
        LessonSection(
          title: "Séparer les responsabilités",
          content:
              "Chaque partie du programme doit avoir UNE responsabilité précise :\n\n"
              "- Module de saisie : demande les données à l'utilisateur.\n"
              "- Module de traitement : effectue les calculs.\n"
              "- Module d'affichage : montre les résultats.\n"
              "- Module de sauvegarde : stocke les données.\n\n"
              "Exemple structuré :\n"
              "SUB SaisirDonnees(nom\$, age)\n"
              '    INPUT "Nom : "; nom\$\n'
              '    INPUT "Âge : "; age\n'
              "END SUB\n\n"
              "FUNCTION CalculerIMC(poids, taille)\n"
              "    CalculerIMC = poids / (taille ^ 2)\n"
              "END FUNCTION\n\n"
              "SUB AfficherResultat(imc)\n"
              '    PRINT "IMC : "; imc\n'
              '    IF imc < 18.5 THEN PRINT "Insuffisance pondérale"\n'
              '    IF imc >= 18.5 AND imc < 25 THEN PRINT "Poids normal"\n'
              '    IF imc >= 25 THEN PRINT "Surpoids"\n'
              "END SUB",
        ),
        LessonSection(
          title: "La décomposition en sous-problèmes",
          content:
              "Quand un problème est trop complexe, décomposez-le en sous-problèmes plus petits.\n\n"
              "Problème : créer un jeu de quiz avec scoring.\n\n"
              "Sous-problèmes :\n"
              "1. Afficher les questions.\n"
              "2. Vérifier les réponses.\n"
              "3. Calculer le score.\n"
              "4. Afficher le score final.\n"
              "5. Sauvegarder les scores.\n\n"
              "Chaque sous-problème devient un SUB ou une FUNCTION :\n"
              "SUB AfficherQuestion(num, question\$, reponse\$)\n"
              "FUNCTION VerifierReponse(reponseUtilisateur\$, bonneReponse\$)\n"
              "FUNCTION CalculerScore(bonnesReponses, total)\n"
              "SUB AfficherResultatFinal(score, total)\n"
              "SUB SauvegarderScore(nom\$, score)\n\n"
              "Ensuite, le programme principal devient un simple orchestrateur.",
        ),
        LessonSection(
          title: "Programme structuré complet",
          content:
              "' === PROGRAMME PRINCIPAL ===\n"
              "SUB Main\n"
              '    PRINT "=== GESTIONNAIRE DE CONTACTS ==="\n'
              "    DO\n"
              '        PRINT "1. Ajouter un contact"\n'
              '        PRINT "2. Lister les contacts"\n'
              '        PRINT "3. Rechercher un contact"\n'
              '        PRINT "4. Quitter"\n'
              '        INPUT "Choix : "; choix\n\n'
              "        SELECT CASE choix\n"
              "            CASE 1 : CALL AjouterContact\n"
              "            CASE 2 : CALL ListerContacts\n"
              "            CASE 3 : CALL RechercherContact\n"
              "            CASE 4 : EXIT DO\n"
              "            CASE ELSE : PRINT \"Choix invalide\"\n"
              "        END SELECT\n"
              "    LOOP\n"
              "END SUB\n\n"
              "' === SOUS-PROGRAMMES ===\n"
              "SUB AjouterContact\n"
              "    ' Code d'ajout\n"
              "END SUB\n\n"
              "SUB ListerContacts\n"
              "    ' Code de listing\n"
              "END SUB\n\n"
              "SUB RechercherContact\n"
              "    ' Code de recherche\n"
              "END SUB",
        ),
        LessonSection(
          title: "Erreurs de conception courantes",
          content:
              "1. Tout mettre dans le programme principal :\n"
              "   Si votre programme fait plus de 100 lignes sans SUB/FUNCTION, "
              "   c'est le moment de le découper.\n\n"
              "2. Mélanger les responsabilités :\n"
              "   Un SUB qui fait la saisie ET le calcul ET l'affichage est trop chargé.\n\n"
              "3. Trop de paramètres :\n"
              "   Si un SUB a plus de 5 paramètres, envisagez un enregistrement (TYPE).\n\n"
              "4. Code dupliqué :\n"
              "   Si vous copiez-collez du code, créez un SUB/FUNCTION à la place.",
          exercise:
              "Concevez et créez :\n"
              "1. Un jeu de quiz structuré avec au moins 5 questions.\n"
              "2. Un gestionnaire de contacts avec ajout, recherche et suppression.\n"
              "3. Un convertisseur d'unités extensible (ajouter de nouvelles conversions).",
        ),
      ],
    ),
    Lesson(
      id: 'struct_02',
      title: "Nommer correctement",
      subtitle: "Choisissez des noms significatifs pour vos variables et fonctions",
      level: 8,
      order: 2,
      category: "Programmation structurée",
      tags: const ['noms', 'conventions', 'lisibilité', 'bonnes pratiques'],
      sections: [
        LessonSection(
          title: "L'importance des noms",
          content:
              "Des noms clairs rendent le code auto-documenté. Comparez :\n\n"
              "Code peu lisible :\n"
              "FOR i = 0 TO 9\n"
              "    a(i) = INT(RND * 100)\n"
              "NEXT i\n"
              "m = 0\n"
              "FOR i = 0 TO 9\n"
              "    m = m + a(i)\n"
              "NEXT i\n"
              "PRINT m / 10\n\n"
              "Code lisible :\n"
              "FOR i = 0 TO 9\n"
              "    notes(i) = INT(RND * 100)\n"
              "NEXT i\n"
              "somme = 0\n"
              "FOR i = 0 TO 9\n"
              "    somme = somme + notes(i)\n"
              "NEXT i\n"
              "PRINT somme / 10\n\n"
              "Le second code est compréhensible sans aucun commentaire !",
        ),
        LessonSection(
          title: "Conventions de nommage",
          content:
              "Voici les conventions recommandées :\n\n"
              "Variables :\n"
              "- minuscules avec underscores : note_etudiant, score_final\n"
              "- Pas d'abbreviations : utilisateur, pas utl\n"
              "- Noms significatifs : temperature_celsius, pas tc\n\n"
              "Fonctions :\n"
              "- Commencer par un verbe : CalculerMoyenne, AfficherResultat\n"
              "- Ou décrire ce qu'elles retournent : EstPair, PlusGrand\n\n"
              "Constantes :\n"
              "- MAJUSCULES : PI, GRAVITE, TAUX_TVA\n\n"
              "Sous-programmes :\n"
              "- Verbe + nom : AjouterContact, SupprimerFichier\n"
              "- Question : EstValide, ContientCaractere\n\n"
              "Chaînes :\n"
              "- Toujours suffixe \$ : nom\$, message\$, fichier\$",
        ),
        LessonSection(
          title: "Noms à éviter",
          content:
              "1. Lettres isolées (sauf dans les boucles) :\n"
              "   x, y, a, b → Utilisez score, largeur, etc.\n\n"
              "2. Noms ambigus :\n"
              "   data → Quel type de données ? Données comment ?\n"
              "   traitement → Quel traitement ?\n\n"
              "3. Noms trompeurs :\n"
              "   age_en_mois si c'est en années.\n"
              "   somme si c'est une moyenne.\n\n"
              "4. Mots-clés BASIC :\n"
              "   PRINT, INPUT, IF, THEN, FOR, WHILE, etc.\n"
              "   Ne jamais utiliser ces noms comme variables.\n\n"
              "5. Noms trop longs :\n"
              "   le_nombre_total_des_eleves_de_la_classe_de_troisieme\n"
              "   → total_eleves ou nb_eleves suffit.",
        ),
        LessonSection(
          title: "Programme bien nommé",
          content:
              "TYPE CompteBancaire\n"
              "    titulaire AS STRING * 50\n"
              "    solde AS DOUBLE\n"
              "    actif AS INTEGER\n"
              "END TYPE\n\n"
              "SUB Crediter(compte AS CompteBancaire, montant AS DOUBLE)\n"
              "    IF montant > 0 THEN\n"
              "        compte.solde = compte.solde + montant\n"
              "        PRINT \"Dépôt de \"; montant; \" effectué.\"\n"
              "    ELSE\n"
              "        PRINT \"Montant invalide.\"\n"
              "    END IF\n"
              "END SUB\n\n"
              "SUB Debiter(compte AS CompteBancaire, montant AS DOUBLE)\n"
              "    IF montant > 0 AND montant <= compte.solde THEN\n"
              "        compte.solde = compte.solde - montant\n"
              "        PRINT \"Retrait de \"; montant; \" effectué.\"\n"
              "    ELSE\n"
              "        PRINT \"Solde insuffisant.\"\n"
              "    END IF\n"
              "END SUB\n\n"
              "Chaque nom raconte une histoire : on comprend immédiatement le rôle.",
        ),
        LessonSection(
          title: "Erreurs de nommage courantes",
          content:
              "1. Noms identiques pour des choses différentes :\n"
              "   Ne pas utiliser 'compte' pour un compte bancaire ET un compteur.\n\n"
              "2. Incohérence :\n"
              "   'calculer_moyenne', 'trier_liste', 'estValide' → Mélange de conventions.\n"
              "   Soyez cohérent dans tout le projet.\n\n"
              "3. Noms trop génériques :\n"
              "   'donnee1', 'donnee2' → Utilisez 'nom_etudiant', 'note_finale'.\n\n"
              "4. Fautes d'orthographe :\n"
              "   'moyene' au lieu de 'moyenne'. Les ordinateurs sont littéraux !",
          exercise:
              "Reprenez un de vos anciens programmes et :\n"
              "1. Renommez toutes les variables avec des noms significatifs.\n"
              "2. Renommez les SUB/FUNCTION avec des verbes explicites.\n"
              "3. Créez des constantes pour les valeurs magiques.",
        ),
      ],
    ),
    Lesson(
      id: 'struct_03',
      title: "Refactoring et débogage",
      subtitle: "Améliorez et corrigez votre code comme un professionnel",
      level: 8,
      order: 3,
      category: "Programmation structurée",
      tags: const ['refactoring', 'débogage', 'optimisation', 'amélioration'],
      sections: [
        LessonSection(
          title: "Qu'est-ce que le refactoring ?",
          content:
              "Le refactoring consiste à améliorer la structure du code sans changer "
              "son comportement. C'est comme réorganiser une chambre : les meubles sont "
              "les mêmes, mais tout est plus facile à trouver.\n\n"
              "Quand refactorer :\n"
              "- Le code fonctionne mais est difficile à comprendre.\n"
              "- Vous copiez-collez du code.\n"
              "- Une fonction fait trop de choses.\n"
              "- Les noms sont peu clairs.\n\n"
              "Règle d'or : ne refactorez QUE quand le code fonctionne. "
              "Corrigez d'abord les bugs, puis améliorez la structure.",
        ),
        LessonSection(
          title: "Techniques de refactoring",
          content:
              "1. Extraire une fonction :\n"
              "   Si vous voyez le même code 3 fois, créez un SUB/FUNCTION.\n\n"
              "2. Renommer pour clarifier :\n"
              "   'x' → 'score_joueur'\n"
              "   'f()' → 'calculer_prix_total()'\n\n"
              "3. Simplifier les conditions :\n"
              "   IF a = 1 AND b = 2 AND c = 3 THEN → Fonctionne, mais long.\n"
              "   Créez une fonction ValiderConditions().\n\n"
              "4. Éliminer le code mort :\n"
              "   Si du code ne s'exécute jamais, supprimez-le.\n\n"
              "5. Constantes pour les valeurs magiques :\n"
              "   TAUX_TVA = 0.20 au lieu de 0.2 partout.",
        ),
        LessonSection(
          title: "Le débogage : techniques de base",
          content:
              "Le débogage est l'art de trouver et corriger les erreurs. Voici les techniques :\n\n"
              "1. Affichage de débogage :\n"
              "   Ajoutez des PRINT pour voir les valeurs des variables :\n"
              '   PRINT "DEBUG: x = "; x\n'
              '   PRINT "DEBUG: dans la boucle, i = "; i\n\n'
              "2. Test unitaire :\n"
              "   Testez chaque SUB/FUNCTION isolément avec des valeurs connues.\n\n"
              "3. Réduire le problème :\n"
              "   Si le programme ne fonctionne pas, créez une version simplifiée "
              "qui fonctionne, puis ajoutez la complexité progressivement.\n\n"
              "4. Lire les messages d'erreur :\n"
              "   Ils indiquent souvent la ligne exacte et le type d'erreur.",
        ),
        LessonSection(
          title: "Types d'erreurs courantes",
          content:
              "1. Erreur de syntaxe : le code ne respecte pas les règles du langage.\n"
              "   Exemple : PRINT \"Bonjour (guillemet non fermé)\n"
              "   Solution : corriger la syntaxe.\n\n"
              "2. Erreur d'exécution : le code est syntaxiquement correct mais échoue.\n"
              "   Exemple : division par zéro, indice hors limites.\n"
              "   Solution : vérifier les conditions avant l'opération.\n\n"
              "3. Erreur de logique : le programme fonctionne mais donne un mauvais résultat.\n"
              "   Exemple : moyenne = somme / 9 au lieu de / 10.\n"
              "   Solution : vérifier la logique avec des cas tests.\n\n"
              "4. Erreur de compilation : le code ne compile pas.\n"
              "   Solution : corriger les erreurs de syntaxe une par une.",
        ),
        LessonSection(
          title: "Exemple de refactoring complet",
          content:
              "AVANT (code non structuré) :\n"
              'INPUT "Nom : "; n\$\n'
              'INPUT "Prix : "; p\n'
              'INPUT "Quantité : "; q\n'
              "t = p * q\n"
              "IF t > 100 THEN t = t * 0.9\n"
              "IF t > 500 THEN t = t * 0.8\n"
              'PRINT "Total : "; t\n\n'
              "APRÈS (code refactorisé) :\n"
              "FUNCTION CalculerTotal(prix, quantite, remise)\n"
              "    total = prix * quantite\n"
              "    total = total * (1 - remise / 100)\n"
              "    CalculerTotal = total\n"
              "END FUNCTION\n\n"
              "FUNCTION DeterminerRemise(total)\n"
              "    IF total > 500 THEN\n"
              "        DeterminerRemise = 20\n"
              "    ELSEIF total > 100 THEN\n"
              "        DeterminerRemise = 10\n"
              "    ELSE\n"
              "        DeterminerRemise = 0\n"
              "    END IF\n"
              "END FUNCTION\n\n"
              "' Programme principal\n"
              'INPUT "Nom : "; nom\$\n'
              'INPUT "Prix : "; prix\n'
              'INPUT "Quantité : "; quantite\n'
              "remise = DeterminerRemise(prix * quantite)\n"
              "total = CalculerTotal(prix, quantite, remise)\n"
              'PRINT "Total : "; total\n'
              'IF remise > 0 THEN PRINT "Remise : "; remise; "%"\n',
          commonMistakes:
              "- Refactoriser un code qui ne fonctionne pas encore.\n"
              "- Changer le comportement pendant le refactoring.\n"
              "- Ne pas tester après chaque modification.\n"
              "- Refactoriser trop en une fois.",
          exercise:
              "Prenez un de vos programmes et :\n"
              "1. Identifiez les parties qui se répètent.\n"
              "2. Extrayez-les en SUB/FUNCTION.\n"
              "3. Renommez les variables pour plus de clarté.\n"
              "4. Ajoutez des constantes pour les valeurs magiques.\n"
              "5. Testez que le programme fonctionne toujours.",
        ),
      ],
    ),
  ];
}
