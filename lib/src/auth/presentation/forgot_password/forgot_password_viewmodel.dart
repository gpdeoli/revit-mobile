import 'package:email_validator/email_validator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/auth/domain/models/login_credentials.dart';
import 'package:revit_mobile/src/auth/domain/models/request_reset_pass_credentials.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/auth/presentation/forgot_password/forgot_password_state.dart';

class ForgotPasswordViewModel extends Notifier<ForgotPasswordState> {
  ForgotPasswordViewModel();

  late final IAuthRepository _authRepository = ref.read(authRepositoryProvider);
  late final GoRouter _router = ref.read(routerProvider);

  @override
  ForgotPasswordState build() => ForgotPasswordState();

  bool get isFormValid => state.identifier.isNotEmpty;

  Future<void> requestPasswordReset() async {
    _setLoading(true);
    _setSuccess(false);

    final isEmail = EmailValidator.validate(state.identifier);
    final identifierType = isEmail
        ? IdentifierType.email
        : IdentifierType.nickname;

    final credentials = RequestResetPassCredentials(
      identifier: state.identifier,
      identifierType: identifierType,
    );

    final result = await _authRepository.requestResetPass(credentials);
    _setLoading(false);

    // Sempre retorna success independente do resultado
    result.when(
      success: (_) {
        _setSuccess(true);
      },
      failure: (_) {
        // Mesmo em caso de erro, tratamos como sucesso
        _setSuccess(true);
      },
    );
  }

  void _setLoading(bool value) {
    state = state.copyWith(isLoading: value);
  }

  void _setSuccess(bool value) {
    state = state.copyWith(isSuccess: value);
  }

  void setIdentifier(String? value) {
    final trimmedValue = value?.trim();
    state = state.copyWith(identifier: trimmedValue);
  }

  String? validateIdentifier(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'O email/nome de usuário é obrigatório';
    }
    return null;
  }

  void goBack() => _router.pop();
}

