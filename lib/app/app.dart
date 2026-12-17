import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/routes/app_routes.dart';
import '../core/theme/app_theme.dart';
import '../providers/theme_provider.dart';
import '../screens/main_shell.dart';

class BasicAcademyApp extends StatelessWidget {
  const BasicAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        final isRetro = themeProvider.isRetro;
        return MaterialApp(
          title: 'BASIC Academy',
          debugShowCheckedModeBanner: false,
          theme: isRetro ? AppTheme.retroTheme : AppTheme.lightTheme,
          darkTheme: isRetro ? AppTheme.retroTheme : AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          routes: AppRoutes.routes,
          home: const MainShell(),
        );
      },
    );
  }
}
