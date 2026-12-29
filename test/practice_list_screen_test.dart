import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:piano_tracker/ui/screens/practice_list_screen.dart';

import 'package:piano_tracker/models/practice_session.dart';

void main() {
  testWidgets('floating action button calls onAddSession', (
    WidgetTester tester,
  ) async {
    var addSessionCalled = false;

    await tester.pumpWidget(
      MaterialApp(
        home: PracticeListView(
          sessions: const [],
          onAddSession: () => addSessionCalled = true,
        ),
      ),
    );

    await tester.tap(find.byType(FloatingActionButton));

    expect(addSessionCalled, isTrue);
  });

  testWidgets('PracticeListView displays a friendly empty state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: PracticeListView(sessions: [])),
    );

    expect(
      find.text('No practice sessions yet. Add one to get started!'),
      findsOneWidget,
    );
  });

  testWidgets('tapping a session calls onEditSession with that session', (
    WidgetTester tester,
  ) async {
    final session = PracticeSession(
      id: 'edit-me',
      durationSeconds: 1800,
      startTime: DateTime(2026, 12, 25, 17, 30),
      category: 'Scales',
    );
    PracticeSession? editedSession;

    await tester.pumpWidget(
      MaterialApp(
        home: PracticeListView(
          sessions: [session],
          onEditSession: (value) => editedSession = value,
        ),
      ),
    );

    await tester.tap(find.text('Scales'));

    expect(editedSession, session);
  });

  testWidgets('PracticeListView displays practice sessions', (
    WidgetTester tester,
  ) async {
    // Create mock practice sessions
    final mockSessions = [
      PracticeSession(
        id: 'mock-1',
        durationSeconds: 1800,
        startTime: DateTime(2026, 12, 25, 17, 30),
        category: 'Scales',
        notes: 'Major scales',
      ),
      PracticeSession(
        id: 'mock-2',
        durationSeconds: 2400,
        startTime: DateTime(2026, 12, 26, 10),
        category: 'Repertoire',
        notes: 'Moonlight Sonata',
      ),
    ];

    // Build the PracticeListView widget with mock sessions
    await tester.pumpWidget(
      MaterialApp(home: PracticeListView(sessions: mockSessions)),
    );

    // Verify that the practice sessions are displayed correctly
    expect(find.text('Scales'), findsOneWidget);
    expect(find.text('Repertoire'), findsOneWidget);
    expect(find.textContaining('Major scales'), findsOneWidget);
    expect(find.textContaining('Moonlight Sonata'), findsOneWidget);
    expect(find.textContaining('Practice Sessions'), findsOneWidget);
    expect(find.textContaining('30:00'), findsOneWidget);
    expect(find.textContaining('40:00'), findsOneWidget);
  });

  group('deleting a session', () {
    final sessions = [
      PracticeSession(
        id: 'first',
        durationSeconds: 1800,
        startTime: DateTime(2026, 12, 26, 10),
      ),
      PracticeSession(
        id: 'second',
        durationSeconds: 2400,
        startTime: DateTime(2026, 12, 25, 10),
      ),
    ];

    Future<List<PracticeSession>> deleteSecondAndTap(
      WidgetTester tester,
      String dialogButton,
    ) async {
      final deleted = <PracticeSession>[];
      await tester.pumpWidget(
        MaterialApp(
          home: PracticeListView(
            sessions: sessions,
            onDeleteSession: deleted.add,
          ),
        ),
      );

      await tester.tap(find.byTooltip('Delete session').at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, dialogButton));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      return deleted;
    }

    testWidgets('confirming deletes only the chosen session', (tester) async {
      final deleted = await deleteSecondAndTap(tester, 'Delete');

      expect(deleted, [sessions[1]]);
    });

    testWidgets('cancelling deletes nothing', (tester) async {
      final deleted = await deleteSecondAndTap(tester, 'Cancel');

      expect(deleted, isEmpty);
    });
  });
}
