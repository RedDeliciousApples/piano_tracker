import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:piano_tracker/data/database.dart';
import 'package:piano_tracker/data/session_repository.dart';
import 'package:piano_tracker/models/practice_session.dart';

void main() {

  late Database db;
  late SessionRepository repository;

  setUpAll(() => sqfliteFfiInit());

  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: AppDatabase.createSchema,
      ),
    );
    repository = SessionRepository(db);
  });



  tearDown(() async => db.close());

  group('SessionRepository', () {
    late String source;

    setUpAll(() {
      source = File('lib/data/session_repository.dart').readAsStringSync();
    });

    test('declares the SessionRepository class', () {
      expect(source, contains('class SessionRepository'));
    });

    test('empty database returns empty list', () async {
      final sessions = await repository.getAll();
      expect(sessions, isEmpty);
    });

    test('inserts and reads back with no category or notes', () async {
      final session = PracticeSession(
        durationSeconds: 3600,
        startTime: DateTime.now(),
        id: "1"
      );

      await repository.insert(session);

      expect(await repository.getAll(), [session]);
    });

    test('insert older, then newer session, returns in correct order', () async {
      final olderSession = PracticeSession(
        durationSeconds: 1800,
        startTime: DateTime.now().subtract(const Duration(days: 1)),
        id: "1"
      );
      final newerSession = PracticeSession(
        durationSeconds: 3600,
        startTime: DateTime.now(),
        id: "2"
      );

      await repository.insert(olderSession);
      await repository.insert(newerSession);

      expect(await repository.getAll(), [newerSession, olderSession]);
    });

    test('inserts same id with different duration and start time, returns updated session', () async {
      final session1 = PracticeSession(
        durationSeconds: 1800,
        startTime: DateTime.now().subtract(const Duration(days: 1)),
        id: "1"
      );
      final session2 = PracticeSession(
        durationSeconds: 3600,
        startTime: DateTime.now(),
        id: "1"
      );

      await repository.insert(session1);
      await repository.insert(session2);

      expect(await repository.getAll(), [session2]);
    });



    test('uses asynchronous repository operations', () {
      expect(source, contains('Future'));
    });
  });
}
