import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/models/project.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';

/// Opens the "new project" sheet and creates the project if confirmed.
Future<void> openNewProject(BuildContext context) async {
  final state = context.read<AppState>();
  final messenger = ScaffoldMessenger.of(context);
  if (!state.canCreateProject) {
    messenger.showSnackBar(SnackBar(content: Text(state.s.limitReached(kFreeProjectLimit))));
    return;
  }
  final result = await showModalBottomSheet<_NewProjectResult>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _NewProjectSheet(),
  );
  if (result == null) return;
  final error = await state.createProject(
    name: result.name,
    width: result.width,
    height: result.height,
  );
  messenger.showSnackBar(SnackBar(content: Text(error ?? state.s.projectCreated)));
}

class _NewProjectResult {
  final String name;
  final int width;
  final int height;
  const _NewProjectResult(this.name, this.width, this.height);
}

class _NewProjectSheet extends StatefulWidget {
  const _NewProjectSheet();

  @override
  State<_NewProjectSheet> createState() => _NewProjectSheetState();
}

class _NewProjectSheetState extends State<_NewProjectSheet> {
  final _controller = TextEditingController();
  bool _landscape = true;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final s = context.read<AppState>().s;
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _error = s.nameEmpty);
      return;
    }
    if (name.length > Project.maxNameLength) {
      setState(() => _error = s.nameTooLong);
      return;
    }
    Navigator.pop(
      context,
      _NewProjectResult(name, _landscape ? 1280 : 720, _landscape ? 720 : 1280),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>().s;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.newProject,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(labelText: s.projectName, errorText: _error),
            ),
            const SizedBox(height: 16),
            Text(s.orientation, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: true,
                    icon: const Icon(Icons.stay_current_landscape_rounded),
                    label: Text('${s.landscape} 1280×720'),
                  ),
                  ButtonSegment(
                    value: false,
                    icon: const Icon(Icons.stay_current_portrait_rounded),
                    label: Text('${s.portrait} 720×1280'),
                  ),
                ],
                selected: {_landscape},
                onSelectionChanged: (v) => setState(() => _landscape = v.first),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: _submit, child: Text(s.create)),
          ],
        ),
      ),
    );
  }
}
