import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../../../../core/database/database_helper.dart';
import '../../data/repositories/account_repository.dart';
import '../../domain/models/account.dart';

final accountRepositoryProvider = Provider<AccountRepository>((ref) => AccountRepository(DatabaseHelper.instance));

final accountsProvider = AsyncNotifierProvider<AccountsNotifier, List<Account>>(() {
  return AccountsNotifier();
});

class AccountsNotifier extends AsyncNotifier<List<Account>> {
  late AccountRepository _repository;

  @override
  FutureOr<List<Account>> build() {
    _repository = ref.watch(accountRepositoryProvider);
    return _repository.getAccounts();
  }

  Future<void> addAccount(Account account) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.addAccount(account);
      return _repository.getAccounts();
    });
  }

  Future<void> updateAccount(Account account) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.updateAccount(account);
      return _repository.getAccounts();
    });
  }

  Future<void> deleteAccount(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.deleteAccount(id);
      return _repository.getAccounts();
    });
  }
}
