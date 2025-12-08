import 'package:revit_mobile/src/auth/domain/models/auth_tokens.dart';

class LoginResponse {
  final AuthTokens tokens;
  final int id;
  final String? profilePicUrl;
  final String name;
  final String nickname;

  const LoginResponse({
    required this.tokens,
    required this.id,
    this.profilePicUrl,
    required this.name,
    required this.nickname,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      tokens: AuthTokens.fromJson(json),
      id: json['id'] as int,
      profilePicUrl: json['profilePicUrl'] as String?,
      name: json['name'] as String,
      nickname: json['nickname'] as String,
    );
  }
}
