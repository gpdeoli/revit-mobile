import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/notification/data/datasources/notification_service.dart';
import 'package:revit_mobile/src/notification/domain/errors/get_notifications_error.dart';
import 'package:revit_mobile/src/notification/domain/inputs/notification_filters.dart';
import 'package:revit_mobile/src/notification/domain/repositories/notification_repository.dart';
import 'package:revit_mobile/src/notification/domain/responses/event_invites_response.dart';
import 'package:revit_mobile/src/notification/domain/responses/friendship_requests_response.dart';
import 'package:revit_mobile/src/notification/domain/responses/group_invites_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteNotificationRepository implements INotificationRepository {
  const RemoteNotificationRepository(this._notificationService);

  final NotificationService _notificationService;

  @override
  Future<Result<FriendshipRequestsResponse, GetNotificationsError>>
  fetchFriendshipRequests(NotificationFilters filters) async {
    try {
      final response = await _notificationService.fetchFriendshipRequests(
        filters,
      );
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(GetNotificationsError.serverError);
    } catch (_) {
      return Result.failure(GetNotificationsError.unknown);
    }
  }

  @override
  Future<Result<GroupInvitesResponse, GetNotificationsError>> fetchGroupInvites(
    NotificationFilters filters,
  ) async {
    try {
      final response = await _notificationService.fetchGroupInvites(filters);
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(GetNotificationsError.serverError);
    } catch (_) {
      return Result.failure(GetNotificationsError.unknown);
    }
  }

  @override
  Future<Result<EventInvitesResponse, GetNotificationsError>> fetchEventInvites(
    NotificationFilters filters,
  ) async {
    try {
      final response = await _notificationService.fetchEventInvites(filters);
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(GetNotificationsError.serverError);
    } catch (_) {
      return Result.failure(GetNotificationsError.unknown);
    }
  }

  @override
  Future<Result<void, GetNotificationsError>> respondToFriendshipRequest(
    int requestId,
    String answer,
  ) async {
    try {
      await _notificationService.respondToFriendshipRequest(requestId, answer);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(GetNotificationsError.serverError);
    } catch (_) {
      return Result.failure(GetNotificationsError.unknown);
    }
  }

  @override
  Future<Result<void, GetNotificationsError>> respondToGroupInvite(
    int groupId,
    String answer,
  ) async {
    try {
      await _notificationService.respondToGroupInvite(groupId, answer);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(GetNotificationsError.serverError);
    } catch (_) {
      return Result.failure(GetNotificationsError.unknown);
    }
  }

  @override
  Future<Result<void, GetNotificationsError>> respondToEventInvite(
    int eventId,
    String answer,
  ) async {
    try {
      await _notificationService.respondToEventInvite(eventId, answer);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(GetNotificationsError.serverError);
    } catch (_) {
      return Result.failure(GetNotificationsError.unknown);
    }
  }
}
