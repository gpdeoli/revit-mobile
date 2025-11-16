sealed class SignUpError {
  const SignUpError();

  factory SignUpError.conflict({required ConflictErrorDetails details}) {
    return ConflictError(details: details);
  }
  factory SignUpError.serverError() => ServerError();
  factory SignUpError.unknown() => Unknown();
}

class ConflictError extends SignUpError {
  final ConflictErrorDetails details;

  const ConflictError({required this.details});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConflictError && other.details == details;
  }

  factory ConflictError.fromJson(Map<String, dynamic> json) {
    return ConflictError(
      details: ConflictErrorDetails.fromJson(
        json['errors'] as Map<String, dynamic>,
      ),
    );
  }

  @override
  int get hashCode => details.hashCode;
}

class ServerError extends SignUpError {
  const ServerError();
}

class Unknown extends SignUpError {
  const Unknown();
}

class ConflictErrorDetails {
  final String? nickname;
  final String? email;

  const ConflictErrorDetails({this.nickname, this.email});

  factory ConflictErrorDetails.fromJson(Map<String, dynamic> json) {
    return ConflictErrorDetails(
      nickname: json['nickname'] as String?,
      email: json['email'] as String?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConflictErrorDetails &&
        other.nickname == nickname &&
        other.email == email;
  }

  @override
  int get hashCode => nickname.hashCode ^ email.hashCode;
}
