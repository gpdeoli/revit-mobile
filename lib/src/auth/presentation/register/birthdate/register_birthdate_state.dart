class RegisterBirthdateState {
  const RegisterBirthdateState({this.birthdate = '', this.isFormValid = false});

  final String? birthdate;
  final bool isFormValid;

  RegisterBirthdateState copyWith({String? birthdate, bool? isFormValid}) {
    return RegisterBirthdateState(
      birthdate: birthdate,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}
