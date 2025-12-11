import 'package:revit_mobile/src/group/domain/friend_in_group.dart';
import 'package:revit_mobile/src/group/domain/upcoming_group_events.dart';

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
    required this.upcomingEvents,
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
  final List<FriendInGroup> friendsInGroup;
  final List<UpcomingGroupEvents> upcomingEvents;
  final int totalMembers;

  factory Group.fromJson(Map<String, dynamic> json) {
    final memberTypeJson = json['memberType'];
    MemberType? memberType;

    if (memberTypeJson != null) {
      try {
        memberType = MemberType.values.firstWhere(
          (e) => e.toString() == 'MemberType.$memberTypeJson',
        );
      } catch (_) {
        // If memberType value doesn't match any enum, return null
        memberType = null;
      }
    }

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
      memberType: memberType,
      friendsInGroup: (json['friendsInGroup'] as List<dynamic>)
          .map((item) => FriendInGroup.fromJson(item as Map<String, dynamic>))
          .toList(),
      upcomingEvents: (json['upcomingEvents'] as List<dynamic>)
          .map(
            (item) =>
                UpcomingGroupEvents.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      totalMembers: json['totalMembers'] as int,
    );
  }
}

enum GroupVisibility { public, private }

enum MemberType { member, admin, owner }
