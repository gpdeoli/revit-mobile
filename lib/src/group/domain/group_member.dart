class GroupMember {
  const GroupMember({required this.nickname, this.profilePic});

  final String nickname;
  final String? profilePic;

  factory GroupMember.fromJson(Map<String, dynamic> json) {
    return GroupMember(
      nickname: json['nickname'] as String,
      profilePic: json['profilePic'] as String?,
    );
  }
}
