import 'package:revit_mobile/src/user/domain/user_event.dart';
import 'package:revit_mobile/src/user/domain/user_group.dart';
import 'package:revit_mobile/src/user/domain/user_vehicle.dart';

class UserDetails {
  const UserDetails({
    required this.name,
    required this.nickname,
    this.profilePicUrl,
    required this.since,
    required this.vehicles,
    required this.groups,
    required this.events,
    required this.isFriend,
  });

  final String name;
  final String nickname;
  final String? profilePicUrl;
  final DateTime since;
  final List<UserVehicle> vehicles;
  final List<UserGroup> groups;
  final List<UserEvent> events;
  final bool isFriend;

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      name: json['name'] as String,
      nickname: json['nickname'] as String,
      profilePicUrl: json['profilePicUrl'] as String?,
      since: DateTime.parse(json['since'] as String),
      vehicles:
          (json['vehicles'] as List<dynamic>?)
              ?.map(
                (vehicle) =>
                    UserVehicle.fromJson(vehicle as Map<String, dynamic>),
              )
              .toList() ??
          [],
      groups:
          (json['groups'] as List<dynamic>?)
              ?.map(
                (group) => UserGroup.fromJson(group as Map<String, dynamic>),
              )
              .toList() ??
          [],
      events:
          (json['events'] as List<dynamic>?)
              ?.map(
                (event) => UserEvent.fromJson(event as Map<String, dynamic>),
              )
              .toList() ??
          [],
      isFriend: json['isFriend'] as bool? ?? false,
    );
  }
}
