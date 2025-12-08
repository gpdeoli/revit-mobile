class FriendshipRequest {
  const FriendshipRequest({
    required this.id,
    required this.nickname,
    this.profilePicUrl,
  });

  final int id;
  final String nickname;
  final String? profilePicUrl;

  factory FriendshipRequest.fromJson(Map<String, dynamic> json) {
    return FriendshipRequest(
      id: json['id'] as int,
      nickname: json['nickname'] as String,
      profilePicUrl: json['profilePicUrl'] as String?,
    );
  }
}
