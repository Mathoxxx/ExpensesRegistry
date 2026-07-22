import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../../../../core/database/database_helper.dart';
import '../../data/repositories/transaction_repository.dart';
import '../../domain/models/transaction.dart';

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) => TransactionRepository(DatabaseHelper.instance));

final transactionsProvider = AsyncNotifierProvider<TransactionsNotifier, List<AppTransaction>>(() {
  return TransactionsNotifier();
});

class TransactionsNotifier extends AsyncNotifier<List<AppTransaction>> {
  late TransactionRepository _repository;

  @override
  FutureOr<List<AppTransaction>> build() {
    _repository = ref.watch(transactionRepositoryProvider);
    return _repository.getTransactions();
  }

  Future<void> addTransaction(AppTransaction transaction) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.addTransaction(transaction);
      return _repository.getTransactions();
    });
  }

  Future<void> updateTransaction(AppTransaction transaction) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.updateTransaction(transaction);
      return _repository.getTransactions();
    });
  }

  Future<void> deleteTransaction(String id, TransactionType type) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.deleteTransaction(id, type);
      return _repository.getTransactions();
    });
  }
}
