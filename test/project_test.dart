import 'package:flutter_test/flutter_test.dart';
import 'package:gameforge/core/l10n/strings.dart';
import 'package:gameforge/core/models/project.dart';

void main() {
  test('new scene data is valid and empty', () {
    final p = Project(
      name: 'Test',
      data: Project.newSceneData(width: 1280, height: 720),
      createdAt: 1,
      updatedAt: 1,
    );
    expect(p.width, 1280);
    expect(p.height, 720);
    expect(p.isLandscape, true);
    expect((p.scene['objects'] as List).isEmpty, true);
  });

  test('portrait scene is detected', () {
    final p = Project(
      name: 'P',
      data: Project.newSceneData(width: 720, height: 1280),
      createdAt: 1,
      updatedAt: 1,
    );
    expect(p.isLandscape, false);
  });

  test('map round trip keeps all fields', () {
    final p = Project(
      id: 7,
      name: 'RT',
      data: Project.newSceneData(width: 1280, height: 720),
      createdAt: 10,
      updatedAt: 20,
    );
    final back = Project.fromMap(p.toMap());
    expect(back.id, 7);
    expect(back.name, 'RT');
    expect(back.data, p.data);
    expect(back.createdAt, 10);
    expect(back.updatedAt, 20);
  });

  test('strings exist in both languages', () {
    for (final lang in ['ar', 'en']) {
      final s = S(lang);
      expect(s.newProject.isNotEmpty, true);
      expect(s.comingIn(3).contains('3'), true);
      expect(s.deleteBody('X').contains('X'), true);
    }
  });
}
