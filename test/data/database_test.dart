import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:piano_tracker/data/database.dart';

void main() {
  late Database db;

  setUpAll(() => sqfliteFfiInit());

  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: AppDatabase.createSchema,
      ),
    );
  });

  tearDown(() async => db.close());

  test('creates the database and tables correctly', () async {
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
  });
}
