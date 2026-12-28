import 'package:sqflite/sqflite.dart';

import '../models/practice_session.dart';

class SessionRepository {
  SessionRepository(this._db);
  final Database _db;

  Future<void> insert(PracticeSession session) async {
    await _db.insert('practice_sessions', {
      'id': session.id,
      'duration_seconds': session.durationSeconds,
      'start_time': session.startTime.toUtc().toIso8601String(),
      'category': session.category,
      'notes': session.notes,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<PracticeSession>> getAll() async {
    return (await _db.query('practice_sessions', orderBy: "start_time DESC"))
        .map(
          (row) => PracticeSession(
            id: row['id'] as String,
            durationSeconds: row['duration_seconds'] as int,
            startTime: DateTime.parse(row['start_time'] as String).toLocal(),
            category: row['category'] as String?,
            notes: row['notes'] as String?,
          ),
        )
        .toList();
  }
}
