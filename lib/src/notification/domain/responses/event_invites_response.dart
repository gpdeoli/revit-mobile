import 'package:revit_mobile/src/notification/domain/event_invite.dart';

class EventInvitesResponse {
  const EventInvitesResponse({
    required this.invites,
    required this.currentPage,
    required this.totalPages,
  });

  final List<EventInvite> invites;
  final int currentPage;
  final int totalPages;

  factory EventInvitesResponse.fromJson(Map<String, dynamic> json) {
    return EventInvitesResponse(
      invites: (json['invites'] as List<dynamic>)
          .map((item) => EventInvite.fromJson(item as Map<String, dynamic>))
          .toList(),
      currentPage: json['currentPage'] as int,
      totalPages: json['totalPages'] as int,
    );
  }
}
