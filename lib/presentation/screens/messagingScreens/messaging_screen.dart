import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MessagingScreen extends StatefulWidget {
  const MessagingScreen({super.key});

  @override
  State<MessagingScreen> createState() => _MessagingScreenState();
}

class _MessagingScreenState extends State<MessagingScreen> {
  final List<Conversation> _conversations = [
    // Mock data - replace with real fetch call
    Conversation(
      id: '1',
      contactName: 'Alice Johnson',
      lastMessage: 'See you tomorrow!',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 10)),
      unreadCount: 2,
    ),
    Conversation(
      id: '2',
      contactName: 'Bob Smith',
      lastMessage: 'Got the report.',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
      unreadCount: 0,
    ),
  ];

  // TODO: For real implementation, fetch from MessagingRepository
  /*
  @override
  void initState() {
    super.initState();
    fetchConversations();
  }

  Future<void> fetchConversations() async {
    final convos = await MessagingRepository.getConversations();
    setState(() {
      _conversations = convos;
    });
  }
  */

  void _openConversation(String conversationId) {
    context.go('/message_detail', extra: conversationId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
      ),
      body: ListView.separated(
        itemCount: _conversations.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final convo = _conversations[index];
          return ListTile(
            title: Text(convo.contactName, style: theme.textTheme.titleMedium),
            subtitle: Text(convo.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(_formatTime(convo.lastMessageTime), style: theme.textTheme.bodySmall),
                if (convo.unreadCount > 0)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${convo.unreadCount}',
                      style: theme.textTheme.bodySmall?.copyWith(color: Colors.white),
                    ),
                  ),
              ],
            ),
            onTap: () => _openConversation(convo.id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to Contacts to start new chat
          context.go('/contacts');
        },
        child: const Icon(Icons.chat),
        tooltip: 'New Chat',
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);
    if (difference.inDays == 0) {
      return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }
}

class Conversation {
  final String id;
  final String contactName;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  Conversation({
    required this.id,
    required this.contactName,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.unreadCount,
  });
}
