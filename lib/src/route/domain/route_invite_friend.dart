class RouteInviteFriend {
  final int friendId;
  final String nickname;
  final String? profilePic;

  const RouteInviteFriend({
    required this.friendId,
    required this.nickname,
    this.profilePic,
  });

  factory RouteInviteFriend.fromJson(Map<String, dynamic> json) {
    return RouteInviteFriend(
      friendId: json['friendId'] as int,
      nickname: json['nickname'] as String,
      profilePic: json['profilePic'] as String?,
    );
  }
}


