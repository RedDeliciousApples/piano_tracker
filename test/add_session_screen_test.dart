import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:piano_tracker/ui/screens/add_session_screen.dart';

Future<void> _openAddSessionScreen(
  WidgetTester tester,
  ValueChanged<PracticeSession?> onResult,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () async {
              final session = await Navigator.of(context).push<PracticeSession>(
                MaterialPageRoute(builder: (_) => const AddSessionScreen()),
              );
              onResult(session);
            },
            child: const Text('Open form'),
          ),
        ),
      ),
    ),
  );

  await tester.tap(find.text('Open form'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('rejects empty, non-numeric, zero, and negative durations', (
    WidgetTester tester,
  ) async {
    await _openAddSessionScreen(tester, (_) {});

    final durationField = find.byType(TextFormField).first;
    for (final duration in ['', 'abc', '0', '-5']) {
      await tester.enterText(durationField, duration);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a positive number of minutes'), findsOneWidget);
      expect(find.text('Add session'), findsOneWidget);
    }
  });

  testWidgets('returns duration in seconds', (WidgetTester tester) async {
    PracticeSession? result;
    await _openAddSessionScreen(tester, (session) => result = session);

    await tester.enterText(find.byType(TextFormField).first, '12');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(result, isNotNull);
    expect(result!.durationSeconds, 12 * 60);
  });
}
