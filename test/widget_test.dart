// This is a basic Flutter widget test for the Hobby Tracker app.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assignment7/main.dart';

void main() {
  testWidgets('Logging a session increments the streak', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Starts with no sessions logged.
    expect(find.text('No sessions logged yet — tap a hobby to start!'),
        findsOneWidget);

    // Tap the first hobby card to log a session.
    await tester.tap(find.text('Reading'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('🔥 1 session logged'), findsOneWidget);
    expect(find.text('🔥 1 session logged today'), findsOneWidget);

    // Reset clears the streak back to zero.
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    expect(find.text('No sessions logged yet — tap a hobby to start!'),
        findsOneWidget);
  });
}
