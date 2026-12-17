import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../providers/theme_provider.dart';
import '../../services/storage_service.dart';

const _templates = {
  'Hello World': '10 PRINT "Bonjour le monde !"\n20 END',
  'Variables':
      '10 LET NOM\$ = "BASIC"\n20 LET ANNEE = 1964\n30 PRINT NOM\$; ANNEE\n40 END',
  'Boucle FOR': '10 FOR I = 1 TO 10\n20 PRINT I\n30 NEXT I\n40 END',
  'Condition IF':
      '10 INPUT "Nombre : "; N\n20 IF N > 10 THEN PRINT "Grand"\n30 END',
  'Tableau':
      '10 DIM T(5)\n20 FOR I = 1 TO 5\n30 LET T(I) = I * 10\n40 NEXT I\n50 PRINT T(3)\n60 END',
  'Sous-programme':
      '10 GOSUB 100\n20 PRINT R\n30 END\n100 REM Calcul\n110 LET R = 5 + 3\n120 RETURN',
};

class PlaygroundScreen extends StatefulWidget {
  const PlaygroundScreen({super.key});

  @override
  State<PlaygroundScreen> createState() => _PlaygroundScreenState();
}

class _PlaygroundScreenState extends State<PlaygroundScreen> {
  final _codeController =
      TextEditingController(text: _templates['Hello World']);
  String _name = 'Hello World';

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _message(String text, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text), action: action));
  }

  /// Remplace le code affiché, avec possibilité d'annuler.
  void _replaceCode(String name, String code, String message) {
    final oldName = _name;
    final oldCode = _codeController.text;
    void apply(String name, String code) => setState(() {
          _name = name;
          _codeController.text = code;
        });
    apply(name, code);
    _message(
      message,
      action: SnackBarAction(
        label: 'Annuler',
        onPressed: () {
          if (mounted) apply(oldName, oldCode);
        },
      ),
    );
  }

  void _copy() {
    Clipboard.setData(ClipboardData(text: _codeController.text));
    _message('Code copié !');
  }

  Future<void> _save() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initialName: _name),
    );
    if (name == null || !mounted) return;
    final programs = StorageService.getPrograms();
    if (programs.containsKey(name) && name != _name) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Remplacer le programme ?'),
          content: Text('« $name » existe déjà.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Remplacer'),
            ),
          ],
        ),
      );
      if (replace != true) return;
    }
    programs[name] = _codeController.text;
    await StorageService.setPrograms(programs);
    if (!mounted) return;
    setState(() => _name = name);
    _message('« $name » sauvegardé');
  }

  Future<void> _export() async {
    final safeName = _name.replaceAll(RegExp(r'[^\wÀ-ÿ-]+'), '_');
    try {
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              utf8.encode(_codeController.text),
              mimeType: 'text/plain',
            ),
          ],
          fileNameOverrides: ['$safeName.bas'],
        ),
      );
    } catch (_) {
      if (mounted) _message('L\'export a échoué');
    }
  }

  void _openPrograms() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          final programs = StorageService.getPrograms();
          if (programs.isEmpty) {
            return const SizedBox(
              height: 160,
              child: Center(child: Text('Aucun programme sauvegardé')),
            );
          }
          return ListView(
            shrinkWrap: true,
            children: [
              for (final entry in programs.entries)
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(entry.key),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _replaceCode(
                        entry.key, entry.value, '« ${entry.key} » ouvert');
                  },
                  trailing: IconButton(
                    tooltip: 'Supprimer',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      programs.remove(entry.key);
                      await StorageService.setPrograms(programs);
                      if (sheetContext.mounted) setSheetState(() {});
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRetro = context.watch<ThemeProvider>().isRetro;
    final cs = Theme.of(context).colorScheme;
    final foreground = isRetro ? const Color(0xFF33FF33) : cs.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: Text('Playground', style: TextStyle(color: foreground)),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(color: foreground),
        actionsIconTheme: IconThemeData(color: foreground),
        actions: [
          IconButton(
            tooltip: 'Mes programmes',
            icon: const Icon(Icons.folder_open),
            onPressed: _openPrograms,
          ),
          PopupMenuButton<String>(
            tooltip: 'Modèles',
            icon: const Icon(Icons.file_copy),
            onSelected: (name) =>
                _replaceCode(name, _templates[name]!, 'Modèle « $name » chargé'),
            itemBuilder: (_) => [
              for (final name in _templates.keys)
                PopupMenuItem(value: name, child: Text(name)),
            ],
          ),
          IconButton(
            tooltip: 'Tout effacer',
            icon: const Icon(Icons.delete),
            onPressed: () =>
                _replaceCode('Nouveau programme', '', 'Code effacé'),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: isRetro
                ? const Color(0xFF111111)
                : cs.surfaceContainerHighest,
            child: Text(_name, style: TextStyle(color: foreground)),
          ),
          Expanded(child: _buildEditor(isRetro)),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: isRetro
                ? const Color(0xFFFFB000).withValues(alpha: 0.1)
                : Colors.orange.shade50,
            child: Text(
              'Pour exécuter ce code, exportez-le puis utilisez FreeBASIC : '
              'fbc -lang qb programme.bas',
              style: TextStyle(
                fontSize: 12,
                color:
                    isRetro ? const Color(0xFFFFB000) : Colors.orange.shade900,
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: OverflowBar(
                alignment: MainAxisAlignment.spaceEvenly,
                overflowAlignment: OverflowBarAlignment.center,
                children: [
                  TextButton.icon(
                    onPressed: _copy,
                    icon: const Icon(Icons.copy, size: 18),
                    label: const Text('Copier'),
                  ),
                  TextButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save, size: 18),
                    label: const Text('Sauvegarder'),
                  ),
                  TextButton.icon(
                    onPressed: _export,
                    icon: const Icon(Icons.ios_share, size: 18),
                    label: const Text('Exporter'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditor(bool isRetro) {
    // Même style et même hauteur de ligne pour le code et les numéros.
    const base = TextStyle(fontFamily: 'monospace', fontSize: 14, height: 1.5);
    const strut = StrutStyle(
      fontFamily: 'monospace',
      fontSize: 14,
      height: 1.5,
      forceStrutHeight: true,
    );
    final codeColor =
        isRetro ? const Color(0xFF33FF33) : const Color(0xFFD4D4D4);

    return Container(
      color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 44,
                child: ValueListenableBuilder(
                  valueListenable: _codeController,
                  builder: (_, value, __) => Text(
                    List.generate(
                      '\n'.allMatches(value.text).length + 1,
                      (i) => '${i + 1}',
                    ).join('\n'),
                    textAlign: TextAlign.right,
                    strutStyle: strut,
                    style: base.copyWith(
                      color: codeColor.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: constraints.maxWidth - 68,
                    ),
                    child: IntrinsicWidth(
                      child: TextField(
                        controller: _codeController,
                        maxLines: null,
                        keyboardType: TextInputType.multiline,
                        autocorrect: false,
                        enableSuggestions: false,
                        smartQuotesType: SmartQuotesType.disabled,
                        smartDashesType: SmartDashesType.disabled,
                        strutStyle: strut,
                        style: base.copyWith(color: codeColor),
                        cursorColor: codeColor,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Écrivez votre code BASIC ici...',
                          hintStyle: base.copyWith(
                            color: codeColor.withValues(alpha: 0.5),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NameDialog extends StatefulWidget {
  final String initialName;

  const _NameDialog({required this.initialName});

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _controller = TextEditingController(text: widget.initialName);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _controller.text.trim();
    if (name.isNotEmpty) Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Sauvegarder le programme'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Nom du programme'),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Sauvegarder')),
      ],
    );
  }
}
