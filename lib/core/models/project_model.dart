import 'user_model.dart';

/// Modelo de projeto
class Project {
  final String id;
  final String name;
  final String description;
  final String discipline;
  final DateTime startDate;
  final DateTime deadline;
  final User projectManager;
  final List<User> members;
  final ProjectStatus status;
  final int progress; // 0-100
  final DateTime createdAt;
  final bool needsManager;
  final String? version;
  final String? storageInfo;
  final DateTime? lastModified;

  Project({
    required this.id,
    required this.name,
    required this.description,
    required this.discipline,
    required this.startDate,
    required this.deadline,
    required this.projectManager,
    required this.members,
    required this.status,
    required this.progress,
    required this.createdAt,
    this.needsManager = false,
    this.version,
    this.storageInfo,
    this.lastModified,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      discipline: json['discipline'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      deadline: DateTime.parse(json['deadline'] as String),
      projectManager: User.fromJson(json['projectManager'] as Map<String, dynamic>),
      members: (json['members'] as List<dynamic>)
          .map((m) => User.fromJson(m as Map<String, dynamic>))
          .toList(),
      status: ProjectStatus.values.byName(json['status'] as String? ?? 'inProgress'),
      progress: json['progress'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      needsManager: json['needsManager'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'discipline': discipline,
    'startDate': startDate.toIso8601String(),
    'deadline': deadline.toIso8601String(),
    'projectManager': projectManager.toJson(),
    'members': members.map((m) => m.toJson()).toList(),
    'status': status.name,
    'progress': progress,
    'createdAt': createdAt.toIso8601String(),
    'needsManager': needsManager,
  };
}

enum ProjectStatus { planning, inProgress, onHold, completed, archived }
