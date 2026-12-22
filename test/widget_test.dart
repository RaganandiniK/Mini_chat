import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:mini_chat/main.dart';
import 'package:mini_chat/widgets/message_bubble.dart';

void main() {
  testWidgets('renders the 5 sample messages with left/right alignment and times',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    const expectedTexts = [
      'Good morning!',
      'How are you?',
      'I am fine, thank you.',
      'Are you coming to the meeting?',
      'Yes, I will be there at 10.',
    ];

    for (final text in expectedTexts) {
      expect(find.text(text), findsOneWidget);
    }

    // Verify Ravi bubbles align left and Me bubbles align right.
    final bubbles = tester.widgetList<MessageBubble>(find.byType(MessageBubble)).toList();
    expect(bubbles, hasLength(5));
    expect(bubbles[0].message.isMe, isFalse);
    expect(bubbles[1].message.isMe, isTrue);
    expect(bubbles[2].message.isMe, isFalse);
    expect(bubbles[3].message.isMe, isFalse);
    expect(bubbles[4].message.isMe, isTrue);

    final aligns = tester
        .widgetList<Align>(
          find.descendant(
            of: find.byType(MessageBubble),
            matching: find.byType(Align),
          ),
        )
        .toList();
    expect(aligns[0].alignment, Alignment.centerLeft);
    expect(aligns[1].alignment, Alignment.centerRight);

    // Bonus timestamps are shown under the sample messages.
    expect(find.text('9:00 AM'), findsOneWidget);
    expect(find.text('9:05 AM'), findsOneWidget);
  });

  testWidgets('sends a trimmed message on the right and clears input',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    final inputFinder = find.byKey(const Key('message_input_field'));
    final sendFinder = find.byKey(const Key('send_message_button'));

    await tester.enterText(inputFinder, '  See you soon!  ');
    await tester.pump();
    await tester.tap(sendFinder);
    await tester.pumpAndSettle();

    expect(find.text('See you soon!'), findsOneWidget);
    final field = tester.widget<TextField>(inputFinder);
    expect(field.controller?.text, isEmpty);

    // Newly sent message is aligned right and has no offline translation button.
    final newBubble = tester.widget<MessageBubble>(
      find.byKey(const ValueKey<String>('6')),
    );
    expect(newBubble.message.isMe, isTrue);
    expect(find.byKey(const Key('translate_button_6')), findsNothing);
  });

  testWidgets('blocks empty and whitespace-only messages',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    final inputFinder = find.byKey(const Key('message_input_field'));
    final sendFinder = find.byKey(const Key('send_message_button'));

    // Initially empty: button is disabled.
    expect(tester.widget<IconButton>(sendFinder).onPressed, isNull);

    // Spaces only: button stays disabled and submitting does not add a bubble.
    await tester.enterText(inputFinder, '     ');
    await tester.pump();
    expect(tester.widget<IconButton>(sendFinder).onPressed, isNull);

    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();

    expect(find.byType(MessageBubble), findsNWidgets(5));
  });

  testWidgets('scrolls to the newest message after sending',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MiniChatApp());

    final inputFinder = find.byKey(const Key('message_input_field'));
    final sendFinder = find.byKey(const Key('send_message_button'));

    for (int i = 1; i <= 10; i++) {
      await tester.enterText(inputFinder, 'Message #$i');
      await tester.pump();
      await tester.tap(sendFinder);
      await tester.pumpAndSettle();
    }

    final scrollable = tester.state<ScrollableState>(find.byType(Scrollable).first);
    expect(
      scrollable.position.pixels,
      closeTo(scrollable.position.maxScrollExtent, 1.0),
    );
    expect(find.text('Message #10'), findsOneWidget);
  });

  testWidgets('toggles English and Telugu text offline on a message',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    expect(find.text('Good morning!'), findsOneWidget);
    expect(find.text('శుభోదయం!'), findsNothing);

    final translateBtn = find.byKey(const Key('translate_button_1'));
    await tester.tap(translateBtn);
    await tester.pump();

    expect(find.text('శుభోదయం!'), findsOneWidget);
    expect(find.text('Good morning!'), findsNothing);

    await tester.tap(translateBtn);
    await tester.pump();

    expect(find.text('Good morning!'), findsOneWidget);
    expect(find.text('శుభోదయం!'), findsNothing);
  });

  testWidgets('toggles between light and dark theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    ThemeData currentTheme() =>
        Theme.of(tester.element(find.byType(Scaffold)));

    expect(currentTheme().brightness, Brightness.light);

    await tester.tap(find.byKey(const Key('theme_toggle_button')));
    await tester.pumpAndSettle();

    expect(currentTheme().brightness, Brightness.dark);
  });
}
