import 'package:flutter/material.dart';

import '../models/chat_message.dart';

/// Displays a single message bubble aligned left (other) or right (Me).
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.isTranslated,
    required this.onToggleTranslate,
  });

  final ChatMessage message;
  final bool isTranslated;
  final VoidCallback onToggleTranslate;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool isMe = message.isMe;

    final Color bubbleColor = isMe
        ? colorScheme.primaryContainer
        : colorScheme.surfaceContainerHighest;
    final Color textColor = isMe
        ? colorScheme.onPrimaryContainer
        : colorScheme.onSurface;
    final Color metaColor = colorScheme.onSurfaceVariant;

    final BorderRadius borderRadius = BorderRadius.only(
      topLeft: const Radius.circular(18),
      topRight: const Radius.circular(18),
      bottomLeft: Radius.circular(isMe ? 18 : 4),
      bottomRight: Radius.circular(isMe ? 4 : 18),
    );

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: (MediaQuery.sizeOf(context).width * 0.78).clamp(220, 480),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            crossAxisAlignment:
                isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Material(
                color: bubbleColor,
                borderRadius: borderRadius,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!isMe) ...[
                        Text(
                          message.sender,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        message.displayText(translated: isTranslated),
                        style: textTheme.bodyLarge?.copyWith(
                          color: textColor,
                          height: 1.35,
                        ),
                      ),
                      if (message.hasTranslation) ...[
                        const SizedBox(height: 6),
                        _TranslateButton(
                          messageId: message.id,
                          isTranslated: isTranslated,
                          color: isMe
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.primary,
                          onPressed: onToggleTranslate,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  formatMessageTime(message.timestamp),
                  style: textTheme.labelSmall?.copyWith(color: metaColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TranslateButton extends StatelessWidget {
  const _TranslateButton({
    required this.messageId,
    required this.isTranslated,
    required this.color,
    required this.onPressed,
  });

  final String messageId;
  final bool isTranslated;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: Key('translate_button_$messageId'),
      onTap: onPressed,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.translate, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              isTranslated ? 'English' : 'Translate',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
