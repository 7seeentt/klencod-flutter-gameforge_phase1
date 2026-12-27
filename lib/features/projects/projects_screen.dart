import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/models/project.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import 'name_dialog.dart';
import 'new_project_sheet.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final s = state.s;
    return Scaffold(
      appBar: AppBar(title: Text(s.myProjects)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => openNewProject(context),
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: Text(s.newProject),
      ),
      body: state.projects.isEmpty
          ? _EmptyState(title: s.noProjects, hint: s.noProjectsHint)
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              itemCount: state.projects.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) => _ProjectTile(project: state.projects[i]),
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String hint;
  const _EmptyState({required this.title, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.folder_open_rounded, size: 64, color: AppColors.muted),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(hint,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}

String _formatDate(int millis) {
  final d = DateTime.fromMillisecondsSinceEpoch(millis);
  String two(int n) => n.toString().padLeft(2, '0');
  return '${d.year}-${two(d.month)}-${two(d.day)} ${two(d.hour)}:${two(d.minute)}';
}

class _ProjectTile extends StatelessWidget {
  final Project project;
  const _ProjectTile({required this.project});

  Future<void> _onAction(BuildContext context, String action) async {
    final state = context.read<AppState>();
    final s = state.s;
    final messenger = ScaffoldMessenger.of(context);
    String? error;
    String? success;

    switch (action) {
      case 'rename':
        final name = await showNameDialog(
          context,
          title: s.rename,
          initial: project.name,
        );
        if (name == null) return;
        error = await state.renameProject(project, name);
        success = s.projectRenamed;
        break;
      case 'duplicate':
        error = await state.duplicateProject(project);
        success = s.projectDuplicated;
        break;
      case 'delete':
        if (!context.mounted) return;
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(s.deleteTitle),
            content: Text(s.deleteBody(project.name)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(s.cancel)),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(s.delete, style: const TextStyle(color: AppColors.danger)),
              ),
            ],
          ),
        );
        if (ok != true) return;
        error = await state.deleteProject(project);
        success = s.projectDeleted;
        break;
    }
    messenger.showSnackBar(SnackBar(content: Text(error ?? success ?? '')));
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>().s;
    final title = project.name.isEmpty ? s.untitled : project.name;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(s.editorSoon))),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: AppColors.brand,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  project.isLandscape
                      ? Icons.stay_current_landscape_rounded
                      : Icons.stay_current_portrait_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(
                      '${project.width}×${project.height} · ${s.updated}: ${_formatDate(project.updatedAt)}',
                      style: const TextStyle(color: AppColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                color: AppColors.surfaceHigh,
                onSelected: (a) => _onAction(context, a),
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'rename', child: Text(s.rename)),
                  PopupMenuItem(value: 'duplicate', child: Text(s.duplicate)),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text(s.delete, style: const TextStyle(color: AppColors.danger)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
