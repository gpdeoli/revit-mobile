class GroupInvite {
  const GroupInvite({
    required this.groupId,
    required this.groupName,
    this.groupMainPhoto,
    required this.invitedBy,
  });

  final int groupId;
  final String groupName;
  final String? groupMainPhoto;
  final String invitedBy;

  factory GroupInvite.fromJson(Map<String, dynamic> json) {
    return GroupInvite(
      groupId: json['groupId'] as int,
      groupName: json['groupName'] as String,
      groupMainPhoto: json['groupMainPhoto'] as String?,
      invitedBy: json['invitedBy'] as String,
    );
  }
}
