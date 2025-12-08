import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/notification_providers.dart';
import 'package:revit_mobile/src/notification/domain/errors/get_notifications_error.dart';
import 'package:revit_mobile/src/notification/domain/inputs/notification_filters.dart';
import 'package:revit_mobile/src/notification/presentation/notifications_state.dart';

class NotificationsViewModel extends Notifier<NotificationsState> {
  late final _notificationRepository = ref.read(notificationRepositoryProvider);

  @override
  NotificationsState build() {
    Future.microtask(() {
      loadFriendshipRequests();
      loadGroupInvites();
      loadEventInvites();
    });
    return const NotificationsState();
  }

  Future<void> loadFriendshipRequests() async {
    state = state.copyWith(
      isLoadingFriendshipRequests: true,
      errorMessage: null,
    );

    final filters = NotificationFilters(page: 1, limit: 20);

    final result = await _notificationRepository.fetchFriendshipRequests(
      filters,
    );

    result.when(
      success: (response) {
        state = state.copyWith(
          friendshipRequests: response.requests,
          friendshipRequestsPage: response.currentPage,
          friendshipRequestsTotalPages: response.totalPages,
          isLoadingFriendshipRequests: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingFriendshipRequests: false);
        _mapErrorToMessage(err);
      },
    );
  }

  Future<void> loadMoreFriendshipRequests() async {
    if (state.isLoadingMoreFriendshipRequests ||
        state.friendshipRequestsPage >= state.friendshipRequestsTotalPages) {
      return;
    }

    state = state.copyWith(isLoadingMoreFriendshipRequests: true);

    final filters = NotificationFilters(
      page: state.friendshipRequestsPage + 1,
      limit: 20,
    );

    final result = await _notificationRepository.fetchFriendshipRequests(
      filters,
    );

    result.when(
      success: (response) {
        state = state.copyWith(
          friendshipRequests: [
            ...state.friendshipRequests,
            ...response.requests,
          ],
          friendshipRequestsPage: response.currentPage,
          isLoadingMoreFriendshipRequests: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingMoreFriendshipRequests: false);
        _mapErrorToMessage(err);
      },
    );
  }

  Future<void> loadGroupInvites() async {
    state = state.copyWith(isLoadingGroupInvites: true, errorMessage: null);

    final filters = NotificationFilters(page: 1, limit: 20);

    final result = await _notificationRepository.fetchGroupInvites(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          groupInvites: response.invites,
          groupInvitesPage: response.currentPage,
          groupInvitesTotalPages: response.totalPages,
          isLoadingGroupInvites: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingGroupInvites: false);
        _mapErrorToMessage(err);
      },
    );
  }

  Future<void> loadMoreGroupInvites() async {
    if (state.isLoadingMoreGroupInvites ||
        state.groupInvitesPage >= state.groupInvitesTotalPages) {
      return;
    }

    state = state.copyWith(isLoadingMoreGroupInvites: true);

    final filters = NotificationFilters(
      page: state.groupInvitesPage + 1,
      limit: 20,
    );

    final result = await _notificationRepository.fetchGroupInvites(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          groupInvites: [...state.groupInvites, ...response.invites],
          groupInvitesPage: response.currentPage,
          isLoadingMoreGroupInvites: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingMoreGroupInvites: false);
        _mapErrorToMessage(err);
      },
    );
  }

  Future<void> loadEventInvites() async {
    state = state.copyWith(isLoadingEventInvites: true, errorMessage: null);

    final filters = NotificationFilters(page: 1, limit: 20);

    final result = await _notificationRepository.fetchEventInvites(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          eventInvites: response.invites,
          eventInvitesPage: response.currentPage,
          eventInvitesTotalPages: response.totalPages,
          isLoadingEventInvites: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingEventInvites: false);
        _mapErrorToMessage(err);
      },
    );
  }

  Future<void> loadMoreEventInvites() async {
    if (state.isLoadingMoreEventInvites ||
        state.eventInvitesPage >= state.eventInvitesTotalPages) {
      return;
    }

    state = state.copyWith(isLoadingMoreEventInvites: true);

    final filters = NotificationFilters(
      page: state.eventInvitesPage + 1,
      limit: 20,
    );

    final result = await _notificationRepository.fetchEventInvites(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          eventInvites: [...state.eventInvites, ...response.invites],
          eventInvitesPage: response.currentPage,
          isLoadingMoreEventInvites: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingMoreEventInvites: false);
        _mapErrorToMessage(err);
      },
    );
  }

  Future<void> respondToFriendshipRequest(int requestId, bool accept) async {
    final answer = accept ? 'accept' : 'reject';
    final result = await _notificationRepository.respondToFriendshipRequest(
      requestId,
      answer,
    );

    result.when(
      success: (_) {
        state = state.copyWith(
          friendshipRequests: state.friendshipRequests
              .where((r) => r.id != requestId)
              .toList(),
        );
      },
      failure: (err) => _mapErrorToMessage(err),
    );
  }

  Future<void> respondToGroupInvite(int groupId, bool accept) async {
    final answer = accept ? 'accept' : 'reject';
    final result = await _notificationRepository.respondToGroupInvite(
      groupId,
      answer,
    );

    result.when(
      success: (_) {
        state = state.copyWith(
          groupInvites: state.groupInvites
              .where((i) => i.groupId != groupId)
              .toList(),
        );
      },
      failure: (err) => _mapErrorToMessage(err),
    );
  }

  Future<void> respondToEventInvite(int eventId, bool accept) async {
    final answer = accept ? 'accept' : 'reject';
    final result = await _notificationRepository.respondToEventInvite(
      eventId,
      answer,
    );

    result.when(
      success: (_) {
        state = state.copyWith(
          eventInvites: state.eventInvites
              .where((i) => i.eventId != eventId)
              .toList(),
        );
      },
      failure: (err) => _mapErrorToMessage(err),
    );
  }

  void _mapErrorToMessage(GetNotificationsError error) {
    switch (error) {
      case GetNotificationsError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case GetNotificationsError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }
}
