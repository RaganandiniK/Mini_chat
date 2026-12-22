import 'package:flutter/material.dart';

import '../data/sample_messages.dart';
import '../models/chat_message.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/message_input_bar.dart';
import '../widgets/message_list.dart';

/// Main one-screen chat interface managing messages, translations, and scroll.
class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late final List<ChatMessage> _messages;
  final Set<String> _translatedIds = <String>{};
  int _nextId = 6;

  @override
  void initState() {
    super.initState();
    _messages = buildSampleMessages();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleSend() {
    final String trimmed = _textController.text.trim();
    if (trimmed.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(
        ChatMessage(
          id: '${_nextId++}',
          sender: 'Me',
          englishText: trimmed,
          timestamp: DateTime.now(),
        ),
      );
    });

    _textController.clear();
    _scrollToBottom();
  }

  void _handleToggleTranslate(String messageId) {
    setState(() {
      if (!_translatedIds.add(messageId)) {
        _translatedIds.remove(messageId);
      }
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatAppBar(
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: MessageList(
                  messages: _messages,
                  translatedIds: _translatedIds,
                  scrollController: _scrollController,
                  onToggleTranslate: _handleToggleTranslate,
                ),
              ),
            ),
          ),
          MessageInputBar(
            controller: _textController,
            onSend: _handleSend,
          ),
        ],
      ),
    );
  }
}
