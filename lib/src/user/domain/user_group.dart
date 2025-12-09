class UserGroup {
  const UserGroup({
    required this.groupId,
    required this.groupName,
    this.groupMainPhotoUrl,
  });

  final int groupId;
  final String groupName;
  final String? groupMainPhotoUrl;

  factory UserGroup.fromJson(Map<String, dynamic> json) {
    return UserGroup(
      groupId: json['groupId'] as int,
      groupName: json['groupName'] as String,
      groupMainPhotoUrl: json['groupMainPhotoUrl'] as String?,
    );
  }
}

