import 'package:revit_mobile/src/group/domain/group.dart';

class GroupMember {
  final int id;
  final String nickname;
  final String? profilePic;
  final MemberType role;

  GroupMember({
    required this.id,
    required this.nickname,
    this.profilePic,
    required this.role,
  });

  factory GroupMember.fromJson(Map<String, dynamic> json) {
    return GroupMember(
      id: json['id'] as int,
      nickname: json['nickname'] as String,
      profilePic: json['profilePicUrl'] as String?,
      role: MemberType.values.firstWhere(
        (e) => e.toString() == 'MemberType.${json['role']}',
      ),
    );
  }
}
