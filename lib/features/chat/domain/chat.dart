import 'message.dart';

class Chat {
  final String id;
  final String name;
  final String avatarUrl;
  final Message lastMessage;
  final int unreadCount;

  Chat({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.lastMessage,
    this.unreadCount = 0,
  });
}
