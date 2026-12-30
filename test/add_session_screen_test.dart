import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/services/practice_timer.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:piano_tracker/ui/screens/add_session_screen.dart';

Future<void> _openAddSessionScreen(
  WidgetTester tester,
  ValueChanged<PracticeSession?> onResult, {
  PracticeSession? existing,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () async {
              final session = await Navigator.of(context).push<PracticeSession>(
                MaterialPageRoute(
                  builder: (_) => AddSessionScreen(session: existing),
                ),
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

  group('editing', () {
    PracticeSession existingSession(int durationSeconds) => PracticeSession(
      id: 'existing',
      startTime: DateTime(2026, 1, 15, 10),
      durationSeconds: durationSeconds,
      category: 'Scales',
      notes: 'Old notes',
    );

    // Opens the form on [existing], fills in one field, and saves.
    Future<PracticeSession?> editAndSave(
      WidgetTester tester,
      PracticeSession existing, {
      required String field,
      required String text,
    }) async {
      PracticeSession? result;
      await _openAddSessionScreen(
        tester,
        (session) => result = session,
        existing: existing,
      );

      expect(find.text('Edit session'), findsOneWidget);
      await tester.enterText(find.widgetWithText(TextFormField, field), text);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      return result;
    }

    for (final seconds in [90, 30]) {
      testWidgets('changing notes keeps a $seconds-second duration', (
        tester,
      ) async {
        final result = await editAndSave(
          tester,
          existingSession(seconds),
          field: 'Notes',
          text: 'New notes',
        );

        expect(
          result,
          PracticeSession(
            id: 'existing',
            startTime: DateTime(2026, 1, 15, 10),
            durationSeconds: seconds,
            category: 'Scales',
            notes: 'New notes',
          ),
        );
      });
    }

    testWidgets('changing the duration replaces it', (tester) async {
      final result = await editAndSave(
        tester,
        existingSession(90),
        field: 'Duration (minutes)',
        text: '5',
      );

      expect(result!.durationSeconds, 300);
    });
  });
}
