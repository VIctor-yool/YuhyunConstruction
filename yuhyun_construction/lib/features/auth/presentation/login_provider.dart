import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yuhyun_construction/core/constants/app_strings.dart';
import 'package:yuhyun_construction/features/auth/auth_provider.dart';

final loginFormProvider = StateNotifierProvider<LoginFormNotifier, LoginFormState>((ref) {
  return LoginFormNotifier(ref);
});

class LoginFormState {
  const LoginFormState({
    this.email = '',
    this.password = '',
    this.errorMessage,
  });

  final String email;
  final String password;
  final String? errorMessage;
}

class LoginFormNotifier extends StateNotifier<LoginFormState> {
  LoginFormNotifier(this._ref) : super(const LoginFormState());

  final Ref _ref;

  void setEmail(String value) => state = LoginFormState(
        email: value,
        password: state.password,
      );

  void setPassword(String value) => state = LoginFormState(
        email: state.email,
        password: value,
      );

  void clearError() => state = LoginFormState(
        email: state.email,
        password: state.password,
        errorMessage: null,
      );

  Future<bool> submit() async {
    if (state.email.isEmpty) {
      state = LoginFormState(
        email: state.email,
        password: state.password,
        errorMessage: AppStrings.emailRequired,
      );
      return false;
    }
    if (state.password.isEmpty) {
      state = LoginFormState(
        email: state.email,
        password: state.password,
        errorMessage: AppStrings.passwordRequired,
      );
      return false;
    }

    await _ref.read(authStateProvider.notifier).login(state.email, state.password);
    final authState = _ref.read(authStateProvider);

    if (authState.hasError) {
      state = LoginFormState(
        email: state.email,
        password: state.password,
        errorMessage: authState.error?.toString().replaceFirst('Exception: ', '') ?? AppStrings.loginFailed,
      );
      return false;
    }
    return true;
  }
}
