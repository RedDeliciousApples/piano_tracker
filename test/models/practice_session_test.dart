import 'package:flutter_test/flutter_test.dart';
import 'package:piano_tracker/models/practice_session.dart';

void main() {
  group('PracticeSession equality', () {
    final date = DateTime(2024, 1, 15, 10);

    test('equal sessions compare equal and have matching hash codes', () {
      final first = PracticeSession(
        id: 'session-1',
        startTime: date,
        durationSeconds: 1800,
      );
      final second = PracticeSession(
        id: 'session-1',
        startTime: date,
        durationSeconds: 1800,
      );

      expect(first, equals(second));
      expect(first.hashCode, second.hashCode);
    });

    test('sessions with different values are not equal', () {
      final first = PracticeSession(
        id: 'session-1',
        startTime: date,
        durationSeconds: 1800,
      );
      final second = PracticeSession(
        id: 'session-2',
        startTime: date,
        durationSeconds: 1800,
      );

      expect(first, isNot(equals(second)));
    });
  });
}
