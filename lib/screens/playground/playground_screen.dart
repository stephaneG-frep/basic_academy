import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';

class PlaygroundScreen extends StatefulWidget {
  const PlaygroundScreen({super.key});

  @override
  State<PlaygroundScreen> createState() => _PlaygroundScreenState();
}

class _PlaygroundScreenState extends State<PlaygroundScreen> {
  final TextEditingController _codeController = TextEditingController();
  final List<String> _templates = [
    'Hello World',
    'Variables',
    'Boucle FOR',
    'Condition IF',
    'Tableau',
    'Fonction',
  ];

  String _selectedTemplate = 'Hello World';

  @override
  void initState() {
    super.initState();
    _codeController.text = _getTemplate('Hello World');
  }

  String _getTemplate(String name) {
    switch (name) {
      case 'Hello World':
        return '10 PRINT "Bonjour le monde!"\n20 END';
      case 'Variables':
        return '10 LET NOME = "BASIC"\n20 LET ANNEE = 1964\n30 PRINT NOME\n40 END';
      case 'Boucle FOR':
        return '10 FOR I = 1 TO 10\n20 PRINT I\n30 NEXT I\n40 END';
      case 'Condition IF':
        return '10 INPUT "Nombre: ";N\n20 IF N > 10 THEN PRINT "Grand"\n30 END';
      case 'Tableau':
        return '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 LET T(I) = I * 10\n40 NEXT I\n50 PRINT T(3)\n60 END';
      case 'Fonction':
        return '10 GOSUB 100\n20 PRINT R\n30 END\n100 REM Calcul\n110 LET R = 5 + 3\n120 RETURN';
      default:
        return '';
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final lines = _codeController.text.split('\n');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Playground',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(
              Icons.file_copy,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
            onSelected: (value) {
              setState(() {
                _selectedTemplate = value;
                _codeController.text = _getTemplate(value);
              });
            },
            itemBuilder: (context) => _templates
                .map((t) => PopupMenuItem(value: t, child: Text(t)))
                .toList(),
          ),
          IconButton(
            icon: Icon(
              Icons.copy,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _codeController.text));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Code copie!')),
              );
            },
          ),
          IconButton(
            icon: Icon(
              Icons.delete,
              color: isRetro ? const Color(0xFFFF6584) : cs.error,
            ),
            onPressed: () => _codeController.clear(),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: isRetro
                ? const Color(0xFF33FF33).withValues(alpha: 0.05)
                : cs.surfaceContainerHighest.withValues(alpha: 0.3),
            child: Row(
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  size: 16,
                  color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Modele: $_selectedTemplate',
                    style: TextStyle(
                      fontSize: 13,
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color:
                  isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 45,
                    padding: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                      color: isRetro
                          ? const Color(0xFF111111)
                          : const Color(0xFF252525),
                      border: Border(
                        right: BorderSide(
                          color: isRetro
                              ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                              : Colors.grey.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    child: Column(
                      children: List.generate(lines.length, (i) {
                        return Container(
                          height: 22,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 13,
                              color: isRetro
                                  ? const Color(0xFF33FF33).withValues(alpha: 0.4)
                                  : Colors.grey.withValues(alpha: 0.5),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(12),
                      child: TextField(
                        controller: _codeController,
                        maxLines: null,
                        keyboardType: TextInputType.multiline,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 14,
                          color: isRetro
                              ? const Color(0xFF33FF33)
                              : const Color(0xFFD4D4D4),
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Ecrivez votre code BASIC ici...',
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: isRetro
                ? const Color(0xFFFFB000).withValues(alpha: 0.1)
                : Colors.orange.shade50,
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Execution locale externe necessaire avec FreeBASIC. '
                    'Copiez le code et executez-le dans un environnement FreeBASIC.',
                    style: TextStyle(
                      fontSize: 12,
                      color: isRetro
                          ? const Color(0xFFFFB000)
                          : Colors.orange.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
                border: Border(
                  top: BorderSide(
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                        : cs.outlineVariant,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Clipboard.setData(
                            ClipboardData(text: _codeController.text));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Code copie!')),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 18),
                      label: const Text('Copier'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Sauvegarde locale')),
                        );
                      },
                      icon: const Icon(Icons.save, size: 18),
                      label: const Text('Sauvegarder'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text('Fonctionnalite d\'export a venir')),
                        );
                      },
                      icon: const Icon(Icons.file_download, size: 18),
                      label: const Text('Exporter'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
