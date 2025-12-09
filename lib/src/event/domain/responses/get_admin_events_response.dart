class GetAdminEventsResponse {
  final List<AdminEvent> events;
  final int totalPages;
  final int currentPage;

  GetAdminEventsResponse({
    required this.events,
    required this.totalPages,
    required this.currentPage,
  });

  factory GetAdminEventsResponse.fromJson(Map<String, dynamic> json) {
    final eventsJson = json['events'] as List<dynamic>;
    final events = eventsJson
        .map(
          (eventJson) => AdminEvent.fromJson(eventJson as Map<String, dynamic>),
        )
        .toList();

    return GetAdminEventsResponse(
      events: events,
      totalPages: json['totalPages'] as int,
      currentPage: json['currentPage'] as int,
    );
  }
}

class AdminEvent {
  final int id;
  final String name;
  final DateTime date;

  AdminEvent({
    required this.id,
    required this.name,
    required this.date,
  });

  factory AdminEvent.fromJson(Map<String, dynamic> json) {
    return AdminEvent(
      id: json['id'] as int,
      name: json['name'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }
}

