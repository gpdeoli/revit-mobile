import 'package:revit_mobile/src/notification/domain/event_invite.dart';
import 'package:revit_mobile/src/notification/domain/friendship_request.dart';
import 'package:revit_mobile/src/notification/domain/group_invite.dart';

class NotificationsState {
  const NotificationsState({
    this.friendshipRequests = const [],
    this.groupInvites = const [],
    this.eventInvites = const [],
    this.friendshipRequestsPage = 1,
    this.groupInvitesPage = 1,
    this.eventInvitesPage = 1,
    this.friendshipRequestsTotalPages = 1,
    this.groupInvitesTotalPages = 1,
    this.eventInvitesTotalPages = 1,
    this.isLoadingFriendshipRequests = false,
    this.isLoadingGroupInvites = false,
    this.isLoadingEventInvites = false,
    this.isLoadingMoreFriendshipRequests = false,
    this.isLoadingMoreGroupInvites = false,
    this.isLoadingMoreEventInvites = false,
    this.errorMessage,
  });

  final List<FriendshipRequest> friendshipRequests;
  final List<GroupInvite> groupInvites;
  final List<EventInvite> eventInvites;
  final int friendshipRequestsPage;
  final int groupInvitesPage;
  final int eventInvitesPage;
  final int friendshipRequestsTotalPages;
  final int groupInvitesTotalPages;
  final int eventInvitesTotalPages;
  final bool isLoadingFriendshipRequests;
  final bool isLoadingGroupInvites;
  final bool isLoadingEventInvites;
  final bool isLoadingMoreFriendshipRequests;
  final bool isLoadingMoreGroupInvites;
  final bool isLoadingMoreEventInvites;
  final String? errorMessage;

  NotificationsState copyWith({
    List<FriendshipRequest>? friendshipRequests,
    List<GroupInvite>? groupInvites,
    List<EventInvite>? eventInvites,
    int? friendshipRequestsPage,
    int? groupInvitesPage,
    int? eventInvitesPage,
    int? friendshipRequestsTotalPages,
    int? groupInvitesTotalPages,
    int? eventInvitesTotalPages,
    bool? isLoadingFriendshipRequests,
    bool? isLoadingGroupInvites,
    bool? isLoadingEventInvites,
    bool? isLoadingMoreFriendshipRequests,
    bool? isLoadingMoreGroupInvites,
    bool? isLoadingMoreEventInvites,
    String? errorMessage,
  }) {
    return NotificationsState(
      friendshipRequests: friendshipRequests ?? this.friendshipRequests,
      groupInvites: groupInvites ?? this.groupInvites,
      eventInvites: eventInvites ?? this.eventInvites,
      friendshipRequestsPage:
          friendshipRequestsPage ?? this.friendshipRequestsPage,
      groupInvitesPage: groupInvitesPage ?? this.groupInvitesPage,
      eventInvitesPage: eventInvitesPage ?? this.eventInvitesPage,
      friendshipRequestsTotalPages:
          friendshipRequestsTotalPages ?? this.friendshipRequestsTotalPages,
      groupInvitesTotalPages:
          groupInvitesTotalPages ?? this.groupInvitesTotalPages,
      eventInvitesTotalPages:
          eventInvitesTotalPages ?? this.eventInvitesTotalPages,
      isLoadingFriendshipRequests:
          isLoadingFriendshipRequests ?? this.isLoadingFriendshipRequests,
      isLoadingGroupInvites:
          isLoadingGroupInvites ?? this.isLoadingGroupInvites,
      isLoadingEventInvites:
          isLoadingEventInvites ?? this.isLoadingEventInvites,
      isLoadingMoreFriendshipRequests:
          isLoadingMoreFriendshipRequests ??
          this.isLoadingMoreFriendshipRequests,
      isLoadingMoreGroupInvites:
          isLoadingMoreGroupInvites ?? this.isLoadingMoreGroupInvites,
      isLoadingMoreEventInvites:
          isLoadingMoreEventInvites ?? this.isLoadingMoreEventInvites,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
