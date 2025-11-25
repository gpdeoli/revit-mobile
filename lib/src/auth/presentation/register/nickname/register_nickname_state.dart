class RegisterNicknameState {
  const RegisterNicknameState({
    required this.nickname,
    this.isFormValid = false,
    this.isChecking = false,
    this.checkAvailabilityError,
  });

  final String nickname;
  final bool isFormValid;
  final bool isChecking;
  final String? checkAvailabilityError;

  RegisterNicknameState copyWith({
    String? nickname,
    bool? isFormValid,
    bool? isChecking,
    String? checkAvailabilityError,
  }) {
    return RegisterNicknameState(
      nickname: nickname ?? this.nickname,
      isFormValid: isFormValid ?? this.isFormValid,
      isChecking: isChecking ?? this.isChecking,
      checkAvailabilityError: checkAvailabilityError,
    );
  }
}
