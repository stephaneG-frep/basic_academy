import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../core/constants/app_constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'À propos',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // App icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                    : cs.primaryContainer,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.code,
                size: 50,
                color: isRetro ? const Color(0xFF33FF33) : cs.primary,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'BASIC Academy',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Version ${AppConstants.appVersion}',
              style: TextStyle(
                fontSize: 14,
                color: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                    : cs.onSurface.withValues(alpha: 0.6),
              ),
            ),

            const SizedBox(height: 32),

            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'BASIC Academy est une application d\'apprentissage du langage '
                  'de programmation BASIC. Conçue pour les débutants, elle propose '
                  'des cours progressifs, des exercices pratiques, des projets '
                  'et un éditeur de code intégré.\n\n'
                  'Apprenez les fondamentaux de la programmation avec un langage '
                  'simple et accessible, tout en découvrant les concepts '
                  'fondamentaux de l\'informatique.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Credits
            Text(
              'Crédits',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _CreditRow(
                      label: 'Développement',
                      value: 'BASIC Academy Team',
                      isRetro: isRetro,
                    ),
                    const Divider(),
                    _CreditRow(
                      label: 'Design',
                      value: 'Material Design 3',
                      isRetro: isRetro,
                    ),
                    const Divider(),
                    _CreditRow(
                      label: 'Framework',
                      value: 'Flutter',
                      isRetro: isRetro,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Fait avec ❤ pour les futurs programmeurs',
              style: TextStyle(
                fontSize: 13,
                color: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.4)
                    : cs.onSurface.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreditRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isRetro;

  const _CreditRow({
    required this.label,
    required this.value,
    required this.isRetro,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isRetro
                ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                : null,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isRetro ? const Color(0xFF33FF33) : null,
          ),
        ),
      ],
    );
  }
}
