import 'package:revit_mobile/src/event/domain/event_subscriber.dart';

class GetEventSubscribersResponse {
  final List<EventSubscriber> subscribers;
  final int totalPages;
  final int currentPage;

  GetEventSubscribersResponse({
    required this.subscribers,
    required this.totalPages,
    required this.currentPage,
  });

  factory GetEventSubscribersResponse.fromJson(Map<String, dynamic> json) {
    final subscribersJson = json['subscribers'] as List<dynamic>? ?? [];
    final subscribers = subscribersJson
        .map(
          (subscriberJson) =>
              EventSubscriber.fromJson(subscriberJson as Map<String, dynamic>),
        )
        .toList();

    return GetEventSubscribersResponse(
      subscribers: subscribers,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
      currentPage: (json['currentPage'] as num?)?.toInt() ?? 1,
    );
  }
}
