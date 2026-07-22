import '../../../../core/database/database_helper.dart';
import '../../../../core/database/schema.dart';
import '../../domain/models/account.dart';

class AccountRepository {
  final DatabaseHelper _dbHelper;
  AccountRepository(this._dbHelper);

  Future<List<Account>> getAccounts() async {
    final db = await _dbHelper.database;
    final maps = await db.query(AppSchema.accountsTable);
    return List.generate(maps.length, (i) => Account.fromMap(maps[i]));
  }
  Future<void> addAccount(Account account) async {
    final db = await _dbHelper.database;
    await db.insert(AppSchema.accountsTable, account.toMap());
  }
  Future<void> updateAccount(Account account) async {
    final db = await _dbHelper.database;
    await db.update(AppSchema.accountsTable, account.toMap(), where: 'id = ?', whereArgs: [account.id]);
  }
  Future<void> deleteAccount(String id) async {
    final db = await _dbHelper.database;
    await db.delete(AppSchema.accountsTable, where: 'id = ?', whereArgs: [id]);
  }
}
