import '../models/chat_message.dart';

/// Offline sample conversation provided for the Mini Chat task.
List<ChatMessage> buildSampleMessages() {
  final DateTime now = DateTime.now();
  DateTime at(int hour, int minute) =>
      DateTime(now.year, now.month, now.day, hour, minute);

  return [
    ChatMessage(
      id: '1',
      sender: 'Ravi',
      englishText: 'Good morning!',
      teluguText: 'శుభోదయం!',
      timestamp: at(9, 0),
    ),
    ChatMessage(
      id: '2',
      sender: 'Me',
      englishText: 'How are you?',
      teluguText: 'మీరు ఎలా ఉన్నారు?',
      timestamp: at(9, 1),
    ),
    ChatMessage(
      id: '3',
      sender: 'Ravi',
      englishText: 'I am fine, thank you.',
      teluguText: 'నేను బాగున్నాను, ధన్యవాదాలు.',
      timestamp: at(9, 2),
    ),
    ChatMessage(
      id: '4',
      sender: 'Ravi',
      englishText: 'Are you coming to the meeting?',
      teluguText: 'మీరు సమావేశానికి వస్తున్నారా?',
      timestamp: at(9, 4),
    ),
    ChatMessage(
      id: '5',
      sender: 'Me',
      englishText: 'Yes, I will be there at 10.',
      teluguText: 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.',
      timestamp: at(9, 5),
    ),
  ];
}
