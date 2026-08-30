import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../data/user_guide_data.dart';

class UserGuideScreen extends StatelessWidget {
  const UserGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final sections = UserGuideData.sections;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mode d\'emploi',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sections.length,
        itemBuilder: (context, index) {
          final section = sections[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: ExpansionTile(
                leading: CircleAvatar(
                  backgroundColor: isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                      : cs.primaryContainer,
                  child: Icon(
                    section.icon,
                    color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                  ),
                ),
                title: Text(
                  section.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isRetro ? const Color(0xFF33FF33) : null,
                  ),
                ),
                subtitle: Text(
                  section.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                        : null,
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      section.content,
                      style: TextStyle(
                        height: 1.6,
                        color: isRetro ? const Color(0xFF33FF33) : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
