import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Paramètres',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Apparence',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 12),

          // Theme selector
          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Thème',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ThemeOption(
                    label: 'Clair',
                    icon: Icons.light_mode,
                    color: cs.primary,
                    isSelected:
                        !isRetro && themeProvider.themeMode == ThemeMode.light,
                    onTap: () => themeProvider.setThemeMode(ThemeMode.light),
                    isRetro: false,
                  ),
                  const SizedBox(height: 8),
                  _ThemeOption(
                    label: 'Sombre',
                    icon: Icons.dark_mode,
                    color: cs.primary,
                    isSelected:
                        !isRetro && themeProvider.themeMode == ThemeMode.dark,
                    onTap: () => themeProvider.setThemeMode(ThemeMode.dark),
                    isRetro: false,
                  ),
                  const SizedBox(height: 8),
                  _ThemeOption(
                    label: 'Système',
                    icon: Icons.brightness_auto,
                    color: cs.primary,
                    isSelected:
                        !isRetro && themeProvider.themeMode == ThemeMode.system,
                    onTap: () => themeProvider.setThemeMode(ThemeMode.system),
                    isRetro: false,
                  ),
                  const SizedBox(height: 8),
                  _ThemeOption(
                    label: 'Mode rétro CRT',
                    icon: Icons.monitor,
                    color: const Color(0xFF33FF33),
                    isSelected: isRetro,
                    onTap: () => themeProvider.setRetro(true),
                    isRetro: true,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Danger zone
          Text(
            'Zone de danger',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFFFF6584) : cs.error,
            ),
          ),
          const SizedBox(height: 12),

          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: ListTile(
              leading: Icon(
                Icons.restore,
                color: isRetro ? const Color(0xFFFF6584) : cs.error,
              ),
              title: Text(
                'Réinitialiser la progression',
                style: TextStyle(
                  color: isRetro ? const Color(0xFFFF6584) : cs.error,
                ),
              ),
              subtitle: Text(
                'Cette action est irréversible',
                style: TextStyle(
                  fontSize: 12,
                  color: isRetro
                      ? const Color(0xFFFF6584).withValues(alpha: 0.6)
                      : cs.error.withValues(alpha: 0.6),
                ),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: isRetro ? const Color(0xFF111111) : null,
                    title: Text(
                      'Réinitialiser la progression?',
                      style: TextStyle(
                        color: isRetro ? const Color(0xFFFF6584) : null,
                      ),
                    ),
                    content: const Text(
                      'Toute votre progression sera supprimée. Cette action est irréversible.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Annuler'),
                      ),
                      FilledButton(
                        onPressed: () {
                          progress.resetProgress();
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Progression réinitialisée'),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor:
                              isRetro ? const Color(0xFFFF6584) : cs.error,
                        ),
                        child: const Text('Réinitialiser'),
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

class _ThemeOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isRetro;

  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
    required this.isRetro,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.15)
              : (isRetro ? const Color(0xFF0A0A0A) : Colors.transparent),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isRetro ? const Color(0xFF33FF33) : null,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(Icons.check_circle, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}
