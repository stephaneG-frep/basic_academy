import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../data/projects/projects_data.dart';
import 'project_detail_screen.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final miniProjects = ProjectsData.miniProjects;
    final grandProjects = ProjectsData.grandProjects;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Projets',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
          ),
          TabBar(
            controller: _tabController,
            labelColor: isRetro ? const Color(0xFF33FF33) : cs.primary,
            unselectedLabelColor: isRetro
                ? const Color(0xFF33FF33).withValues(alpha: 0.5)
                : cs.onSurface.withValues(alpha: 0.5),
            indicatorColor: isRetro ? const Color(0xFF33FF33) : cs.primary,
            tabs: [
              Tab(text: 'Mini-projets (${miniProjects.length})'),
              Tab(text: 'Grands Projets (${grandProjects.length})'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _ProjectList(
                  projects: miniProjects,
                  isRetro: isRetro,
                  progress: progress,
                ),
                _ProjectList(
                  projects: grandProjects,
                  isRetro: isRetro,
                  progress: progress,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectList extends StatelessWidget {
  final List<dynamic> projects;
  final bool isRetro;
  final ProgressProvider progress;

  const _ProjectList({
    required this.projects,
    required this.isRetro,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        final isCompleted = progress.isProjectCompleted(project.id);

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: isCompleted
                    ? (isRetro ? const Color(0xFF33FF33) : cs.primary)
                    : (isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                        : cs.surfaceContainerHighest),
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white)
                    : Icon(
                        Icons.construction,
                        color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                      ),
              ),
              title: Text(
                project.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isRetro ? const Color(0xFF33FF33) : null,
                ),
              ),
              subtitle: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: isRetro
                          ? const Color(0xFFFFB000).withValues(alpha: 0.15)
                          : Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      project.difficulty,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                      ),
                    ),
                  ),
                ],
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProjectDetailScreen(projectId: project.id),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
