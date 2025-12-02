import 'package:revit_mobile/src/group/domain/group_member.dart';

class Group {
  const Group({
    required this.id,
    required this.name,
    required this.description,
    this.mainPhoto,
    this.banner,
    required this.createdAt,
    required this.visibility,
    required this.city,
    required this.state,
    required this.memberType,
    required this.friendsInGroup,
    required this.totalMembers,
  });

  final int id;
  final String name;
  final String description;
  final String? mainPhoto;
  final String? banner;
  final String createdAt;
  final GroupVisibility visibility;
  final String city;
  final String state;
  final MemberType? memberType;
  final List<GroupMember> friendsInGroup;
  final int totalMembers;

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      mainPhoto: json['mainPhoto'] as String?,
      banner: json['banner'] as String?,
      createdAt: json['createdAt'] as String,
      visibility: GroupVisibility.values.firstWhere(
        (e) => e.toString() == 'GroupVisibility.${json['visibility']}',
      ),
      city: json['city'] as String,
      state: json['state'] as String,
      memberType: MemberType.values.firstWhere(
        (e) => e.toString() == 'MemberType.${json['memberType']}',
      ),
      friendsInGroup: (json['friendsInGroup'] as List<dynamic>)
          .map((item) => GroupMember.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalMembers: json['totalMembers'] as int,
    );
  }
}

enum GroupVisibility { public, private }

enum MemberType { member, admin, owner }
