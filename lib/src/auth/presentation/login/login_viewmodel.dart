import 'package:email_validator/email_validator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/login_credentials.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_state.dart';

class LoginViewModel extends Notifier<LoginState> {
  LoginViewModel();

  late final IAuthRepository _authRepository = ref.read(authRepositoryProvider);
  late final GoRouter _router = ref.read(routerProvider);

  @override
  LoginState build() => LoginState();

  bool get isFormValid =>
      state.identifier.isNotEmpty && state.password.isNotEmpty;

  Future<void> login() async {
    _setLoading(true);
    _setLoginError(null);

    final isEmail = EmailValidator.validate(state.identifier);
    final identifierType = isEmail
        ? IdentifierType.email
        : IdentifierType.nickname;

    final loginCredentials = LoginCredentials(
      identifierType: identifierType,
      identifier: state.identifier,
      password: state.password,
    );

    final result = await _authRepository.login(loginCredentials);
    _setLoading(false);

    result.when(
      success: (_) => _router.goNamed(Routes.maps),
      failure: (error) => _setLoginError(error),
    );
  }

  void _setLoading(bool value) {
    state = state.copyWith(isLoading: value);
  }

  void _setLoginError(LoginErrors? error) {
    state = state.copyWith(loginError: error);
  }

  void setIdentifier(String? value) {
    final trimmedValue = value?.trim();

    state = state.copyWith(identifier: trimmedValue);
  }

  void setPassword(String? value) {
    final trimmedValue = value?.trim();

    state = state.copyWith(password: trimmedValue);
  }

  void setPassVisiblity() {
    state = state.copyWith(passVisible: !state.passVisible);
  }

  String? validatePassword(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'A senha é obrigatória';
    }
    return null;
  }

  String? validateIdentifier(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'O identificador é obrigatório';
    }
    return null;
  }

  void goToRegister() => _router.pushNamed(Routes.registerName);

  void goToForgotPassword() => _router.pushNamed(Routes.forgotPassword);
}
