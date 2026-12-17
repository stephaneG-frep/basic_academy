import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';

/// Bloc de code BASIC défilable horizontalement, avec bouton de copie.
class CodeBlock extends StatelessWidget {
  final String code;
  final String label;

  const CodeBlock({super.key, required this.code, this.label = 'BASIC'});

  @override
  Widget build(BuildContext context) {
    final isRetro = context.watch<ThemeProvider>().isRetro;
    return Card(
      margin: EdgeInsets.zero,
      color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              children: [
                Icon(Icons.code, size: 16, color: Colors.grey[500]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                ),
                IconButton(
                  tooltip: 'Copier le code',
                  icon: const Icon(Icons.copy, size: 16, color: Colors.grey),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: code));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Code copié !')),
                    );
                  },
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.grey),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(16),
            child: Text(
              code,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 14,
                color:
                    isRetro ? const Color(0xFF33FF33) : const Color(0xFFD4D4D4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
