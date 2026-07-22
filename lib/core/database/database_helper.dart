import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'schema.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('expenses_registry.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getApplicationDocumentsDirectory();
    final path = join(dbPath.path, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
      onConfigure: _onConfigure,
    );
  }

  Future _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future _createDB(Database db, int version) async {
    for (String query in AppSchema.createTables) {
      await db.execute(query);
    }
    await _seedInitialData(db);
  }

  Future _seedInitialData(Database db) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final defaultCategories = [
      {'id': 'cat_food', 'name': 'Food', 'color': 0xFFE57373, 'icon': 'restaurant', 'createdAt': now},
      {'id': 'cat_transport', 'name': 'Transportation', 'color': 0xFF64B5F6, 'icon': 'directions_car', 'createdAt': now},
      {'id': 'cat_housing', 'name': 'Housing', 'color': 0xFF81C784, 'icon': 'home', 'createdAt': now},
      {'id': 'cat_entertainment', 'name': 'Entertainment', 'color': 0xFFFFB74D, 'icon': 'movie', 'createdAt': now},
      {'id': 'cat_health', 'name': 'Healthcare', 'color': 0xFF4DD0E1, 'icon': 'local_hospital', 'createdAt': now},
      {'id': 'cat_utilities', 'name': 'Utilities', 'color': 0xFFBA68C8, 'icon': 'lightbulb', 'createdAt': now},
    ];
    for (var category in defaultCategories) {
      await db.insert(AppSchema.categoriesTable, category);
    }
    final defaultAccounts = [
      {'id': 'acc_cash', 'name': 'Cash', 'type': 'Cash', 'balance': 0.0, 'createdAt': now},
      {'id': 'acc_bank', 'name': 'Bank Account', 'type': 'Bank Account', 'balance': 0.0, 'createdAt': now},
    ];
    for (var account in defaultAccounts) {
      await db.insert(AppSchema.accountsTable, account);
    }
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
