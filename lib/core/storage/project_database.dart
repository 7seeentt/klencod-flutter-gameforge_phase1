import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/project.dart';

/// Local SQLite storage. Every write runs inside sqflite's own transaction,
/// so a crash in the middle of a save cannot corrupt existing projects.
class ProjectDatabase {
  ProjectDatabase._();
  static final ProjectDatabase instance = ProjectDatabase._();

  Database? _db;

  Future<Database> get _database async {
    return _db ??= await _open();
  }

  Future<Database> _open() async {
    final path = p.join(await getDatabasesPath(), 'gameforge.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE projects (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            data TEXT NOT NULL,
            created_at INTEGER NOT NULL,
            updated_at INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<Project>> list() async {
    final db = await _database;
    final rows = await db.query('projects', orderBy: 'updated_at DESC');
    return rows.map(Project.fromMap).toList();
  }

  Future<int> count() async {
    final db = await _database;
    final rows = await db.rawQuery('SELECT COUNT(*) AS c FROM projects');
    return (rows.first['c'] as int?) ?? 0;
  }

  Future<Project> insert(Project project) async {
    final db = await _database;
    final id = await db.insert('projects', project.toMap()..remove('id'));
    return Project(
      id: id,
      name: project.name,
      data: project.data,
      createdAt: project.createdAt,
      updatedAt: project.updatedAt,
    );
  }

  Future<void> rename(int id, String name) async {
    final db = await _database;
    await db.update(
      'projects',
      {'name': name, 'updated_at': DateTime.now().millisecondsSinceEpoch},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Used by the editor (phase 2) for autosave.
  Future<void> saveData(int id, String data) async {
    final db = await _database;
    await db.update(
      'projects',
      {'data': data, 'updated_at': DateTime.now().millisecondsSinceEpoch},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete('projects', where: 'id = ?', whereArgs: [id]);
  }
}
