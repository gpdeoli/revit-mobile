class SignUpData {
  const SignUpData({
    this.name = '',
    this.nickname = '',
    this.email = '',
    this.password = '',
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
      "password": password,
      "birthdate": birthdate,
    };
  }

  SignUpData copyWith({
    String? name,
    String? nickname,
    String? email,
    String? password,
    String? birthdate,
  }) {
    return SignUpData(
      name: name ?? this.name,
      nickname: nickname ?? this.nickname,
      email: email ?? this.email,
      password: password ?? this.password,
      birthdate: birthdate,
    );
  }
}
