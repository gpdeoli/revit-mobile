import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/identifiers_check_error.dart';
import 'package:revit_mobile/src/auth/presentation/register/nickname/register_nickname_state.dart';

class RegisterNicknameViewModel extends Notifier<RegisterNicknameState> {
  late final _registerState = ref.read(registerStateProvider);
  late final _authRepository = ref.read(authRepositoryProvider);

  Timer? _debounce;

  @override
  RegisterNicknameState build() {
    ref.onDispose(() => _debounce?.cancel());

    return RegisterNicknameState(
      nickname: _registerState.nickname ?? "",
    );
  }

  void setNickname(String? value) {
    final trimmedValue = value?.trim();
    state = state.copyWith(nickname: trimmedValue);

    final isValid = validateNickname(trimmedValue) == null;
    if (!isValid) {
      state = state.copyWith(isFormValid: false);
      return;
    }
    state = state.copyWith(
      isFormValid: true,
      isChecking: true,
      checkAvailabilityError: null,
    );
    _registerState.nickname = trimmedValue;

    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 600), _checkNicknameAvailability);
  }

  void _checkNicknameAvailability() async {
    final result = await _authRepository.checkNicknameAvailability(
      state.nickname,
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
          checkAvailabilityError: "Nome de usuário já em uso",
        );
      case IdentifiersCheckError.serverErrror:
        state = state.copyWith(
          checkAvailabilityError: "Erro ao contatar o servidor",
        );
      case IdentifiersCheckError.unknown:
        state = state.copyWith(
          checkAvailabilityError: "Ocorreu um erro desconhecido.",
        );
    }
  }

  String? validateNickname(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return "O campo é obrigatório";
    }

    if (trimmedValue.length < 3) {
      return "O campo deve conter ao menos 3 carácteres";
    }

    if (trimmedValue.length > 32) {
      return "O campo deve conter no máximo 32 carácteres";
    }

    return null;
  }
}
