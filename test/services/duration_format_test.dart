import 'package:flutter_test/flutter_test.dart';
import 'package:piano_tracker/services/duration_format.dart';

void main() {
  group('formatDuration', () {
    test('formats zero', () {
      expect(formatDuration(0), '0:00');
    });

    test('formats 45 seconds', () {
      expect(formatDuration(45), '0:45');
    });

    test('formats the one-minute boundary', () {
      expect(formatDuration(60), '1:00');
    });

    test('formats 5 minutes and 30 seconds', () {
      expect(formatDuration(330), '5:30');
    });

    test('formats the one-hour boundary', () {
      expect(formatDuration(3600), '1:00:00');
    });

    test('formats 1 hour, 1 minute, and 1 second', () {
      expect(formatDuration(3661), '1:01:01');
    });

    test('throws ArgumentError for negative durations', () {
      expect(() => formatDuration(-1), throwsArgumentError);
    });
  });
}
