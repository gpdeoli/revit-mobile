class FriendInGroup {
  const FriendInGroup({required this.nickname, this.profilePic});

  final String nickname;
  final String? profilePic;

  factory FriendInGroup.fromJson(Map<String, dynamic> json) {
    return FriendInGroup(
      nickname: json['nickname'] as String,
      profilePic: json['profilePic'] as String?,
    );
  }
}
