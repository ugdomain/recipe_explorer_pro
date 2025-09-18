import 'package:recipe_explorer_pro_app/app/data/db/db_repo.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBRepoImpl extends DBRepo {
  static Database? _database;
  static const String _tableName = 'feedbacks';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'feedbacks.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        feedback INTEGER
      )
    ''');
  }

  @override
  Future<String?> addFeedback(int id) async {
    final db = await database;
    try {
      await db.insert(_tableName, {'feedback': id},
          conflictAlgorithm: ConflictAlgorithm.replace);
      return 'Feedback added successfully';
    } catch (e) {
      return 'Error adding feedback: $e';
    }
  }

  @override
  Future<List<int>?> getFeedbacks() async {
    final db = await database;
    try {
      final feedbacks = await db.query(_tableName);
      if (feedbacks.isNotEmpty) {
        return feedbacks
            .map((feedback) => feedback['feedback'] as int)
            .toList();
      }
      return [];
    } catch (e) {
      return null;
    }
  }
}
