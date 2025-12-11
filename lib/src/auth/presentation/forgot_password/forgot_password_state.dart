class ForgotPasswordState {
  const ForgotPasswordState({
    this.identifier = '',
    this.isLoading = false,
    this.isSuccess = false,
  });

  final String identifier;
  final bool isLoading;
  final bool isSuccess;

  bool get isFormValid => identifier.isNotEmpty;

  ForgotPasswordState copyWith({
    String? identifier,
    bool? isLoading,
    bool? isSuccess,
  }) {
    return ForgotPasswordState(
      identifier: identifier ?? this.identifier,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

