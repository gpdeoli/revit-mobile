class RouteInviteUser {
  final int id;
  final String nickname;
  final String? profilePic;

  const RouteInviteUser({
    required this.id,
    required this.nickname,
    this.profilePic,
  });

  factory RouteInviteUser.fromJson(Map<String, dynamic> json) {
    return RouteInviteUser(
      id: json['id'] as int,
      nickname: json['nickname'] as String,
      profilePic: json['profilePic'] as String?,
    );
  }
}
