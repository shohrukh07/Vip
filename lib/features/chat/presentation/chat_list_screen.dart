import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/chat.dart';
import '../domain/message.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  // Mock Data
  final List<Chat> _chats = [
    Chat(
      id: '1',
      name: 'Alice Smith',
      avatarUrl: 'https://i.pravatar.cc/150?u=1',
      lastMessage: Message(
        id: 'm1',
        senderId: '2',
        content: 'Hey, are we still on for tonight?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      unreadCount: 2,
    ),
    Chat(
      id: '2',
      name: 'Bob Jones',
      avatarUrl: 'https://i.pravatar.cc/150?u=2',
      lastMessage: Message(
        id: 'm2',
        senderId: '2',
        content: 'Check this out!',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ),
    Chat(
      id: '3',
      name: 'Charlie Day',
      avatarUrl: 'https://i.pravatar.cc/150?u=3',
      lastMessage: Message(
        id: 'm3',
        senderId: 'me',
        content: 'Sounds good.',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _chats.length,
        itemBuilder: (context, index) {
          final chat = _chats[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(chat.avatarUrl),
              backgroundColor: AppColors.surface,
            ),
            title: Text(
              chat.name,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              chat.lastMessage.content,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                color: chat.unreadCount > 0 ? AppColors.primary : AppColors.secondary,
                fontWeight: chat.unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  DateFormat('h:mm a').format(chat.lastMessage.timestamp),
                  style: GoogleFonts.inter(
                    color: AppColors.secondary,
                    fontSize: 12,
                  ),
                ),
                if (chat.unreadCount > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      chat.unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            onTap: () => context.go('/app/chats/${chat.id}'),
          );
        },
      ),
    );
  }
}
