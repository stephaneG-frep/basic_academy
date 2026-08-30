import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../data/installation_data.dart';

class InstallationScreen extends StatefulWidget {
  const InstallationScreen({super.key});

  @override
  State<InstallationScreen> createState() => _InstallationScreenState();
}

class _InstallationScreenState extends State<InstallationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final guides = InstallationData.guides;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Installation',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: isRetro ? const Color(0xFF33FF33) : cs.primary,
          unselectedLabelColor: isRetro
              ? const Color(0xFF33FF33).withValues(alpha: 0.5)
              : cs.onSurface.withValues(alpha: 0.5),
          indicatorColor: isRetro ? const Color(0xFF33FF33) : cs.primary,
          tabs: const [
            Tab(icon: Icon(Icons.desktop_windows), text: 'Windows'),
            Tab(icon: Icon(Icons.terminal), text: 'Linux'),
            Tab(icon: Icon(Icons.apple), text: 'macOS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _GuidePage(guide: guides.windows, isRetro: isRetro),
          _GuidePage(guide: guides.linux, isRetro: isRetro),
          _GuidePage(guide: guides.macos, isRetro: isRetro),
        ],
      ),
    );
  }
}

class _GuidePage extends StatelessWidget {
  final dynamic guide;
  final bool isRetro;

  const _GuidePage({required this.guide, required this.isRetro});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            guide.title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            guide.description,
            style: TextStyle(
              color: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.7)
                  : cs.onSurface.withValues(alpha: 0.7),
            ),
          ),

          const SizedBox(height: 20),

          // Steps
          ...guide.steps.asMap().entries.map((entry) {
            final i = entry.key;
            final step = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                            : cs.primaryContainer,
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isRetro
                                ? const Color(0xFF33FF33)
                                : cs.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          step.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isRetro ? const Color(0xFF33FF33) : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 38),
                    child: Text(
                      step.description,
                      style: TextStyle(
                        color: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.8)
                            : null,
                      ),
                    ),
                  ),
                  if (step.code.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 38, top: 8),
                      child: Card(
                        color: isRetro
                            ? const Color(0xFF0A0A0A)
                            : const Color(0xFF1E1E1E),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  Icon(Icons.terminal,
                                      size: 16, color: Colors.grey[500]),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.copy,
                                        size: 16, color: Colors.grey),
                                    onPressed: () {
                                      Clipboard.setData(
                                          ClipboardData(text: step.code));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content:
                                                Text('Commande copiée!')),
                                      );
                                    },
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(height: 1, color: Colors.grey),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                step.code,
                                style: TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 13,
                                  color: isRetro
                                      ? const Color(0xFF33FF33)
                                      : const Color(0xFFD4D4D4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
