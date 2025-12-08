import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_filters.dart';

class EventsState {
  const EventsState({
    this.events = const [],
    this.filters = const EventFilters(),
    this.isLoading = false,
    this.isLoadingMore = false,
    this.totalPages = 1,
    this.errorMessage,
    this.canceledEvents = const {},
    this.suggestedCities = const [],
  });

  final List<Event> events;
  final int totalPages;
  final EventFilters filters;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;
  final Map<int, bool> canceledEvents;
  final List<City> suggestedCities;

  EventsState copyWith({
    List<Event>? events,
    EventFilters? filters,
    bool? isLoading,
    int? totalPages,
    bool? isLoadingMore,
    String? errorMessage,
    Map<int, bool>? canceledEvents,
    List<City>? suggestedCities,
  }) {
    return EventsState(
      events: events ?? this.events,
      filters: filters ?? this.filters,
      isLoading: isLoading ?? this.isLoading,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage ?? this.errorMessage,
      canceledEvents: canceledEvents ?? this.canceledEvents,
      suggestedCities: suggestedCities ?? this.suggestedCities,
    );
  }

  bool isEventCanceled(int eventId) {
    return canceledEvents[eventId] ?? false;
  }
}
