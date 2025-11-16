class AuthTokensData {
  final String accessToken;
  final String refreshToken;

  const AuthTokensData({required this.accessToken, required this.refreshToken});

  factory AuthTokensData.fromJson(Map<String, dynamic> json) {
    return AuthTokensData(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }
}
