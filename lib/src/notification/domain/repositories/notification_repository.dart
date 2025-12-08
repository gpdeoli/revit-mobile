import 'package:revit_mobile/src/notification/domain/errors/get_notifications_error.dart';
import 'package:revit_mobile/src/notification/domain/inputs/notification_filters.dart';
import 'package:revit_mobile/src/notification/domain/responses/event_invites_response.dart';
import 'package:revit_mobile/src/notification/domain/responses/friendship_requests_response.dart';
import 'package:revit_mobile/src/notification/domain/responses/group_invites_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class INotificationRepository {
  Future<Result<FriendshipRequestsResponse, GetNotificationsError>>
      fetchFriendshipRequests(NotificationFilters filters);

  Future<Result<GroupInvitesResponse, GetNotificationsError>>
      fetchGroupInvites(NotificationFilters filters);

  Future<Result<EventInvitesResponse, GetNotificationsError>>
      fetchEventInvites(NotificationFilters filters);

  Future<Result<void, GetNotificationsError>> respondToFriendshipRequest(
    int requestId,
    String answer,
  );

  Future<Result<void, GetNotificationsError>> respondToGroupInvite(
    int groupId,
    String answer,
  );

  Future<Result<void, GetNotificationsError>> respondToEventInvite(
    int eventId,
    String answer,
  );
}


