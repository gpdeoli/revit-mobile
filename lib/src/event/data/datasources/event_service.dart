import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/event/data/models/confirm_event_photo.dart';
import 'package:revit_mobile/src/event/data/models/created_event_response.dart';
import 'package:revit_mobile/src/event/domain/inputs/create_event_data.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_filters.dart';
import 'package:revit_mobile/src/event/domain/responses/get_events_response.dart';

class EventService {
  const EventService(this._apiClient);

  final ApiClient _apiClient;

  Future<GetEventsResponse> fetchEvents(EventFilters filters) async {
    final response = await _apiClient.get(
      '/event',
      fromJson: (json) => GetEventsResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<void> subscribeToEvent(int eventId) async {
    await _apiClient.post(
      '/event/$eventId/subscriber',
      body: null,
      fromJson: (_) => null,
    );
  }

  Future<CreatedEventResponse> createEvent(CreateEventData data) async {
    final response = await _apiClient.post(
      '/event',
      body: data.toJson(),
      fromJson: (json) => CreatedEventResponse.fromJson(json),
    );

    return response.data;
  }

  Future<void> confirmEventPhoto(ConfirmEventPhoto data) async {
    await _apiClient.patch(
      '/event/photo/${data.eventId}',
      body: data.toJson(),
      fromJson: (_) => null,
    );
  }
}
