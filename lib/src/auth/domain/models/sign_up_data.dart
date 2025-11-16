class SignUpData {
  const SignUpData({
    required this.name,
    required this.nickname,
    required this.email,
    required this.password,
    this.birthdate,
  });

  final String name;
  final String nickname;
  final String email;
  final String password;
  final String? birthdate;

  Map<String, String?> toJson() {
    return {
      "name": name,
      "nickname": nickname,
      "email": email,
      "password": email,
      "birthdate": birthdate,
    };
  }
}
