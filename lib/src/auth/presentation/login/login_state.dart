import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';

class LoginState {
  const LoginState({
    this.identifier = '',
    this.password = '',
    this.isLoading = false,
    this.passVisible = false,
    this.loginError,
  });

  final String identifier;
  final String password;

  final bool isLoading;
  final bool passVisible;
  final LoginErrors? loginError;

  bool get isFormValid => identifier.isNotEmpty && password.isNotEmpty;

  LoginState copyWith({
    String? identifier,
    String? password,
    bool? isLoading,
    bool? passVisible,
    LoginErrors? loginError,
  }) {
    return LoginState(
      identifier: identifier ?? this.identifier,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      passVisible: passVisible ?? this.passVisible,
      loginError: loginError,
    );
  }
}
