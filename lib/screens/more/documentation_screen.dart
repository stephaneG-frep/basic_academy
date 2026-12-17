import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../data/documentation/documentation_data.dart';

class DocumentationScreen extends StatefulWidget {
  /// Recherche affichée à l'ouverture (depuis la recherche globale).
  final String initialQuery;

  const DocumentationScreen({super.key, this.initialQuery = ''});

  @override
  State<DocumentationScreen> createState() => _DocumentationScreenState();
}

class _DocumentationScreenState extends State<DocumentationScreen> {
  late String _searchQuery = widget.initialQuery;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final favorites = Provider.of<FavoritesProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final allCommands = DocumentationData.commands;
    final filtered = _searchQuery.isEmpty
        ? allCommands
        : allCommands
            .where((c) =>
                c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                c.definition
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Documentation',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextFormField(
              initialValue: widget.initialQuery,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Rechercher une commande...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: isRetro ? const Color(0xFF111111) : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              style: TextStyle(
                color: isRetro ? const Color(0xFF33FF33) : null,
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      'Aucune commande trouvée',
                      style: TextStyle(
                        color: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.5)
                            : cs.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final cmd = filtered[index];
                      final isFav = favorites.isDocFavorited(cmd.name);
                      return Card(
                        color: isRetro ? const Color(0xFF111111) : null,
                        child: ExpansionTile(
                          leading: Icon(
                            Icons.code,
                            color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                          ),
                          title: Text(
                            cmd.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'monospace',
                              color: isRetro ? const Color(0xFF33FF33) : null,
                            ),
                          ),
                          subtitle: Text(
                            cmd.definition,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: isRetro
                                  ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                                  : null,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  isFav ? Icons.favorite : Icons.favorite_border,
                                  size: 20,
                                  color: isFav
                                      ? (isRetro ? const Color(0xFFFFB000) : cs.error)
                                      : (isRetro ? const Color(0xFF33FF33) : cs.onSurface),
                                ),
                                onPressed: () =>
                                    favorites.toggleDocFavorite(cmd.name),
                              ),
                              Icon(
                                Icons.expand_more,
                                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                              ),
                            ],
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _DocSection(
                                    title: 'Syntaxe',
                                    content: cmd.syntax,
                                    isRetro: isRetro,
                                  ),
                                  const SizedBox(height: 12),
                                  _DocSection(
                                    title: 'Exemple',
                                    content: cmd.example,
                                    isRetro: isRetro,
                                    isCode: true,
                                  ),
                                  if (cmd.result.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    _DocSection(
                                      title: 'Résultat',
                                      content: cmd.result,
                                      isRetro: isRetro,
                                      isCode: true,
                                    ),
                                  ],
                                  if (cmd.commonErrors.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    Card(
                                      color: isRetro
                                          ? const Color(0xFFFF6584).withValues(alpha: 0.1)
                                          : Colors.red.shade50,
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Erreurs courantes',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: isRetro
                                                    ? const Color(0xFFFF6584)
                                                    : Colors.red.shade800,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              cmd.commonErrors,
                                              style: TextStyle(
                                                color: isRetro
                                                    ? const Color(0xFFFF6584)
                                                    : Colors.red.shade700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                  if (cmd.compatibility.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    Card(
                                      color: isRetro
                                          ? const Color(0xFF33FF33)
                                              .withValues(alpha: 0.05)
                                          : Colors.blue.shade50,
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.info_outline,
                                              size: 16,
                                              color: isRetro
                                                  ? const Color(0xFF33FF33)
                                                  : Colors.blue,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                cmd.compatibility,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: isRetro
                                                      ? const Color(0xFF33FF33)
                                                      : Colors.blue.shade800,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _DocSection extends StatelessWidget {
  final String title;
  final String content;
  final bool isRetro;
  final bool isCode;

  const _DocSection({
    required this.title,
    required this.content,
    required this.isRetro,
    this.isCode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isRetro ? const Color(0xFF33FF33) : null,
          ),
        ),
        const SizedBox(height: 4),
        if (isCode)
          Card(
            color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(12),
              child: Text(
                content,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  color: isRetro
                      ? const Color(0xFF33FF33)
                      : const Color(0xFFD4D4D4),
                ),
              ),
            ),
          )
        else
          Text(
            content,
            style: TextStyle(
              color: isRetro ? const Color(0xFF33FF33) : null,
            ),
          ),
      ],
    );
  }
}
