// Make sure this import is exactly this
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../repositories/auth_repo.dart';


// Provider declaration
final authViewModelProvider =
StateNotifierProvider<AuthViewModel, AsyncValue<User?>>(
      (ref) => AuthViewModel(AuthRepo()),
);

// ViewModel class
class AuthViewModel extends StateNotifier<AsyncValue<User?>> {
  final IAuthRepository _repository;

  AuthViewModel(this._repository) : super(const AsyncValue.loading()) {
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    final user = _repository.getCurrentUser();
    state = AsyncValue.data(user);
  }

  Future<void> login(String email, String password) async {
    try {
      state = const AsyncValue.loading();
      final user = await _repository.login(email, password);
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }

  }


  Future<void> logout() async {
    await _repository.logout();
    state = AsyncValue.data(null);
  }
}
