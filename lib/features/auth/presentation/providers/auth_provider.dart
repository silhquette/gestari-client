
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/auth/data/repositories/auth_repository.dart';

/// == State ==
/// Holds authentication state information such as loading status, user data, and error messages.
class AuthState {
  final bool isLoading;
  final bool? isSuccess;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.isSuccess,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isSuccess,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
    );
  }
}

/// == Notifier ==
/// Manages authentication state and handles login logic.
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository repository;

  AuthNotifier(this.repository) : super(AuthState());

  Future<void> login(String username, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await repository.login(username, password);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString(), isSuccess: false);
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      await repository.logout();
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString(), isSuccess: false);
    }
  }

  void resetState() {
    state = state.copyWith(error: null, isSuccess: null);
  }
}

/// == Provider ==
/// Provides an instance of AuthNotifier to manage authentication state.
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});