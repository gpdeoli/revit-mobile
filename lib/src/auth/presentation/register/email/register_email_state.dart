class RegisterEmailState {
  const RegisterEmailState({
    required this.email,
    this.isFormValid = false,
    this.isChecking = false,
    this.availabilityError,
  });

  final String email;
  final bool isFormValid;
  final bool isChecking;
  final String? availabilityError;

  RegisterEmailState copyWith({
    String? email,
    bool? isFormValid,
    bool? isChecking,
    String? availabilityError,
  }) {
    return RegisterEmailState(
      email: email ?? this.email,
      isFormValid: isFormValid ?? this.isFormValid,
      isChecking: isChecking ?? this.isChecking,
      availabilityError: availabilityError,
    );
  }
}
