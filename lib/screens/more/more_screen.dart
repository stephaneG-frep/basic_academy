import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import 'glossary_screen.dart';
import 'documentation_screen.dart';
import 'installation_screen.dart';
import 'favorites_screen.dart';
import 'notes_screen.dart';
import 'progression_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';
import 'user_guide_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final items = [
      _MoreItem(
        icon: Icons.menu_book,
        title: 'Documentation',
        description: 'Référence des commandes BASIC',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DocumentationScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.library_books,
        title: 'Glossaire',
        description: 'Termes et définitions',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const GlossaryScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.download,
        title: 'Installation',
        description: 'Installer FreeBASIC',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const InstallationScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.favorite,
        title: 'Favoris',
        description: 'Vos éléments favoris',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FavoritesScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.note,
        title: 'Notes',
        description: 'Vos notes personnelles',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NotesScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.bar_chart,
        title: 'Progression',
        description: 'Statistiques détaillées',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProgressionScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.settings,
        title: 'Paramètres',
        description: 'Personnalisez l\'application',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingsScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.info,
        title: 'À propos',
        description: 'Informations sur l\'app',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AboutScreen()),
        ),
      ),
      _MoreItem(
        icon: Icons.help_outline,
        title: 'Mode d\'emploi',
        description: 'Comment utiliser l\'application',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const UserGuideScreen()),
        ),
      ),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Plus',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    color: isRetro ? const Color(0xFF111111) : null,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                            : cs.primaryContainer,
                        child: Icon(
                          item.icon,
                          color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                        ),
                      ),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isRetro ? const Color(0xFF33FF33) : null,
                        ),
                      ),
                      subtitle: Text(
                        item.description,
                        style: TextStyle(
                          color: isRetro
                              ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                              : null,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                      ),
                      onTap: item.onTap,
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _MoreItem {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _MoreItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });
}
