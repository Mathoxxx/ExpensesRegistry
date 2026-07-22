import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../../../../core/database/database_helper.dart';
import '../../data/repositories/category_repository.dart';
import '../../domain/models/category.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) => CategoryRepository(DatabaseHelper.instance));

final categoriesProvider = AsyncNotifierProvider<CategoriesNotifier, List<Category>>(() {
  return CategoriesNotifier();
});

class CategoriesNotifier extends AsyncNotifier<List<Category>> {
  late CategoryRepository _repository;

  @override
  FutureOr<List<Category>> build() {
    _repository = ref.watch(categoryRepositoryProvider);
    return _repository.getCategories();
  }

  Future<void> addCategory(Category category) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.addCategory(category);
      return _repository.getCategories();
    });
  }

  Future<void> updateCategory(Category category) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.updateCategory(category);
      return _repository.getCategories();
    });
  }

  Future<void> deleteCategory(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.deleteCategory(id);
      return _repository.getCategories();
    });
  }
}
