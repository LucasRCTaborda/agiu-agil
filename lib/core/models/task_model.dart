import 'user_model.dart';

/// Modelo de tarefa
class Task {
  final String id;
  final String projectId;
  final String title;
  final String description;
  final String? topicId;
  final User? assignee;
  TaskStatus status;
  final TaskPriority priority;
  final DateTime deadline;
  final DateTime createdAt;
  final User createdBy;
  final List<String> attachments;
  final String? discipline;
  final String? sprintName;
  final int? progress;
  final bool hasVisibility;

  Task({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    this.topicId,
    this.assignee,
    required this.status,
    required this.priority,
    required this.deadline,
    required this.createdAt,
    required this.createdBy,
    this.attachments = const [],
    this.discipline,
    this.sprintName,
    this.progress,
    this.hasVisibility = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      projectId: json['projectId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      topicId: json['topicId'] as String?,
      assignee: json['assignee'] != null
          ? User.fromJson(json['assignee'] as Map<String, dynamic>)
          : null,
      status: TaskStatus.values.byName(json['status'] as String? ?? 'pending'),
      priority: TaskPriority.values.byName(json['priority'] as String? ?? 'medium'),
      deadline: DateTime.parse(json['deadline'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      createdBy: User.fromJson(json['createdBy'] as Map<String, dynamic>),
      attachments: List<String>.from(json['attachments'] as List<dynamic>? ?? []),
      discipline: json['discipline'] as String?,
      hasVisibility: json['hasVisibility'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'projectId': projectId,
    'title': title,
    'description': description,
    'topicId': topicId,
    'assignee': assignee?.toJson(),
    'status': status.name,
    'priority': priority.name,
    'deadline': deadline.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
    'createdBy': createdBy.toJson(),
    'attachments': attachments,
    'discipline': discipline,
    'hasVisibility': hasVisibility,
  };
}

enum TaskStatus { pending, inProgress, completed, blocked }
enum TaskPriority { low, medium, high }
