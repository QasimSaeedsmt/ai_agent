// lib/presentation/screens/ai/ai_conversation_screen.dart

import 'package:flutter/material.dart';

import '../../widgets/ai_command_button_widget.dart';

class AIConversationScreen extends StatefulWidget {
  const AIConversationScreen({super.key});

  @override
  State<AIConversationScreen> createState() => _AIConversationScreenState();
}

class _AIConversationScreenState extends State<AIConversationScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [];

  bool _isLoading = false;

  void _sendMessage() async {
    final inputText = _inputController.text.trim();
    if (inputText.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text: inputText, isUser: true));
      _isLoading = true;
    });
    _inputController.clear();

    try {
      // --- Mock AI response delay ---
      await Future.delayed(const Duration(seconds: 2));

      // --- Mock AI response ---
      final aiResponse = "This is a mock AI response to: \"$inputText\"";

      // --- Real API integration example (commented) ---
      /*
      final aiResponse = await AIService.sendMessage(
        message: inputText,
      );
      */

      setState(() {
        _messages.add(_ChatMessage(text: aiResponse, isUser: false));
        _isLoading = false;
      });

      // Scroll to bottom to show latest message
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 80,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } catch (e) {
      setState(() {
        _messages.add(_ChatMessage(
            text: 'Failed to get response: ${e.toString()}', isUser: false));
        _isLoading = false;
      });
    }
  }

  void _clearChat() {
    setState(() {
      _messages.clear();
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('AI Conversation')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment:
                  message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message.isUser
                          ? theme.colorScheme.primary.withOpacity(0.8)
                          : theme.colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      message.text,
                      style: TextStyle(
                        color: message.isUser
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurfaceVariant,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    enabled: !_isLoading,
                    decoration: const InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                AICommandButtonWidget(
                  label: 'Send',
                  icon: Icons.send,
                  isLoading: _isLoading,
                  onPressed: _sendMessage,
                ),
                const SizedBox(width: 8),
                AICommandButtonWidget(
                  label: 'Clear',
                  icon: Icons.clear,
                  onPressed: _clearChat,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  _ChatMessage({required this.text, required this.isUser});
}
