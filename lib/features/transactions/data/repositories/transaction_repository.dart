import '../../../../core/database/database_helper.dart';
import '../../../../core/database/schema.dart';
import '../../domain/models/transaction.dart';

class TransactionRepository {
  final DatabaseHelper _dbHelper;
  TransactionRepository(this._dbHelper);

  Future<List<AppTransaction>> getTransactions() async {
    final db = await _dbHelper.database;
    final expenses = await db.query(AppSchema.expensesTable);
    final incomes = await db.query(AppSchema.incomeTable);
    final List<AppTransaction> transactions = [];
    transactions.addAll(expenses.map((map) => AppTransaction.fromMap(map, TransactionType.expense)));
    transactions.addAll(incomes.map((map) => AppTransaction.fromMap(map, TransactionType.income)));
    transactions.sort((a, b) => b.date.compareTo(a.date));
    return transactions;
  }
  Future<void> addTransaction(AppTransaction transaction) async {
    final db = await _dbHelper.database;
    await db.insert(transaction.type == TransactionType.expense ? AppSchema.expensesTable : AppSchema.incomeTable, transaction.toMap());
  }
  Future<void> updateTransaction(AppTransaction transaction) async {
    final db = await _dbHelper.database;
    await db.update(transaction.type == TransactionType.expense ? AppSchema.expensesTable : AppSchema.incomeTable, transaction.toMap(), where: 'id = ?', whereArgs: [transaction.id]);
  }
  Future<void> deleteTransaction(String id, TransactionType type) async {
    final db = await _dbHelper.database;
    await db.delete(type == TransactionType.expense ? AppSchema.expensesTable : AppSchema.incomeTable, where: 'id = ?', whereArgs: [id]);
  }
}
