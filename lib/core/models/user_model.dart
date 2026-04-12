/// Modelo de usuário do Agiu Ágil
class User {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final UserRole role;
  final DateTime createdAt;
  final String? initials;
  final String? jobTitle;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.role,
    required this.createdAt,
    this.initials,
    this.jobTitle,
  });

  String get displayInitials {
    if (initials != null) return initials!;
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  String get firstName => name.split(' ').first;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      photoUrl: json['photoUrl'] as String?,
      role: UserRole.values.byName(json['role'] as String? ?? 'student'),
      createdAt: DateTime.parse(json['createdAt'] as String),
      initials: json['initials'] as String?,
      jobTitle: json['jobTitle'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'photoUrl': photoUrl,
    'role': role.name,
    'createdAt': createdAt.toIso8601String(),
    'initials': initials,
    'jobTitle': jobTitle,
  };
}

enum UserRole { student, projectManager, teacher }
