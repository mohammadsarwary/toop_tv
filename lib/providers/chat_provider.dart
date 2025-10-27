import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/chat_message.dart';
import '../utils/mock_data.dart';

/// State Notifier for Chat Messages
class ChatMessagesNotifier extends StateNotifier<List<ChatMessage>> {
  ChatMessagesNotifier() : super(MockData.chatMessages);

  void addMessage(ChatMessage message) {
    state = [...state, message];
  }

  void reactToMessage(String messageId, String reactionType) {
    state = state.map((msg) {
      if (msg.id == messageId) {
        switch (reactionType) {
          case 'like':
            return ChatMessage(
              id: msg.id,
              userId: msg.userId,
              username: msg.username,
              avatarUrl: msg.avatarUrl,
              message: msg.message,
              timestamp: msg.timestamp,
              likes: msg.likes + 1,
              laughs: msg.laughs,
              fires: msg.fires,
            );
          case 'laugh':
            return ChatMessage(
              id: msg.id,
              userId: msg.userId,
              username: msg.username,
              avatarUrl: msg.avatarUrl,
              message: msg.message,
              timestamp: msg.timestamp,
              likes: msg.likes,
              laughs: msg.laughs + 1,
              fires: msg.fires,
            );
          case 'fire':
            return ChatMessage(
              id: msg.id,
              userId: msg.userId,
              username: msg.username,
              avatarUrl: msg.avatarUrl,
              message: msg.message,
              timestamp: msg.timestamp,
              likes: msg.likes,
              laughs: msg.laughs,
              fires: msg.fires + 1,
            );
          default:
            return msg;
        }
      }
      return msg;
    }).toList();
  }
}

/// Provider for Chat Messages
final chatMessagesProvider = StateNotifierProvider<ChatMessagesNotifier, List<ChatMessage>>((ref) {
  return ChatMessagesNotifier();
});

