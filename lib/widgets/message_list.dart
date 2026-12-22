import 'package:flutter/material.dart';

import '../models/chat_message.dart';
import 'message_bubble.dart';

/// Scrollable list of chat bubbles centered with a readable max width.
class MessageList extends StatelessWidget {
  const MessageList({
    super.key,
    required this.messages,
    required this.translatedIds,
    required this.scrollController,
    required this.onToggleTranslate,
  });

  final List<ChatMessage> messages;
  final Set<String> translatedIds;
  final ScrollController scrollController;
  final ValueChanged<String> onToggleTranslate;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      itemCount: messages.length,
      itemBuilder: (BuildContext context, int index) {
        final ChatMessage message = messages[index];
        return MessageBubble(
          key: ValueKey<String>(message.id),
          message: message,
          isTranslated: translatedIds.contains(message.id),
          onToggleTranslate: () => onToggleTranslate(message.id),
        );
      },
    );
  }
}
