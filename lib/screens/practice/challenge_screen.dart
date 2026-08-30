import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../core/constants/app_constants.dart';

class ChallengeScreen extends StatefulWidget {
  final int durationMinutes;

  const ChallengeScreen({super.key, required this.durationMinutes});

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen> {
  int? _selectedChallenge;
  bool _showSolution = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final challenges = _getChallenges();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Challenge ${widget.durationMinutes} min',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: _selectedChallenge == null
          ? _buildChallengeList(challenges, isRetro, cs)
          : _buildChallengeDetail(challenges[_selectedChallenge!], isRetro, cs),
    );
  }

  Widget _buildChallengeList(
      List<Map<String, dynamic>> challenges, bool isRetro, ColorScheme cs) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final challenge = challenges[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                    : cs.primaryContainer,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                  ),
                ),
              ),
              title: Text(
                challenge['title'],
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isRetro ? const Color(0xFF33FF33) : null,
                ),
              ),
              subtitle: Text(
                challenge['difficulty'],
                style: TextStyle(
                  fontSize: 12,
                  color: isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                      : null,
                ),
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
              onTap: () {
                setState(() => _selectedChallenge = index);
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildChallengeDetail(
      Map<String, dynamic> challenge, bool isRetro, ColorScheme cs) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          TextButton.icon(
            onPressed: () {
              setState(() {
                _selectedChallenge = null;
                _showSolution = false;
              });
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('Retour aux défis'),
          ),

          const SizedBox(height: 8),

          // Title and difficulty
          Text(
            challenge['title'],
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.15)
                  : cs.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${challenge['difficulty']} • ${widget.durationMinutes} min',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Description
          Text(
            'Description',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                challenge['description'],
                style: TextStyle(
                  height: 1.5,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Starting code
          Text(
            'Code de départ',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(Icons.code, size: 16, color: Colors.grey[500]),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 16, color: Colors.grey),
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(text: challenge['startCode']),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Code copié!')),
                          );
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Colors.grey),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    challenge['startCode'],
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      color: isRetro
                          ? const Color(0xFF33FF33)
                          : const Color(0xFFD4D4D4),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Hints
          Card(
            color: isRetro
                ? const Color(0xFFFFB000).withValues(alpha: 0.1)
                : Colors.orange.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb,
                        color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Indice',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isRetro ? const Color(0xFFFFB000) : Colors.orange.shade800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    challenge['hint'],
                    style: TextStyle(
                      color: isRetro ? const Color(0xFFFFB000) : Colors.orange.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Solution toggle
          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.lock_outline,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                  title: Text(
                    _showSolution ? 'Solution' : 'Voir la solution',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isRetro ? const Color(0xFF33FF33) : null,
                    ),
                  ),
                  trailing: Icon(
                    _showSolution
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                  onTap: () {
                    setState(() => _showSolution = !_showSolution);
                  },
                ),
                if (_showSolution)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Card(
                      color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          challenge['solution'],
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 14,
                            color: isRetro
                                ? const Color(0xFF33FF33)
                                : const Color(0xFFD4D4D4),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Explanation
          Text(
            'Explication',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                challenge['explanation'],
                style: TextStyle(
                  height: 1.5,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getChallenges() {
    switch (widget.durationMinutes) {
      case 5:
        return [
          {
            'title': 'Afficher du texte',
            'difficulty': 'Facile',
            'description': 'Écrivez un programme BASIC qui affiche "Bonjour le monde!" à l\'écran.',
            'startCode': '10 REM Votre code ici\n20 END',
            'hint': 'Utilisez la commande PRINT pour afficher du texte.',
            'solution': '10 PRINT "Bonjour le monde!"\n20 END',
            'explanation': 'La commande PRINT affiche le texte entre guillemets à l\'écran.',
          },
          {
            'title': 'Calcul simple',
            'difficulty': 'Facile',
            'description': 'Calculez et affichez le résultat de 15 + 27.',
            'startCode': '10 REM Calculez 15 + 27\n20 END',
            'hint': 'Vous pouvez mettre un calcul directement dans PRINT.',
            'solution': '10 PRINT 15 + 27\n20 END',
            'explanation': 'PRINT peut évaluer des expressions mathématiques directement.',
          },
          {
            'title': 'Variables simples',
            'difficulty': 'Facile',
            'description': 'Créez une variable A avec la valeur 10 et affichez-la.',
            'startCode': '10 REM Créez la variable A\n20 REM Affichez A\n30 END',
            'hint': 'Utilisez LET pour assigner une valeur à une variable.',
            'solution': '10 LET A = 10\n20 PRINT A\n30 END',
            'explanation': 'LET assigne une valeur à une variable. PRINT l\'affiche ensuite.',
          },
        ];
      case 10:
        return [
          {
            'title': 'Boucle FOR simple',
            'difficulty': 'Moyen',
            'description': 'Affichez les nombres de 1 à 10 avec une boucle FOR.',
            'startCode': '10 REM Boucle de 1 à 10\n20 REM Votre code ici\n30 END',
            'hint': 'Utilisez FOR...NEXT pour créer une boucle.',
            'solution': '10 FOR I = 1 TO 10\n20 PRINT I\n30 NEXT I\n40 END',
            'explanation': 'La boucle FOR initialise I à 1, l\'incrémente jusqu\'à 10, et exécuté le code à chaque itération.',
          },
          {
            'title': 'Condition IF',
            'difficulty': 'Moyen',
            'description': 'Demandez un nombre à l\'utilisateur. S\'il est positif, affichez "Positif", sinon affichez "Négatif ou nul".',
            'startCode': '10 REM Demandez un nombre\n20 REM Vérifiez si positif\n30 END',
            'hint': 'Utilisez INPUT pour la saisie et IF...THEN pour la condition.',
            'solution': '10 INPUT "Entrez un nombre: ";N\n20 IF N > 0 THEN PRINT "Positif"\n30 IF N <= 0 THEN PRINT "Négatif ou nul"\n40 END',
            'explanation': 'INPUT récupère la saisie utilisateur. IF vérifie une condition et exécute THEN si vraie.',
          },
          {
            'title': 'Tableau',
            'difficulty': 'Moyen',
            'description': 'Créez un tableau de 5 éléments, remplissez-le de 10 à 50, puis affichez le 3ème élément.',
            'startCode': '10 REM Déclarez un tableau\n20 REM Remplissez-le\n30 REM Affichez le 3ème\n40 END',
            'hint': 'Utilisez DIM pour déclarer le tableau, puis une boucle pour le remplir.',
            'solution': '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 LET T(I) = I * 10\n40 NEXT I\n50 PRINT T(3)\n60 END',
            'explanation': 'DIM déclare un tableau. Les indices commencent généralement à 1.',
          },
        ];
      case 30:
        return [
          {
            'title': 'Jeu de devinette',
            'difficulty': 'Difficile',
            'description': 'Créez un jeu où l\'ordinateur choisit un nombre aléatoire entre 1 et 100, et le joueur doit le deviner.',
            'startCode': '10 REM Jeu de devinette\n20 REM Générez un nombre aléatoire\n30 REM Boucle de devinette\n40 END',
            'hint': 'Utilisez RND pour le nombre aléatoire, WHILE pour la boucle, et INPUT pour la saisie.',
            'solution': '10 LET N = INT(RND * 100) + 1\n20 LET T = 0\n30 INPUT "Devinez (1-100): ";G\n40 LET T = T + 1\n50 IF G < N THEN PRINT "Trop petit!" : GOTO 30\n60 IF G > N THEN PRINT "Trop grand!" : GOTO 30\n70 PRINT "Bravo! Trouvé en " ; T ; " essais"\n80 END',
            'explanation': 'RND génère un nombre aléatoire. WHILE/IF avec GOTO crée la boucle de répétition.',
          },
          {
            'title': 'Tri à bulles',
            'difficulty': 'Difficile',
            'description': 'Implémentez un tri à bulles pour trier un tableau de 10 nombres.',
            'startCode': '10 DIM T(10)\n20 REM Remplissez le tableau\n30 REM Triez avec tri à bulles\n40 REM Affichez le résultat\n50 END',
            'hint': 'Utilisez deux boucles imbriquées. Comparez chaque paire d\'éléments adjacents.',
            'solution': '10 DIM T(10)\n20 FOR I = 1 TO 10\n30 LET T(I) = INT(RND * 100)\n40 NEXT I\n50 FOR I = 1 TO 9\n60 FOR J = 1 TO 9-I\n70 IF T(J) > T(J+1) THEN S=T(J) : T(J)=T(J+1) : T(J+1)=S\n80 NEXT J\n90 NEXT I\n100 FOR I = 1 TO 10\n110 PRINT T(I);\n120 NEXT I\n130 END',
            'explanation': 'Le tri à bulles compare chaque paire et échange si nécessaire. Répète jusqu\'à ce que tout soit trié.',
          },
        ];
      default:
        return [];
    }
  }
}
