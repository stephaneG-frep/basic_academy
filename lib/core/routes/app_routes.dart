import 'package:flutter/material.dart';

import '../../screens/more/documentation_screen.dart';
import '../../screens/playground/playground_screen.dart';
import '../../screens/search/search_screen.dart';

/// Routes nommées accessibles depuis plusieurs écrans.
///
/// Les onglets (Cours, Pratique, Projets...) ne sont pas des routes : on y
/// accède avec `MainShell.openTab`. Les écrans qui ont besoin d'arguments sont
/// ouverts avec un `MaterialPageRoute`.
class AppRoutes {
  static const String playground = '/playground';
  static const String search = '/search';
  static const String documentation = '/documentation';

  static Map<String, WidgetBuilder> get routes => {
        playground: (_) => const PlaygroundScreen(),
        search: (_) => const SearchScreen(),
        documentation: (_) => const DocumentationScreen(),
      };
}
