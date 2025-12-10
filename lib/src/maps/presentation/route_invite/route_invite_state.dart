import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/maps/domain/route_invite_user.dart';

class RouteInviteState {
  const RouteInviteState({
    this.users = const [],
    this.filters = const RouteInviteFilters(),
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.selectedUserIds = const {},
  });

  final List<RouteInviteUser> users;
  final RouteInviteFilters filters;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final Set<int> selectedUserIds;

  RouteInviteState copyWith({
    List<RouteInviteUser>? users,
    RouteInviteFilters? filters,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    Set<int>? selectedUserIds,
  }) {
    return RouteInviteState(
      users: users ?? this.users,
      filters: filters ?? this.filters,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      selectedUserIds: selectedUserIds ?? this.selectedUserIds,
    );
  }
}


