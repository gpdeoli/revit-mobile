import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/notification/domain/inputs/notification_filters.dart';
import 'package:revit_mobile/src/notification/domain/responses/event_invites_response.dart';
import 'package:revit_mobile/src/notification/domain/responses/friendship_requests_response.dart';
import 'package:revit_mobile/src/notification/domain/responses/group_invites_response.dart';

class NotificationService {
  const NotificationService(this._apiClient);

  final ApiClient _apiClient;

  Future<FriendshipRequestsResponse> fetchFriendshipRequests(
    NotificationFilters filters,
  ) async {
    final response = await _apiClient.get(
      '/user/friendship/requests',
      fromJson: (json) => FriendshipRequestsResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<GroupInvitesResponse> fetchGroupInvites(
    NotificationFilters filters,
  ) async {
    final response = await _apiClient.get(
      '/group/invite',
      fromJson: (json) => GroupInvitesResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<EventInvitesResponse> fetchEventInvites(
    NotificationFilters filters,
  ) async {
    final response = await _apiClient.get(
      '/event/invite',
      fromJson: (json) => EventInvitesResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<void> respondToFriendshipRequest(
    int requesterId,
    String answer,
  ) async {
    await _apiClient.patch(
      '/user/friendship/$requesterId',
      body: {'answer': answer},
      fromJson: (_) => null,
    );
  }

  Future<void> respondToGroupInvite(int groupId, String answer) async {
    await _apiClient.patch(
      '/group/$groupId/invite',
      body: {'answer': answer},
      fromJson: (_) => null,
    );
  }

  Future<void> respondToEventInvite(int eventId, String answer) async {
    await _apiClient.patch(
      '/event/$eventId/invite',
      body: {'answer': answer},
      fromJson: (_) => null,
    );
  }
}
