class EventFriendSubscriber {
  const EventFriendSubscriber({
    required this.id,
    required this.nickname,
    required this.profilePic,
  });

  final int id;
  final String nickname;
  final String? profilePic;

  factory EventFriendSubscriber.fromJson(Map<String, dynamic> json) {
    return EventFriendSubscriber(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nickname: json['nickname'] as String? ?? '',
      profilePic: json['profilePic'] as String?,
    );
  }
}
