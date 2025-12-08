import 'package:revit_mobile/src/group/domain/group.dart';

class EventSubscriber {
  final int id;
  final String nickname;
  final String? profilePic;
  final MemberType? role;

  EventSubscriber({
    required this.id,
    required this.nickname,
    this.profilePic,
    this.role,
  });

  factory EventSubscriber.fromJson(Map<String, dynamic> json) {
    return EventSubscriber(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nickname: json['nickname'] as String? ?? '',
      profilePic: json['profilePicUrl'] as String?,
      role: json['role'] != null
          ? MemberType.values.firstWhere(
              (e) => e.toString() == 'MemberType.${json['role']}',
              orElse: () => MemberType.member,
            )
          : null,
    );
  }
}
