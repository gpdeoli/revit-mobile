class EventInvite {
  const EventInvite({
    required this.eventId,
    required this.eventName,
    this.eventPhoto,
    required this.invitedBy,
  });

  final int eventId;
  final String eventName;
  final String? eventPhoto;
  final String invitedBy;

  factory EventInvite.fromJson(Map<String, dynamic> json) {
    return EventInvite(
      eventId: json['eventId'] as int,
      eventName: json['eventName'] as String,
      eventPhoto: json['eventPhoto'] as String?,
      invitedBy: json['invitedBy'] as String,
    );
  }
}
