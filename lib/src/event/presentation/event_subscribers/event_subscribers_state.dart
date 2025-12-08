import 'package:revit_mobile/src/event/domain/errors/get_event_subscribers_error.dart';
import 'package:revit_mobile/src/event/domain/event_subscriber.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_subscribers_filters.dart';

class EventSubscribersState {
  final List<EventSubscriber> subscribers;
  final bool isLoading;
  final bool isLoadingMore;
  final EventSubscribersFilters filters;
  final int totalPages;
  final String? errorMessage;
  final GetEventSubscribersError? loadingMoreError;
  final String? removeSubscriberErrorMessage;

  EventSubscribersState({
    required this.subscribers,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.errorMessage,
    this.loadingMoreError,
    this.filters = const EventSubscribersFilters(),
    this.totalPages = 0,
    this.removeSubscriberErrorMessage,
  });

  EventSubscribersState copyWith({
    List<EventSubscriber>? subscribers,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    EventSubscribersFilters? filters,
    GetEventSubscribersError? loadingMoreError,
    int? totalPages,
    String? removeSubscriberErrorMessage,
  }) {
    return EventSubscribersState(
      subscribers: subscribers ?? this.subscribers,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      filters: filters ?? this.filters,
      loadingMoreError: loadingMoreError ?? this.loadingMoreError,
      errorMessage: errorMessage ?? this.errorMessage,
      totalPages: totalPages ?? this.totalPages,
      removeSubscriberErrorMessage:
          removeSubscriberErrorMessage ?? this.removeSubscriberErrorMessage,
    );
  }
}
