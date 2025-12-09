import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/event/data/models/confirm_event_photo.dart';
import 'package:revit_mobile/src/event/data/models/created_event_response.dart';
import 'package:revit_mobile/src/event/domain/inputs/create_event_data.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_filters.dart';
import 'package:revit_mobile/src/event/domain/responses/get_admin_events_response.dart';
import 'package:revit_mobile/src/event/domain/responses/get_event_subscribers_response.dart';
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

  Future<void> unsubscribeFromEvent(int eventId) async {
    await _apiClient.delete(
      '/event/$eventId/subscriber',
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

  Future<GetEventSubscribersResponse> fetchEventSubscribers(
    int eventId,
    Map<String, dynamic> queryParams,
  ) async {
    final response = await _apiClient.get(
      '/event/$eventId/subscriber',
      fromJson: (json) => GetEventSubscribersResponse.fromJson(json),
      queryParameters: queryParams,
    );

    return response.data;
  }

  Future<void> removeEventSubscriber(int eventId, int subscriberId) async {
    await _apiClient.delete(
      '/event/$eventId/subscriber/$subscriberId',
      fromJson: (_) => null,
    );
  }

  Future<void> cancelEvent(int eventId) async {
    await _apiClient.delete('/event/$eventId', fromJson: (_) => null);
  }

  Future<GetAdminEventsResponse> fetchAdminEvents({
    String? name,
    int limit = 10,
    int page = 1,
  }) async {
    final queryParams = <String, dynamic>{
      'limit': limit.toString(),
      'page': page.toString(),
    };
    if (name != null && name.isNotEmpty) {
      queryParams['name'] = name;
    }

    final response = await _apiClient.get(
      '/event/admin',
      fromJson: (json) => GetAdminEventsResponse.fromJson(json),
      queryParameters: queryParams,
    );

    return response.data;
  }

  Future<void> inviteUserToEvent(int eventId, int inviteId) async {
    await _apiClient.post(
      '/event/$eventId/invite/$inviteId',
      body: null,
      fromJson: (_) => null,
    );
  }
}
