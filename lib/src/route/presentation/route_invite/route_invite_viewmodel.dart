import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/route_invite_state.dart';

class RouteInviteViewModel extends Notifier<RouteInviteState> {
  RouteInviteViewModel(this.coordinates);

  final RouteInviteCoordinates coordinates;

  late final _routeInviteRepository = ref.read(routeInviteRepositoryProvider);

  @override
  RouteInviteState build() {
    Future.microtask(() => loadUsers());
    return const RouteInviteState();
  }

  Future<void> loadUsers() async {
    if (!ref.mounted) return;
    state = state.copyWith(isLoading: true, hasMore: true);

    final filters = RouteInviteFilters(
      lat: coordinates.lat,
      long: coordinates.long,
      page: 1,
      limit: 10,
    );

    print("Coordinates: ${coordinates.lat}, ${coordinates.long}");

    final result = await _routeInviteRepository.fetchInviteUsers(filters);
    if (!ref.mounted) return;

    result.when(
      success: (users) {
        if (!ref.mounted) return;
        state = state.copyWith(
          users: users,
          filters: filters,
          isLoading: false,
          hasMore: users.length >= 10,
        );
      },
      failure: (_) {
        if (!ref.mounted) return;
        state = state.copyWith(isLoading: false, hasMore: false);
      },
    );
  }

  Future<void> loadMoreUsers() async {
    if (!ref.mounted) return;
    if (state.isLoadingMore || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true);

    final filters = state.filters.copyWith(page: state.filters.page + 1);
    final result = await _routeInviteRepository.fetchInviteUsers(filters);
    if (!ref.mounted) return;

    result.when(
      success: (users) {
        if (!ref.mounted) return;
        if (users.isEmpty) {
          state = state.copyWith(isLoadingMore: false, hasMore: false);
        } else {
          state = state.copyWith(
            users: [...state.users, ...users],
            filters: filters,
            isLoadingMore: false,
            hasMore: users.length >= 10,
          );
        }
      },
      failure: (_) {
        if (!ref.mounted) return;
        state = state.copyWith(isLoadingMore: false, hasMore: false);
      },
    );
  }

  void toggleUserSelection(int userId) {
    if (!ref.mounted) return;
    final newSelection = Set<int>.from(state.selectedUserIds);
    if (newSelection.contains(userId)) {
      newSelection.remove(userId);
    } else {
      newSelection.add(userId);
    }
    state = state.copyWith(selectedUserIds: newSelection);
  }
}
