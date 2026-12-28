import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:piano_tracker/data/database.dart';
import 'package:piano_tracker/data/session_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    final path = join(await getDatabasesPath(), 'piano_tracker.db');
    await deleteDatabase(path);
  });

  test('creates the database and tables correctly', () async {
    final db = await AppDatabase.instance.database;
    final sessionRepository = SessionRepository(db);

    final result = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type='table' AND name='practice_sessions';",
    );
    expect(result.isNotEmpty, true);

    final columnsResult = await db.rawQuery(
      "PRAGMA table_info(practice_sessions);",
    );
    final columnNames = columnsResult.map((row) => row['name']).toList();
    expect(columnNames.contains('id'), true);
    expect(columnNames.contains('duration_seconds'), true);
    expect(columnNames.contains('start_time'), true);
    expect(columnNames.contains('category'), true);
    expect(columnNames.contains('notes'), true);

    await AppDatabase.instance.close();
  });
}
