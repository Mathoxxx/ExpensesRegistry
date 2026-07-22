import '../../../../core/database/database_helper.dart';
import '../../../../core/database/schema.dart';
import '../../domain/models/category.dart';

class CategoryRepository {
  final DatabaseHelper _dbHelper;
  CategoryRepository(this._dbHelper);

  Future<List<Category>> getCategories() async {
    final db = await _dbHelper.database;
    final maps = await db.query(AppSchema.categoriesTable);
    return List.generate(maps.length, (i) => Category.fromMap(maps[i]));
  }
  Future<void> addCategory(Category category) async {
    final db = await _dbHelper.database;
    await db.insert(AppSchema.categoriesTable, category.toMap());
  }
  Future<void> updateCategory(Category category) async {
    final db = await _dbHelper.database;
    await db.update(AppSchema.categoriesTable, category.toMap(), where: 'id = ?', whereArgs: [category.id]);
  }
  Future<void> deleteCategory(String id) async {
    final db = await _dbHelper.database;
    await db.delete(AppSchema.categoriesTable, where: 'id = ?', whereArgs: [id]);
  }
}
