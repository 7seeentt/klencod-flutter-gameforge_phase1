import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../projects/new_project_sheet.dart';
import '../projects/projects_screen.dart';
import '../settings/settings_screen.dart';

class _Entry {
  final IconData icon;
  final String title;
  final String subtitle;
  final int? phase; // null = available now
  final VoidCallback? onTap;
  const _Entry(this.icon, this.title, this.subtitle, {this.phase, this.onTap});
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final s = state.s;

    final entries = <_Entry>[
      _Entry(Icons.add_circle_rounded, s.newProject, s.newProjectSub,
          onTap: () => openNewProject(context)),
      _Entry(Icons.folder_rounded, s.myProjects, '${state.projects.length} · ${s.myProjectsSub}',
          onTap: () => Navigator.push(context, fadeSlideRoute(const ProjectsScreen()))),
      _Entry(Icons.dashboard_customize_rounded, s.templates, s.templatesSub, phase: 5),
      _Entry(Icons.photo_library_rounded, s.assets, s.assetsSub, phase: 4),
      _Entry(Icons.school_rounded, s.tutorials, s.tutorialsSub, phase: 7),
      _Entry(Icons.settings_rounded, s.settings, s.settingsSub,
          onTap: () => Navigator.push(context, fadeSlideRoute(const SettingsScreen()))),
    ];

    return Scaffold(
      body: SafeArea(
        child: state.loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                children: [
                  ShaderMask(
                    shaderCallback: (r) => AppColors.brand.createShader(r),
                    child: const Text(
                      'GAMEFORGE',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(s.tagline, style: const TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 24),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: entries.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.0,
                    ),
                    itemBuilder: (context, i) => TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 350 + i * 70),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, child) => Opacity(
                        opacity: v,
                        child: Transform.translate(offset: Offset(0, 18 * (1 - v)), child: child),
                      ),
                      child: _EntryCard(entry: entries[i]),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  final _Entry entry;
  const _EntryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>().s;
    final locked = entry.phase != null;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: locked
            ? () => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(s.comingIn(entry.phase!))))
            : entry.onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: locked ? null : AppColors.brand,
                  color: locked ? AppColors.surfaceHigh : null,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(entry.icon, color: locked ? AppColors.muted : Colors.white),
              ),
              const Spacer(),
              Text(entry.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: locked ? AppColors.muted : AppColors.text,
                  )),
              const SizedBox(height: 4),
              Text(
                locked ? '${s.phaseLabel} ${entry.phase}' : entry.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
