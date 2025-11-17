class LoginCredentials {
  LoginCredentials({
    required this.identifierType,
    required this.identifier,
    required this.password,
  });

  final IdentifierType identifierType;
  final String identifier;
  final String password;

  Map<String, String> toJson() {
    return {
      "identifierType": identifierType.name,
      "identifier": identifier,
      "password": password,
    };
  }
}

enum IdentifierType { email, nickname }
