import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  static const String _databaseName = 'piano_tracker.db';
  static const int _databaseVersion = 1;

  Database? _database;
  Future<Database> get database async {
    final existing = _database;
    if (existing != null) return existing;

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);
    final opened = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await createSchema(db, version);
      },
    );
    _database = opened;
    return opened;
  }

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }

  static Future<void> createSchema(Database db, int version) async {
    await db.execute('''          CREATE TABLE practice_sessions (
              id TEXT PRIMARY KEY,
              duration_seconds INTEGER NOT NULL,
              start_time TEXT NOT NULL,
              category TEXT,
              notes TEXT
            );''');
  }
}
