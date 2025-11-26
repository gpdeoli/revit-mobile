class RegisterPasswordState {
  const RegisterPasswordState({
    this.password = '',
    this.isFormValid = false,
    this.isVisible = false,
    this.isLoading = false,
    this.signUpError,
  });

  final String password;
  final bool isFormValid;
  final bool isVisible;
  final bool isLoading;
  final String? signUpError;

  RegisterPasswordState copyWith({
    String? password,
    bool? isFormValid,
    bool? isVisible,
    bool? isLoading,
    String signUpError = '',
  }) {
    return RegisterPasswordState(
      password: password ?? this.password,
      isFormValid: isFormValid ?? this.isFormValid,
      isVisible: isVisible ?? this.isVisible,
      isLoading: isLoading ?? this.isLoading,
      signUpError: signUpError.isEmpty ? null : signUpError,
    );
  }
}
