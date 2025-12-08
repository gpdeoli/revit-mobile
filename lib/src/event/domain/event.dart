import 'package:revit_mobile/src/event/domain/event_address.dart';
import 'package:revit_mobile/src/event/domain/event_coordinates.dart';
import 'package:revit_mobile/src/event/domain/event_friend_subscriber.dart';
import 'package:revit_mobile/src/event/domain/event_group.dart';
import 'package:revit_mobile/src/event/domain/event_host.dart';
import 'package:revit_mobile/src/group/domain/group.dart';

class Event {
  const Event({
    required this.id,
    required this.name,
    required this.description,
    required this.date,
    required this.visibility,
    required this.photo,
    required this.subscriberCount,
    required this.address,
    required this.coordinates,
    this.group,
    this.memberRole,
    required this.friendsSubscribers,
    this.host,
  });

  final int id;
  final String name;
  final String description;
  final DateTime date;
  final EventVisibility visibility;
  final String? photo;
  final int subscriberCount;
  final EventAddress address;
  final EventCoordinates coordinates;
  final EventGroup? group;
  final MemberType? memberRole;
  final List<EventFriendSubscriber> friendsSubscribers;
  final EventHost? host;

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      date: DateTime.parse(
        json['date'] as String? ?? DateTime.now().toIso8601String(),
      ),
      visibility: EventVisibility.values.firstWhere(
        (e) => e.toString() == 'EventVisibility.${json['visibility']}',
        orElse: () => EventVisibility.public,
      ),
      photo: json['photo'] as String?,
      subscriberCount: (json['subscribersCount'] as int),
      address: EventAddress.fromJson(
        json['address'] as Map<String, dynamic>? ?? {},
      ),
      coordinates: EventCoordinates.fromJson(
        json['coordinates'] as Map<String, dynamic>? ?? {},
      ),
      group: json['group'] != null
          ? EventGroup.fromJson(json['group'] as Map<String, dynamic>)
          : null,
      memberRole: json['memberRole'] != null
          ? MemberType.values.firstWhere(
              (e) => e.toString() == 'MemberType.${json['memberRole']}',
              orElse: () => MemberType.member,
            )
          : null,
      friendsSubscribers:
          (json['friendsSubscribers'] as List<dynamic>?)
              ?.map(
                (item) => EventFriendSubscriber.fromJson(
                  item as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      host: json['host'] != null
          ? EventHost.fromJson(json['host'] as Map<String, dynamic>)
          : null,
    );
  }
}

enum EventVisibility { public, private }
