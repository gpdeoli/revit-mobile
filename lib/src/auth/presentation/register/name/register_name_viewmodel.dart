import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';

class RegisterNameViewModel extends Notifier<String?> {
  RegisterNameViewModel();

  late final _registerState = ref.read(registerStateProvider);

  @override
  String? build() {
    return _registerState.name;
  }

  void setName(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue != null) {
      state = trimmedValue;
    }
  }

  String? validateName(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'O campo é obrigatório';
    }

    return null;
  }

  void nextPage(VoidCallback redirect) {
    _registerState.name = state;
    redirect();
  }
}
