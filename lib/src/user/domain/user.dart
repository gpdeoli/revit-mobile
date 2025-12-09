class SimpleUser {
  const SimpleUser({
    required this.id,
    required this.name,
    required this.nickname,
    this.profilePicUrl,
    required this.since,
  });

  final int id;
  final String name;
  final String nickname;
  final String? profilePicUrl;
  final DateTime since;

  factory SimpleUser.fromJson(Map<String, dynamic> json) {
    return SimpleUser(
      id: json['id'] as int,
      name: json['name'] as String,
      nickname: json['nickname'] as String,
      profilePicUrl: json['profilePicUrl'] as String?,
      since: DateTime.parse(json['since'] as String),
    );
  }
}
