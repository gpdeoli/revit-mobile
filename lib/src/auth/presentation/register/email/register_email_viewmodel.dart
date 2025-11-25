import 'dart:async';

import 'package:email_validator/email_validator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/identifiers_check_error.dart';
import 'package:revit_mobile/src/auth/presentation/register/email/register_email_state.dart';

class RegisterEmailViewmodel extends Notifier<RegisterEmailState> {
  late final _registerState = ref.read(registerStateProvider);
  late final _authRepository = ref.read(authRepositoryProvider);

  Timer? _debounce;

  @override
  RegisterEmailState build() {
    ref.onDispose(() => _debounce?.cancel());

    return RegisterEmailState(
      email: _registerState.email ?? "",
    );
  }

  void setEmail(String? value) {
    final trimmedValue = value?.trim();
    state = state.copyWith(email: trimmedValue);

    final isValid = validateEmail(trimmedValue) == null;
    if (!isValid) {
      state = state.copyWith(isFormValid: false);
      return;
    }
    state = state.copyWith(
      isFormValid: true,
      isChecking: true,
      availabilityError: null,
    );
    _registerState.email = trimmedValue;

    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 600), _checkEmailAvailability);
  }

  void _checkEmailAvailability() async {
    final result = await _authRepository.checkEmailAvailability(
      state.email,
    );

    result.when(
      success: (_) => state = state.copyWith(isChecking: false),
      failure: _setAvailabilityError,
    );
  }

  void _setAvailabilityError(IdentifiersCheckError err) {
    state = state.copyWith(isChecking: false, isFormValid: false);

    switch (err) {
      case IdentifiersCheckError.conflict:
        state = state.copyWith(
          availabilityError: "Email já em uso",
        );
      case IdentifiersCheckError.serverErrror:
        state = state.copyWith(
          availabilityError: "Erro ao contatar o servidor",
        );
      case IdentifiersCheckError.unknown:
        state = state.copyWith(
          availabilityError: "Ocorreu um erro desconhecido.",
        );
    }
  }

  String? validateEmail(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return "O campo é obrigatório";
    }

    if (!EmailValidator.validate(trimmedValue)) {
      return "Email inválido";
    }

    return null;
  }
}