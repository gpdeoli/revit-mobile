import 'package:revit_mobile/src/event/domain/event.dart';

class GetEventsResponse {
  const GetEventsResponse({
    required this.events,
    required this.currentPage,
    required this.totalPages,
  });

  final List<Event> events;
  final int currentPage;
  final int totalPages;

  factory GetEventsResponse.fromJson(Map<String, dynamic> json) {
    final eventsJson = json['events'] as List<dynamic>? ?? [];
    final events = eventsJson
        .map((eventJson) => Event.fromJson(eventJson as Map<String, dynamic>))
        .toList();

    return GetEventsResponse(
      events: events,
      currentPage: (json['currentPage'] as num?)?.toInt() ?? 1,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
    );
  }
}
