import 'package:equatable/equatable.dart';

/// Chat Message Model for live match chat
class ChatMessage extends Equatable {
  final String id;
  final String userId;
  final String username;
  final String avatarUrl;
  final String message;
  final DateTime timestamp;
  final int likes;
  final int laughs;
  final int fires;

  const ChatMessage({
    required this.id,
    required this.userId,
    required this.username,
    required this.avatarUrl,
    required this.message,
    required this.timestamp,
    this.likes = 0,
    this.laughs = 0,
    this.fires = 0,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      avatarUrl: json['avatarUrl'] as String,
      message: json['message'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      likes: json['likes'] as int? ?? 0,
      laughs: json['laughs'] as int? ?? 0,
      fires: json['fires'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'username': username,
      'avatarUrl': avatarUrl,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      'likes': likes,
      'laughs': laughs,
      'fires': fires,
    };
  }

  String get timeAgo {
    final difference = DateTime.now().difference(timestamp);
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inDays}d';
    }
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        username,
        avatarUrl,
        message,
        timestamp,
        likes,
        laughs,
        fires,
      ];
}

