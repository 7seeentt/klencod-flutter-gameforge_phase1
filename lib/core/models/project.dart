import 'dart:convert';

/// A GAMEFORGE project. [data] is the JSON document that describes the game
/// (scene size, background, objects...). The editor (phase 2) and the runtime
/// engine (phase 3) both read and write this same document.
class Project {
  static const int schemaVersion = 1;
  static const int maxNameLength = 40;

  final int? id;
  final String name;
  final String data;
  final int createdAt;
  final int updatedAt;

  const Project({
    this.id,
    required this.name,
    required this.data,
    required this.createdAt,
    required this.updatedAt,
  });

  static String newSceneData({required int width, required int height}) {
    return jsonEncode({
      'schemaVersion': schemaVersion,
      'scene': {
        'width': width,
        'height': height,
        'background': '#1A1A2E',
        'objects': <dynamic>[],
      },
    });
  }

  Map<String, dynamic> get scene {
    final decoded = jsonDecode(data) as Map<String, dynamic>;
    return decoded['scene'] as Map<String, dynamic>;
  }

  int get width => (scene['width'] as num).toInt();
  int get height => (scene['height'] as num).toInt();
  bool get isLandscape => width >= height;

  Project copyWith({String? name, String? data, int? updatedAt}) {
    return Project(
      id: id,
      name: name ?? this.name,
      data: data ?? this.data,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'name': name,
        'data': data,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };

  factory Project.fromMap(Map<String, Object?> map) {
    return Project(
      id: map['id'] as int?,
      name: map['name'] as String,
      data: map['data'] as String,
      createdAt: map['created_at'] as int,
      updatedAt: map['updated_at'] as int,
    );
  }
}
