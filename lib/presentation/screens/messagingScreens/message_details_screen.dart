import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/chat_bubble_widget.dart';
import '../../widgets/input_message_widget.dart';


class MessageDetailScreen extends StatefulWidget {
  final String contactName;
  final String contactId; // For real app, to load messages for this contact

  const MessageDetailScreen({
    super.key,
    required this.contactName,
    required this.contactId,
  });

  @override
  State<MessageDetailScreen> createState() => _MessageDetailScreenState();
}

class _MessageDetailScreenState extends State<MessageDetailScreen> {
  final List<_ChatMessage> _messages = [
    // Mock conversation data
    _ChatMessage(
      message: "Hey, how are you?",
      isSentByMe: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    _ChatMessage(
      message: "I'm good, thanks! What about you?",
      isSentByMe: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 13)),
    ),
    _ChatMessage(
      message: "Doing well! Are we still on for tomorrow?",
      isSentByMe: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
  ];

  final TextEditingController _messageController = TextEditingController();
  bool _isSending = false;

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _isSending = true;
    });

    try {
      // Mock sending delay
      await Future.delayed(const Duration(seconds: 1));

      // In real app, send message via backend or service:
      /*
      await MessageRepository.sendMessage(
        contactId: widget.contactId,
        message: text,
      );
      */

      setState(() {
        _messages.add(
          _ChatMessage(
            message: text,
            isSentByMe: true,
            timestamp: DateTime.now(),
          ),
        );
      });

      _messageController.clear();
    } catch (e) {
      // Handle error (e.g. show snackbar)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to send message: $e')),
      );
    } finally {
      setState(() {
        _isSending = false;
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contactName),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: false,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubbleWidget(
                  message: msg.message,
                  isSentByMe: msg.isSentByMe,
                  timestamp: msg.timestamp,
                );
              },
            ),
          ),
          MessageInputField(
            controller: _messageController,
            onSend: _isSending ? null : _sendMessage,
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String message;
  final bool isSentByMe;
  final DateTime timestamp;

  _ChatMessage({
    required this.message,
    required this.isSentByMe,
    required this.timestamp,
  });
}
