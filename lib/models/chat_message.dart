/// Immutable model representing a single chat message.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.sender,
    required this.englishText,
    required this.timestamp,
    this.teluguText,
  });

  final String id;
  final String sender;
  final String englishText;
  final String? teluguText;
  final DateTime timestamp;

  /// Messages sent by the current user appear on the right side.
  bool get isMe => sender == 'Me';

  /// Only sample messages ship with an offline Telugu translation.
  bool get hasTranslation => teluguText != null && teluguText!.isNotEmpty;

  /// Returns either the Telugu text (when translated and available) or English.
  String displayText({required bool translated}) {
    if (translated && hasTranslation) {
      return teluguText!;
    }
    return englishText;
  }
}

/// Formats a [DateTime] into a compact 12-hour label such as `9:05 AM`.
String formatMessageTime(DateTime dateTime) {
  final int hour12 = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
  final String minute = dateTime.minute.toString().padLeft(2, '0');
  final String period = dateTime.hour >= 12 ? 'PM' : 'AM';
  return '$hour12:$minute $period';
}
