class AuthTokens {
  final String accessToken;
  final String refreshToken;

  const AuthTokens({required this.accessToken, required this.refreshToken});

  factory AuthTokens.fromJson(Map<String, dynamic> json) {
    final accessToken = json['accessToken'] as String;
    final refreshToken = json['refreshToken'] as String;

    return AuthTokens(accessToken: accessToken, refreshToken: refreshToken);
  }
}
