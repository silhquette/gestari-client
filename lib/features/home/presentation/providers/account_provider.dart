
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/home/data/models/account.dart';
import 'package:gestari_client/features/home/data/repositories/account_repository.dart';

/// == State ==
/// Holds account state information such as loading status, user data, and error messages.
class AccountState {
  final AccountModel? account;
  final bool isLoading;
  final String? error;

  AccountState({
    this.account,
    this.isLoading = false,
    this.error,
  });

  AccountState copyWith({
    AccountModel? account,
    bool? isLoading,
    String? error,
  }) {
    return AccountState(
      account: account ?? this.account,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// == Notifier ==
/// Manages account state and handles account retrieval logic.
class AccountNotifier extends StateNotifier<AccountState> {
  final AccountRepository repository;

  AccountNotifier(this.repository) : super(AccountState());

  Future<void> getAccount() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final account = await repository.getAccount();
      state = state.copyWith(isLoading: false, account: account);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString(), account: null);
    }
  }
}

/// == Provider ==
/// Provides an instance of AccountNotifier to manage account state.
final accountProvider = StateNotifierProvider<AccountNotifier, AccountState>((ref) {
  return AccountNotifier(ref.watch(accountRepositoryProvider));
});