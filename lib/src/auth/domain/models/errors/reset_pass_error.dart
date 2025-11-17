sealed class ResetPassError {
  const ResetPassError();

  factory ResetPassError.invalidToken() => InvalidToken();
  factory ResetPassError.unexistentUser() => UnexistentUser();
  factory ResetPassError.serverError() => ServerError();
  factory ResetPassError.unknown() => Unknown();

  factory ResetPassError.fromJson(Map<String, dynamic> json) {
    if (json["error"].toString().toLowerCase() == "invalid or expired token") {
      return ResetPassError.invalidToken();
    } else if (json["error"].toString().toLowerCase() ==
        "user does not exist") {
      return ResetPassError.unexistentUser();
    }
    return ResetPassError.serverError();
  }
}

class InvalidToken extends ResetPassError {}

class UnexistentUser extends ResetPassError {}

class ServerError extends ResetPassError {}

class Unknown extends ResetPassError {}
