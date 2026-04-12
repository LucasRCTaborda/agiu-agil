import 'user_model.dart';

/// Modelo de mensagem de chat
class ChatMessage {
  final String id;
  final String chatId;
  final User sender;
  final String content;
  final DateTime timestamp;
  final List<String> attachments;
  final bool isRead;

  ChatMessage({
    required this.id,
    required this.chatId,
    required this.sender,
    required this.content,
    required this.timestamp,
    this.attachments = const [],
    this.isRead = false,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] as String,
      chatId: json['chatId'] as String,
      sender: User.fromJson(json['sender'] as Map<String, dynamic>),
      content: json['content'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      attachments: List<String>.from(json['attachments'] as List<dynamic>? ?? []),
      isRead: json['isRead'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'chatId': chatId,
    'sender': sender.toJson(),
    'content': content,
    'timestamp': timestamp.toIso8601String(),
    'attachments': attachments,
    'isRead': isRead,
  };
}

/// Chat de grupo (projeto)
class GroupChat {
  final String id;
  final String projectId;
  final List<ChatMessage> messages;
  final DateTime createdAt;

  GroupChat({
    required this.id,
    required this.projectId,
    required this.messages,
    required this.createdAt,
  });
}

/// Chat privado (1:1)
class PrivateChat {
  final String id;
  final User user1;
  final User user2;
  final List<ChatMessage> messages;
  final DateTime createdAt;

  PrivateChat({
    required this.id,
    required this.user1,
    required this.user2,
    required this.messages,
    required this.createdAt,
  });
}
