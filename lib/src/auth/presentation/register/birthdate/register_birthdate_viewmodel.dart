import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_state.dart';

class RegisterBirthdateViewModel extends Notifier<RegisterBirthdateState> {
  late final _registerState = ref.read(registerStateProvider);

  @override
  RegisterBirthdateState build() =>
      RegisterBirthdateState(birthdate: _registerState.birthdate);

  String? validateBirthdate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Insira uma data';
    }

    final regex = RegExp(r'^(\d{2})-(\d{2})-(\d{4})$');

    if (!regex.hasMatch(value)) return "Formato inválido";

    final parts = value.split('-');
    final day = int.tryParse(parts[0]) ?? 0;
    final month = int.tryParse(parts[1]) ?? 0;
    final year = int.tryParse(parts[2]) ?? 0;

    try {
      final parsed = DateTime(year, month, day);
      if (parsed.day != day || parsed.month != month || parsed.year != year) {
        return 'Data inválida';
      }

      if (parsed.isAfter(DateTime.now())) {
        return 'Data inválida';
      }
    } catch (_) {
      return 'Data inválida';
    }

    return null;
  }

  void setBirthdate(String? birthdate) {
    state = state.copyWith(birthdate: birthdate);

    final isFormValid = validateBirthdate(birthdate) == null;
    if (!isFormValid) {
      state = state.copyWith(isFormValid: false);
      return;
    }

    state = state.copyWith(isFormValid: true);
  }
}
