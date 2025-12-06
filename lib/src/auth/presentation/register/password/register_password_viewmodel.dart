import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_state.dart';

class RegisterPasswordViewModel extends Notifier<RegisterPasswordState> {
  late final _registerState = ref.read(registerStateProvider);
  late final _authRepository = ref.read(authRepositoryProvider);

  @override
  RegisterPasswordState build() =>
      RegisterPasswordState(password: _registerState.password ?? '');

  void setPassword(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null) return;

    final isFormValid = validatePassword(trimmedValue) == null;

    _registerState.password = trimmedValue;
    state = state.copyWith(password: trimmedValue, isFormValid: isFormValid);
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'O campo é obrigatório';
    }

    if (value.length < 8) {
      return 'A senha deve conter no mínimo 8 caracteres';
    }

    final upperCaseRegex = RegExp(r'[A-Z]');
    final lowerCaseRegex = RegExp(r'[a-z]');
    if (!upperCaseRegex.hasMatch(value) || !lowerCaseRegex.hasMatch(value)) {
      return 'Obrigatório um caráctere maiúsculo e minúsculo';
    }

    return null;
  }

  void toggleVisibility() {
    state = state.copyWith(isVisible: !state.isVisible);
  }

  void signUp(BuildContext context) async {
    state = state.copyWith(signUpError: '');

    final signUpData = SignUpData(
      birthdate: _registerState.birthdate,
      name: _registerState.name ?? '',
      nickname: _registerState.nickname ?? '',
      email: _registerState.email ?? '',
      password: _registerState.password ?? '',
    );

    final result = await _authRepository.signUp(signUpData);

    result.when(
      success: (_) => context.goNamed(Routes.login),
      failure: _checkError,
    );
  }

  void _checkError(SignUpError signUpError) {
    switch (signUpError) {
      case ConflictError(details: _):
        if (signUpError.details.nickname != null) {
          state = state.copyWith(
            signUpError: 'O nome de usuário escolhido já está em uso',
          );
        }
        if (signUpError.details.email != null) {
          state = state.copyWith(
            signUpError: 'O email informado já está em uso',
          );
        }
      case ServerError():
        state = state.copyWith(signUpError: 'Erro ao contatar o servidor');
      case Unknown():
        state = state.copyWith(
          signUpError: 'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
    }
  }
}
