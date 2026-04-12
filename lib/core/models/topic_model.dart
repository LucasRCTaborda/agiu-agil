/// Modelo de tópico (para dividir tarefas)
class Topic {
  final String id;
  final String projectId;
  final String name;
  final String color; // hex color
  final int taskCount;
  final int completedCount;
  final DateTime createdAt;

  Topic({
    required this.id,
    required this.projectId,
    required this.name,
    required this.color,
    required this.taskCount,
    required this.completedCount,
    required this.createdAt,
  });

  double get progress => taskCount == 0 ? 0 : (completedCount / taskCount) * 100;

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      id: json['id'] as String,
      projectId: json['projectId'] as String,
      name: json['name'] as String,
      color: json['color'] as String,
      taskCount: json['taskCount'] as int? ?? 0,
      completedCount: json['completedCount'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'projectId': projectId,
    'name': name,
    'color': color,
    'taskCount': taskCount,
    'completedCount': completedCount,
    'createdAt': createdAt.toIso8601String(),
  };
}
