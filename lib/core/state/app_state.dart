import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/strings.dart';
import '../models/project.dart';
import '../storage/project_database.dart';

/// Free plan limit. Phase 6 replaces [isPro] with a server-verified
/// Google Play Billing entitlement; it is never settable from local data.
const int kFreeProjectLimit = 5;

class AppState extends ChangeNotifier {
  String _lang = 'ar';
  List<Project> _projects = [];
  bool _loading = true;

  S get s => S(_lang);
  String get lang => _lang;
  Locale get locale => Locale(_lang);
  List<Project> get projects => List.unmodifiable(_projects);
  bool get loading => _loading;

  bool get isPro => false;
  bool get canCreateProject => isPro || _projects.length < kFreeProjectLimit;

  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _lang = prefs.getString('lang') ?? 'ar';
    } catch (_) {
      _lang = 'ar';
    }
    await _reload();
    _loading = false;
    notifyListeners();
  }

  Future<String?> _reload() async {
    try {
      _projects = await ProjectDatabase.instance.list();
      return null;
    } catch (_) {
      return s.storageError;
    }
  }

  Future<void> setLanguage(String lang) async {
    if (lang == _lang) return;
    _lang = lang;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('lang', lang);
    } catch (_) {}
  }

  /// All mutating methods return an error message, or null on success.
  Future<String?> createProject({
    required String name,
    required int width,
    required int height,
  }) async {
    if (!canCreateProject) return s.limitReached(kFreeProjectLimit);
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      await ProjectDatabase.instance.insert(Project(
        name: name.trim(),
        data: Project.newSceneData(width: width, height: height),
        createdAt: now,
        updatedAt: now,
      ));
      final err = await _reload();
      notifyListeners();
      return err;
    } catch (_) {
      return s.storageError;
    }
  }

  Future<String?> renameProject(Project project, String name) async {
    try {
      await ProjectDatabase.instance.rename(project.id!, name.trim());
      final err = await _reload();
      notifyListeners();
      return err;
    } catch (_) {
      return s.storageError;
    }
  }

  Future<String?> duplicateProject(Project project) async {
    if (!canCreateProject) return s.limitReached(kFreeProjectLimit);
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      var name = '${project.name} (${s.copySuffix})';
      if (name.length > Project.maxNameLength) {
        name = name.substring(0, Project.maxNameLength);
      }
      await ProjectDatabase.instance.insert(Project(
        name: name,
        data: project.data,
        createdAt: now,
        updatedAt: now,
      ));
      final err = await _reload();
      notifyListeners();
      return err;
    } catch (_) {
      return s.storageError;
    }
  }

  Future<String?> deleteProject(Project project) async {
    try {
      await ProjectDatabase.instance.delete(project.id!);
      final err = await _reload();
      notifyListeners();
      return err;
    } catch (_) {
      return s.storageError;
    }
  }
}
