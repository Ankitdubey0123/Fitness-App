// lib/viewmodels/signup_viewmodel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../repositories/signup_repo.dart';

/// State class for signup
class SignUpState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  SignUpState({this.isLoading = false, this.error, this.isSuccess = false});

  SignUpState copyWith({bool? isLoading, String? error, bool? isSuccess}) {
    return SignUpState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

/// ViewModel for signup
class SignUpViewModel extends StateNotifier<SignUpState> {
  final AuthRepository _repository;

  SignUpViewModel(this._repository) : super(SignUpState());

  Future<void> signUp(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _repository.signUp(email: email, password: password);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

/// Providers
final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository());

final signUpViewModelProvider =
StateNotifierProvider<SignUpViewModel, SignUpState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return SignUpViewModel(repo);
});
