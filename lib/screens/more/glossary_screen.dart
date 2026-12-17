import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../data/glossary/glossary_data.dart';

class GlossaryScreen extends StatefulWidget {
  /// Recherche affichée à l'ouverture (depuis la recherche globale).
  final String initialQuery;

  const GlossaryScreen({super.key, this.initialQuery = ''});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  late String _searchQuery = widget.initialQuery;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final allTerms = GlossaryData.terms;
    final filtered = _searchQuery.isEmpty
        ? allTerms
        : allTerms
            .where((t) =>
                t.term.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                t.definition
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()))
            .toList();

    // Group by first letter
    final grouped = <String, List<dynamic>>{};
    for (final term in filtered) {
      final letter = term.term[0].toUpperCase();
      grouped.putIfAbsent(letter, () => []).add(term);
    }
    final sortedKeys = grouped.keys.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Glossaire',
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
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextFormField(
              initialValue: widget.initialQuery,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Rechercher un terme...',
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
                      'Aucun terme trouvé',
                      style: TextStyle(
                        color: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.5)
                            : cs.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: sortedKeys.length,
                    itemBuilder: (context, index) {
                      final letter = sortedKeys[index];
                      final terms = grouped[letter]!;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(
                              letter,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: isRetro
                                    ? const Color(0xFF33FF33)
                                    : cs.primary,
                              ),
                            ),
                          ),
                          ...terms.map((term) => Card(
                                color: isRetro
                                    ? const Color(0xFF111111)
                                    : null,
                                child: ExpansionTile(
                                  title: Text(
                                    term.term,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: isRetro
                                          ? const Color(0xFF33FF33)
                                          : null,
                                    ),
                                  ),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 0, 16, 16),
                                      child: Text(
                                        term.definition,
                                        style: TextStyle(
                                          height: 1.5,
                                          color: isRetro
                                              ? const Color(0xFF33FF33)
                                                  .withValues(alpha: 0.8)
                                              : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
